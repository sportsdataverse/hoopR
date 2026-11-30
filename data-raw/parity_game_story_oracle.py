"""Re-capture hoopR's game-story parity oracle from sdv-py.

Inputs are real released games, read with sdv-py's loaders (``load_nba_*`` / ``load_mbb_*``: the hoopR data
releases), projected to the columns the basketball adapter reads, and written next to the oracle so the R test
replays them without sdv-py or a network:

* NBA 401616465 (2024; stale repeats of first-quarter plays dip the running score), NBA 401810169 (2026; the away
  row's ``total_turnovers`` is null), the first 2025 NBA overtime game, and from 2025 men's college the first
  overtime game and the first game whose running score goes down (a score correction).

``wp_delta`` is sdv-py's own in-game win probability (``score_win_prob``), so both sides read the same swings.

Cases (the ``case`` column of every frame): ``scored`` (the games as above), ``no_wp`` (``wp_delta`` null: the
deciding-score moment), ``null_game_id`` (three plays and one player row without a ``game_id``: dropped, with a
warning), ``one_side_count`` (the 401616465 loser's ``offensive_rebounds`` null: no accounting edges for that game)
``no_splits`` (the box's split columns dropped), ``tie`` (401616465's finals both 100) and ``loser_only_split``
(the 401616465 winner's ``fast_break_points`` null). One parquet per frame, ``game_story_<frame>_oracle.parquet``,
each sdv-py's ``nba_game_story`` frame with ``case`` in front; inputs ``game_story_{pbp,team_box,player_box}.parquet``.

Run: ``export SDV_PY_ROOT=<sdv-py checkout>; uv run --project "$SDV_PY_ROOT" python data-raw/parity_game_story_oracle.py``
"""

import datetime
import os
import pathlib
import subprocess
import sys
import warnings

SDV_PY = os.environ["SDV_PY_ROOT"]
sys.path.insert(0, SDV_PY)
import polars as pl  # noqa: E402
from sportsdataverse.mbb import (
    load_mbb_pbp,
    load_mbb_player_boxscore,
    load_mbb_team_boxscore,
)  # noqa: E402
from sportsdataverse.nba import (
    load_nba_pbp,
    load_nba_player_boxscore,
    load_nba_team_boxscore,
)  # noqa: E402
from sportsdataverse.nba.nba_game_story import _games, _team_rows, _wp, nba_game_story  # noqa: E402

OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "game_story"
)
OUT.mkdir(parents=True, exist_ok=True)

PBP = [
    "game_id",
    "season",
    "id",
    "game_play_number",
    "period_number",
    "clock_display_value",
    "team_id",
    "text",
    "home_score",
    "away_score",
    "wp_delta",
]
TEAM = [
    "game_id",
    "season",
    "team_id",
    "team_home_away",
    "team_score",
    "field_goals_made",
    "field_goals_attempted",
    "three_point_field_goals_made",
    "free_throws_made",
    "free_throws_attempted",
    "offensive_rebounds",
    "defensive_rebounds",
    "total_turnovers",
    "turnovers",
    "turnover_points",
    "fast_break_points",
    "points_in_paint",
]
PLAYER = [
    "game_id",
    "team_id",
    "athlete_id",
    "athlete_display_name",
    "points",
    "assists",
    "rebounds",
    "did_not_play",
]
SPLITS = ["turnover_points", "fast_break_points", "points_in_paint"]


def _scored(league: str, pbp: pl.DataFrame, tb: pl.DataFrame) -> pl.DataFrame:
    """The games' plays with sdv-py's own ``wp_delta`` (what ``nba_game_story`` scores them with)."""
    games = _games(_team_rows(tb, league), pbp, league, None)
    regs = dict(
        zip(
            games["game_id"].to_list(),
            games["regulation_periods"].to_list(),
            strict=True,
        )
    )
    return _wp(pbp.with_columns(pl.col("game_id").cast(pl.Int64)), league, regs)


def _pick(
    league: str, season: int, ids: list[int], first_ot: bool, first_correction: bool
) -> tuple:
    mod = {
        "nba": (load_nba_pbp, load_nba_team_boxscore, load_nba_player_boxscore),
        "mbb": (load_mbb_pbp, load_mbb_team_boxscore, load_mbb_player_boxscore),
    }[league]
    pbp, tb, pb = (f([season]) for f in mod)
    reg = 4 if league == "nba" else 2
    ids = list(ids)
    played = sorted(set(tb["game_id"].to_list()) & set(pbp["game_id"].to_list()))
    if first_ot:
        ot = (
            pbp.group_by("game_id")
            .agg(pl.col("period_number").max())
            .filter(pl.col("period_number") > reg)
        )
        ids.append(min(set(ot["game_id"].to_list()) & set(played)))
    if first_correction:
        s = pbp.sort("game_id", "game_play_number").with_columns(
            pl.col("home_score", "away_score").forward_fill().over("game_id")
        )
        down = s.filter(
            (pl.col("home_score") < pl.col("home_score").shift(1).over("game_id"))
            | (pl.col("away_score") < pl.col("away_score").shift(1).over("game_id"))
        )
        ids.append(min(set(down["game_id"].to_list()) & set(played) - set(ids)))
    keep = pl.col("game_id").cast(pl.Int64).is_in(ids)
    pbp, tb, pb = pbp.filter(keep), tb.filter(keep), pb.filter(keep)
    return (
        league,
        _scored(league, pbp, tb).select(PBP),
        tb.select(TEAM),
        pb.select(PLAYER),
    )


