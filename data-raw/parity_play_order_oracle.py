"""Capture hoopR's play-order parity oracle from sdv-py (the game story and the second-chance count).

Since late 2026 the ESPN basketball releases carry ``order_index``, the corrected play order: ESPN's feed writes some
plays late, so in ``game_play_number`` order the running score steps back. ``nba_game_story()`` /
``mbb_game_story()`` and the second-chance functions read a game in ``order_index`` order where every play has a
distinct one, else in ``game_play_number`` order (sdv-py's ``_sort_in_play_order``).

Inputs are real released games read with sdv-py's loaders, two per league, chosen among the season's games whose
story or second-chance box differs between the two orders (``DIFFERS`` lists what each game tells apart; the script
stops if one no longer does). ``wp_delta`` is sdv-py's own in-game win probability on the corrected order. The story
is asked for without the period clocks, so it leaves out sdv-py's ``second_chance_points`` edge, which hoopR's story
does not have.

Cases, one ``order_index`` column of ``play_order_pbp.parquet`` each: ``released`` (``order_index``), ``one_null``
(``order_index_one_null``: one play of the league's first game has none, so that game falls back and the other does
not), ``repeated`` (``order_index_repeated``: two plays of the first game share one), ``no_index`` (the column
dropped), ``shuffled`` (the released index as text, the rows reversed), and ``no_wp`` / ``no_wp_no_index`` (the first
and the fourth with ``wp_delta`` null: the deciding score, read off the order). Oracles: ``play_order_<frame>_oracle.parquet``
for the six game-story frames, ``sc_plays`` (keyed by ``game_id`` and ``game_play_number``), ``sc_team_box`` and
``sc_player_box``, each with ``case`` and ``league`` in front.

Run: ``export SDV_PY_ROOT=<sdv-py checkout>; uv run --project "$SDV_PY_ROOT" python data-raw/parity_play_order_oracle.py``
"""

import datetime
import os
import pathlib
import subprocess
import sys

SDV_PY = os.environ["SDV_PY_ROOT"]
sys.path.insert(0, SDV_PY)
import polars as pl  # noqa: E402
from sportsdataverse.basketball.espn_order_repairs import _sort_in_play_order  # noqa: E402
from sportsdataverse.nba import (  # noqa: E402
    load_nba_pbp,
    load_nba_player_boxscore,
    load_nba_team_boxscore,
)
from sportsdataverse.mbb import (  # noqa: E402
    load_mbb_pbp,
    load_mbb_player_boxscore,
    load_mbb_team_boxscore,
)
from sportsdataverse.nba.nba_game_story import _games, _team_rows, _wp, nba_game_story  # noqa: E402
from sportsdataverse.nba.nba_second_chance import (  # noqa: E402
    player_second_chance_box,
    second_chance_plays,
    team_second_chance_box,
)

OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "play_order"
OUT.mkdir(parents=True, exist_ok=True)