sets = [
    _pick("nba", 2024, [401616465], False, False),
    _pick("nba", 2026, [401810169], False, False),
    _pick("nba", 2025, [], True, False),
    _pick("mbb", 2025, [], True, True),
]
pbp = pl.concat(
    [s[1].with_columns(pl.lit(s[0]).alias("league")) for s in sets],
    how="vertical_relaxed",
)
tb = pl.concat(
    [s[2].with_columns(pl.lit(s[0]).alias("league")) for s in sets],
    how="vertical_relaxed",
)
pb = pl.concat(
    [s[3].with_columns(pl.lit(s[0]).alias("league")) for s in sets],
    how="vertical_relaxed",
)


def _cases() -> dict[str, tuple[pl.DataFrame, pl.DataFrame, pl.DataFrame]]:
    loser = tb.filter(pl.col("game_id") == 401616465).sort("team_score")["team_id"][0]
    first = (pl.col("game_id") == 401810169) & pl.col("game_play_number").is_in(
        [5, 6, 7]
    )
    return {
        "scored": (pbp, tb, pb),
        "no_wp": (
            pbp.with_columns(pl.lit(None, dtype=pl.Float64).alias("wp_delta")),
            tb,
            pb,
        ),
        "null_game_id": (
            pbp.with_columns(
                pl.when(first).then(None).otherwise(pl.col("game_id")).alias("game_id")
            ),
            tb,
            pb.with_columns(
                pl.when(pl.int_range(pl.len()) == 0)
                .then(None)
                .otherwise(pl.col("game_id"))
                .alias("game_id")
            ),
        ),
        "one_side_count": (
            pbp,
            tb.with_columns(
                pl.when((pl.col("game_id") == 401616465) & (pl.col("team_id") == loser))
                .then(None)
                .otherwise(pl.col("offensive_rebounds"))
                .alias("offensive_rebounds")
            ),
            pb,
        ),
        "no_splits": (pbp, tb.drop(SPLITS), pb),
        # 401616465 with both finals 100: no winner, the home side's view, null winner ids
        "tie": (
            pbp,
            tb.with_columns(
                pl.when(pl.col("game_id") == 401616465).then(100).otherwise(pl.col("team_score")).alias("team_score")
            ),
            pb,
        ),
        # the 401616465 winner's fast_break_points null: an edge only the loser has, unpriced, ranked last
        "loser_only_split": (
            pbp,
            tb.with_columns(
                pl.when((pl.col("game_id") == 401616465) & (pl.col("team_id") != loser))
                .then(None)
                .otherwise(pl.col("fast_break_points"))
                .alias("fast_break_points")
            ),
            pb,
        ),
    }


frames: dict[str, list[pl.DataFrame]] = {}
inputs = {"pbp": [], "team_box": [], "player_box": []}
for case, (p, t, b) in _cases().items():
    for name, x in zip(inputs, (p, t, b), strict=True):
        inputs[name].append(x.with_columns(pl.lit(case).alias("case")))
    for league in ("nba", "mbb"):
        lg = pl.col("league") == league
        with warnings.catch_warnings():
            warnings.simplefilter(
                "ignore", UserWarning
            )  # the null_game_id case warns by design
            story = nba_game_story(
                p.filter(lg).drop("league"),
                t.filter(lg).drop("league"),
                b.filter(lg).drop("league"),
                league=league,
            )
        for k, v in story.items():
            frames.setdefault(k, []).append(
                v.with_columns(
                    pl.lit(case).alias("case"), pl.lit(league).alias("league")
                )
            )

for name, parts in inputs.items():
    pl.concat(parts, how="diagonal_relaxed").select(
        "case", pl.exclude("case")
    ).write_parquet(OUT / f"game_story_{name}.parquet")
for k, parts in frames.items():
    out = pl.concat(parts, how="vertical_relaxed").select(
        "case", "league", pl.exclude("case", "league")
    )
    out.write_parquet(OUT / f"game_story_{k}_oracle.parquet")
    print(k, out.height)
print("games", pbp["game_id"].unique().sort().to_list())
rev = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"], text=True).strip()
# the README records the capture: the sdv-py commit and the date
print("sdv-py", rev, "captured", datetime.date.today().isoformat())