PBP = [
    "game_id",
    "season",
    "id",
    "game_play_number",
    "order_index",
    "period_number",
    "clock_display_value",
    "start_quarter_seconds_remaining",
    "start_period_seconds_remaining",
    "team_id",
    "type_text",
    "text",
    "shooting_play",
    "scoring_play",
    "points_attempted",
    "home_score",
    "away_score",
    "home_team_id",
    "away_team_id",
    "athlete_id_1",
    "athlete_id_2",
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
FLAGS = [
    "possession_number",
    "offense_team_id",
    "chance_number",
    "is_second_chance_possession",
    "is_second_chance_play",
    "sc_play_pts",
]
CLOCKS = ["start_quarter_seconds_remaining", "start_period_seconds_remaining"]
LOADERS = {
    "nba": (load_nba_pbp, load_nba_team_boxscore, load_nba_player_boxscore),
    "mbb": (load_mbb_pbp, load_mbb_team_boxscore, load_mbb_player_boxscore),
}
GAMES = {"nba": (2027, 401909277, 401909878), "mbb": (2026, 401808539, 401828160)}
# frame: the games whose rows the two orders give differently
DIFFERS = {
    "moment": (401909878, 401828160),
    "runs": (401909277, 401808539),
    "sc_team_box": (401909277, 401808539),
}
CASES = ("released", "one_null", "repeated", "no_index", "shuffled", "no_wp", "no_wp_no_index")


def _input(league: str) -> tuple[pl.DataFrame, pl.DataFrame, pl.DataFrame]:
    """The league's two games: the plays (with the edited indexes), the team box and the player box."""
    season, *ids = GAMES[league]
    keep = pl.col("game_id").cast(pl.Int64).is_in(ids)
    pbp, tb, pb = (f([season]).filter(keep) for f in LOADERS[league])
    games = _games(_team_rows(tb, league), pbp, league, None)
    regs = dict(zip(games["game_id"].to_list(), games["regulation_periods"].to_list(), strict=True))
    pbp = _wp(_sort_in_play_order(pbp.with_columns(pl.col("game_id").cast(pl.Int64))), league, regs)
    pbp = pbp.select([c for c in PBP if c in pbp.columns]).sort("game_id", "game_play_number")
    idx, gpn = pl.col("order_index").cast(pl.Int64), pl.col("game_play_number")
    first = pl.col("game_id") == min(ids)
    pbp = pbp.with_columns(
        pl.when(first & (gpn == 10)).then(None).otherwise(idx).alias("order_index_one_null"),
        pl.when(first & (gpn == 10))
        .then(idx.filter(first & (gpn == 200)).first())
        .otherwise(idx)
        .alias("order_index_repeated"),
    )
    return pbp, tb.select(TEAM), pb.select(PLAYER)


def _case(pbp: pl.DataFrame, case: str) -> pl.DataFrame:
    """The case's plays: its index as ``order_index`` (dropped for ``no_index``)."""
    base = pbp.drop("order_index_one_null", "order_index_repeated")
    if case.startswith("no_wp"):
        base = base.with_columns(pl.lit(None, dtype=pl.Float64).alias("wp_delta"))
    if case.endswith("no_index"):
        return base.drop("order_index")
    if case == "shuffled":
        return base.with_columns(pl.col("order_index").cast(pl.String)).reverse()
    if case in ("one_null", "repeated"):
        return base.with_columns(pbp[f"order_index_{case}"].alias("order_index"))
    return base


frames: dict[str, list[pl.DataFrame]] = {}
inputs: dict[str, list[pl.DataFrame]] = {"pbp": [], "team_box": [], "player_box": []}
for league in LOADERS:
    pbp, tb, pb = _input(league)
    for name, x in zip(inputs, (pbp, tb, pb), strict=True):
        inputs[name].append(x.with_columns(pl.lit(league).alias("league")))
    got = {}
    for case in CASES:
        p = _case(pbp, case)
        story = nba_game_story(p.drop(CLOCKS, strict=False), tb, pb, league=league)
        # sdv-py's flag for a live game's partial plays: the R summary does not have it
        assert not story["summary"]["pbp_partial"].any()
        story["summary"] = story["summary"].drop("pbp_partial")
        got[case] = {
            **story,
            "sc_plays": second_chance_plays(p, league=league)
            .select("game_id", "game_play_number", *FLAGS)
            .sort("game_id", "game_play_number"),
            "sc_team_box": team_second_chance_box(p, league=league),
            "sc_player_box": player_second_chance_box(p, pb, league=league),
        }
        for k, v in got[case].items():
            frames.setdefault(k, []).append(
                v.select(pl.lit(case).alias("case"), pl.lit(league).alias("league"), pl.all())
            )
    # the games must keep telling the two orders apart
    ids = GAMES[league][1:]
    for frame, games in DIFFERS.items():
        with_index, without = ("no_wp", "no_wp_no_index") if frame == "moment" else ("released", "no_index")
        for game in set(games) & set(ids):
            a, b = (got[c][frame].filter(pl.col("game_id") == game) for c in (with_index, without))
            assert not a.equals(b), (league, frame, game)
    for k, v in got["released"].items():
        assert v.equals(got["shuffled"][k]), (league, k)

for name, parts in inputs.items():
    pl.concat(parts, how="diagonal_relaxed").write_parquet(OUT / f"play_order_{name}.parquet")
for k, parts in frames.items():
    pl.concat(parts, how="vertical_relaxed").write_parquet(OUT / f"play_order_{k}_oracle.parquet")
rev = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"], text=True).strip()
# the README records the capture: the sdv-py commit and the date
print("sdv-py", rev, "captured", datetime.date.today().isoformat())
