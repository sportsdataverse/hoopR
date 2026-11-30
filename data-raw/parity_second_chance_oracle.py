"""Re-capture hoopR's second-chance parity oracle from sdv-py.

Inputs are real released games, read with sdv-py's loaders (``load_nba_*`` / ``load_mbb_*``: the hoopR data
releases), projected to the columns the second-chance count reads, and written next to the oracle so the R test
replays them without sdv-py or a network:

* NBA 401616465 (2023-24; the game story's hand-counted game, stale rows dip the running score), the first 2024-25
  overtime game by ``game_id`` (401703371) and the first 2024-25 game by ``game_id`` with a technical free throw the
  offense shot inside a second-chance window;
* men's college 401721104 (2024-25), the first 2024-25 overtime game by ``game_id`` (401700195) and 401700233 (a
  feed that marks every free throw ``shooting_play`` false: a free throw is read by its play type);
* NBA 401810108 (2025-26: a technical free throw before the third quarter's first play that names an offense,
  after a second quarter that ends on an offensive rebound: it belongs to no possession) and men's college
  401824858 and 401829458 (2025-26: a stretch the feed wrote with the sides' scores swapped) and 401827664
  (2025-26: a rescinded free throw), for sdv-py #1430's possession rules and #1431's running score.

These are sdv-py's own fixture games (``tests/fixtures/second_chance``) plus the technical free-throw game; the four
spec games' reference counts (``hand_counts.yaml``, written before sdv-py's module ran on them) are copied to
``second_chance_hand_counts.parquet``, and the plays that cover each edge case to
``second_chance_coverage.parquet``.

Cases (the ``case`` column of every oracle; the R test applies the same edit to the one input per league):
``scored`` (as released), ``no_points_attempted`` (the column dropped: a three from the text and location),
``no_assist_passer`` (``athlete_id_2`` dropped: the team box's assist needs no passer then), ``null_game_id``
(the plays numbered 5, 6 and 7 of each league's first game without a ``game_id``), ``midgame`` (each game's plays
up to its middle ``game_play_number``: a game in progress), ``nulls`` (``NULL_COLS`` missing on a fixed pattern of
rows, some rows several at once: the null rules), ``coordinates`` (no ``points_attempted``; ``x_legacy`` /
``y_legacy`` on a fixed pattern of rows: a three by location), ``two_clocks`` (both period clocks, a second apart,
each missing on its own rows: the clock fallback) and ``heave`` (shot texts that name a heave or only look like one:
the heave rule and its word boundary). The releases carry none of the last four edits; they pin the rules the real
games never reach.

Oracles, one parquet per frame, ``case`` and ``league`` in front: ``plays`` (``second_chance_plays``),
``team_box``, ``player_box`` (with the player box), ``player_box_nobox`` (without one), and for the ``scored``
case ``team_season`` / ``team_season_no_points`` / ``player_season``, from the team and player boxes joined to the
release boxes' ``season``, ``season_type`` and (team) ``team_score`` as ``points``.

Run: ``export SDV_PY_ROOT=<sdv-py checkout>; uv run --project "$SDV_PY_ROOT" python data-raw/parity_second_chance_oracle.py``
"""

import datetime
import os
import pathlib
import subprocess
import sys

SDV_PY = os.environ["SDV_PY_ROOT"]
sys.path.insert(0, SDV_PY)
import polars as pl  # noqa: E402
import yaml  # noqa: E402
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
from sportsdataverse.nba.nba_second_chance import (  # noqa: E402
    player_second_chance_box,
    player_second_chance_season,
    second_chance_plays,
    team_second_chance_box,
    team_second_chance_season,
)

OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "second_chance"
)
OUT.mkdir(parents=True, exist_ok=True)
HAND = (
    pathlib.Path(SDV_PY) / "tests" / "fixtures" / "second_chance" / "hand_counts.yaml"
)

PBP = [
    "game_id",
    "season",
    "season_type",
    "game_play_number",
    "period_number",
    "clock_display_value",
    "start_quarter_seconds_remaining",
    "start_period_seconds_remaining",
    "team_id",
    "type_text",
    "text",
    "shooting_play",
    "scoring_play",
    "score_value",
    "points_attempted",
    "home_score",
    "away_score",
    "home_team_id",
    "away_team_id",
    "athlete_id_1",
    "athlete_id_2",
    "x_legacy",
    "y_legacy",
]
TEAM = ["game_id", "team_id", "season", "season_type", "team_score"]
PLAYER = ["game_id", "team_id", "athlete_id", "season", "season_type"]
LOADERS = {
    "nba": (load_nba_pbp, load_nba_team_boxscore, load_nba_player_boxscore),
    "mbb": (load_mbb_pbp, load_mbb_team_boxscore, load_mbb_player_boxscore),
}
REG = {"nba": 4, "mbb": 2}


def _first_ot(pbp: pl.DataFrame, league: str) -> int:
    """The season's first game by ``game_id`` that went past regulation."""
    ot = (
        pbp.group_by("game_id")
        .agg(pl.col("period_number").max())
        .filter(pl.col("period_number") > REG[league])
    )
    return int(ot["game_id"].min())


def _first_tech(pbp: pl.DataFrame) -> int:
    """The season's first regular-season game by ``game_id`` with a technical free throw the offense shot in a window."""
    reg = pbp.filter(pl.col("season_type") == 2)
    flagged = second_chance_plays(reg)
    tech = flagged.filter(
        (pl.col("is_second_chance_play") == True)
        & (pl.col("team_id").cast(pl.Int32) == pl.col("offense_team_id"))
        & pl.col("type_text").fill_null("").str.contains("(?i)free ?throw")
        & pl.col("type_text").fill_null("").str.contains("(?i)technical")
    )
    return int(tech["game_id"].min())


def _games(
    league: str, season: int, ids: list[int], first_ot: bool, first_tech: bool
) -> list:
    pbp, tb, pb = (f([season]) for f in LOADERS[league])
    ids = list(ids)
    if first_ot:
        ids.append(_first_ot(pbp, league))
    if first_tech:
        ids.append(_first_tech(pbp))
    keep = pl.col("game_id").cast(pl.Int64).is_in(ids)
    cols = [c for c in PBP if c in pbp.columns]
    return [
        pbp.filter(keep).select(cols),
        tb.filter(keep).select(TEAM),
        pb.filter(keep).select(PLAYER),
    ]


def _frames(parts: list[list]) -> tuple[pl.DataFrame, pl.DataFrame, pl.DataFrame]:
    return tuple(
        pl.concat([p[i] for p in parts], how="vertical_relaxed") for i in range(3)
    )  # type: ignore[return-value]


inputs = {
    "nba": _frames(
        [
            _games("nba", 2024, [401616465], False, False),
            _games("nba", 2025, [], True, True),
            _games("nba", 2026, [401810108], False, False),
        ]
    ),
    "mbb": _frames(
        [
            _games("mbb", 2025, [401721104, 401700233], True, False),
            _games("mbb", 2026, [401824858, 401829458, 401827664], False, False),
        ]
    ),
}


def _midgame(pbp: pl.DataFrame) -> pl.DataFrame:
    """Each game's plays up to its middle play number (a game in progress)."""
    gpn = pl.col("game_play_number").cast(pl.Int64)
    mid = (gpn.min() + gpn.max()).over("game_id") // 2
    return pbp.filter(gpn <= mid)


def _null_game_id(pbp: pl.DataFrame) -> pl.DataFrame:
    """Plays 5, 6 and 7 of the league's first game without a ``game_id``."""
    first = pbp["game_id"].cast(pl.Int64).min()
    hit = (pl.col("game_id").cast(pl.Int64) == first) & pl.col("game_play_number").cast(
        pl.Int64
    ).is_in([5, 6, 7])
    return pbp.with_columns(
        pl.when(hit).then(None).otherwise(pl.col("game_id")).alias("game_id")
    )


#: the columns the ``nulls`` case blanks: the j-th on the rows i (0-based) with (i + 7 * j) % 23 == 0, and every
#: one of them on the rows with i % 41 == 40 (so some rows lose several at once)
NULL_COLS = [
    "period_number",
    "home_score",
    "away_score",
    "type_text",
    "text",
    "shooting_play",
    "scoring_play",
    "team_id",
    "start_quarter_seconds_remaining",
    "start_period_seconds_remaining",
    "athlete_id_1",
    "athlete_id_2",
    "points_attempted",
    "game_play_number",
]


def _nulls(pbp: pl.DataFrame) -> pl.DataFrame:
    """Missing values in every column the count reads with a null rule (a fixed pattern of rows per column)."""
    i = pl.int_range(pl.len())
    return pbp.with_columns(
        pl.when(((i + 7 * j) % 23 == 0) | (i % 41 == 40))
        .then(None)
        .otherwise(pl.col(c))
        .alias(c)
        for j, c in enumerate(NULL_COLS)
        if c in pbp.columns
    )


def _two_clocks(pbp: pl.DataFrame) -> pl.DataFrame:
    """Both period clocks: the missing one is the present one plus a second; each missing on its own rows."""
    i = pl.int_range(pl.len())
    sq, sp = "start_quarter_seconds_remaining", "start_period_seconds_remaining"
    have, other = (sq, sp) if sq in pbp.columns else (sp, sq)
    return (
        pbp.with_columns(pl.col(have).cast(pl.Float64))
        .with_columns((pl.col(have) + 1.0).alias(other))
        .with_columns(
            pl.when(i % 3 == 0).then(None).otherwise(pl.col(sq)).alias(sq),
            pl.when(i % 5 == 0).then(None).otherwise(pl.col(sp)).alias(sp),
        )
    )


def _heave(pbp: pl.DataFrame) -> pl.DataFrame:
    """Shot texts that name a heave, or only look like one ("Heaven", "Éheave"), on a fixed pattern of rows."""
    i = pl.int_range(pl.len())
    shot = (pl.col("shooting_play") == True) & ~pl.col("type_text").fill_null(
        ""
    ).str.contains("(?i)free ?throw")
    missed = shot & (pl.col("scoring_play") == False)
    txt = pl.col("text").fill_null("")
    return pbp.with_columns(
        pl.when(missed & (i % 4 == 0))
        .then(txt + " heave")
        .when(missed & (i % 4 == 1))
        .then(txt + " Heaven")
        .when(missed & (i % 4 == 2))
        .then(txt + " Éheave")
        .when(shot & (pl.col("scoring_play") == True) & (i % 4 == 3))
        .then(txt + " heave")
        .otherwise(pl.col("text"))
        .alias("text")
    )


def _coordinates(pbp: pl.DataFrame) -> pl.DataFrame:
    """No ``points_attempted``; ``x_legacy`` / ``y_legacy`` on a fixed pattern of rows (some missing)."""
    i = pl.int_range(pl.len())
    return pbp.drop("points_attempted").with_columns(
        pl.when(i % 11 == 0)
        .then(None)
        .when(i % 5 == 0)
        .then(230.0)
        .when(i % 7 == 0)
        .then(150.0)
        .otherwise(0.0)
        .cast(pl.Float64)
        .alias("x_legacy"),
        pl.when(i % 7 == 0)
        .then(200.0)
        .otherwise(10.0)
        .cast(pl.Float64)
        .alias("y_legacy"),
    )


CASES = {
    "scored": lambda p: p,
    "no_points_attempted": lambda p: p.drop("points_attempted"),
    "no_assist_passer": lambda p: p.drop("athlete_id_2"),
    "null_game_id": _null_game_id,
    "midgame": _midgame,
    "nulls": _nulls,
    "coordinates": _coordinates,
    "two_clocks": _two_clocks,
    "heave": _heave,
}

frames: dict[str, list[pl.DataFrame]] = {}


def _add(name: str, frame: pl.DataFrame, case: str, league: str) -> None:
    frames.setdefault(name, []).append(
        frame.with_columns(
            pl.lit(case).alias("case"), pl.lit(league).alias("league")
        ).select("case", "league", pl.exclude("case", "league"))
    )


for league, (pbp, tb, pb) in inputs.items():
    pbp = pbp.sort("game_id", pl.col("game_play_number").cast(pl.Int64))
    pbp.write_parquet(OUT / f"second_chance_pbp_{league}.parquet")
    tb.write_parquet(OUT / f"second_chance_team_box_{league}.parquet")
    pb.write_parquet(OUT / f"second_chance_player_box_{league}.parquet")
    for case, edit in CASES.items():
        p = edit(pbp)
        _add("plays", second_chance_plays(p, league=league), case, league)
        _add("team_box", team_second_chance_box(p, league=league), case, league)
        if "athlete_id_2" in p.columns:
            _add(
                "player_box",
                player_second_chance_box(p, pb, league=league),
                case,
                league,
            )
            _add(
                "player_box_nobox",
                player_second_chance_box(p, league=league),
                case,
                league,
            )
    team = team_second_chance_box(pbp, league=league)
    seasons = tb.select(
        pl.col("game_id").cast(pl.Int32),
        pl.col("team_id").cast(pl.Int32),
        "season",
        "season_type",
        pl.col("team_score").alias("points"),
    )
    games = team.join(
        seasons, on=["game_id", "team_id"], how="inner", maintain_order="left"
    )
    _add("team_season", team_second_chance_season(games), "scored", league)
    _add(
        "team_season_no_points",
        team_second_chance_season(games.drop("points")),
        "scored",
        league,
    )
    players = player_second_chance_box(pbp, pb, league=league)
    ids = pb.select(
        pl.col("game_id", "athlete_id", "team_id").cast(pl.Int32),
        "season",
        "season_type",
    ).unique()
    pgames = players.join(
        ids, on=["game_id", "athlete_id", "team_id"], how="inner", maintain_order="left"
    )
    _add("player_season", player_second_chance_season(pgames), "scored", league)

for name, parts in frames.items():
    out = pl.concat(parts, how="diagonal_relaxed")
    out.write_parquet(OUT / f"second_chance_{name}_oracle.parquet")
    print(name, out.height)

# the reference counts of the four spec games (sdv-py's hand_counts.yaml), long: one row per count
hand = yaml.safe_load(HAND.read_text(encoding="utf-8"))
rows, cover = [], []
for key, want in hand.items():
    league, gid = key.split("_")
    if league not in inputs:
        continue
    for tid, counts in want["teams"].items():
        rows += [
            (league, int(gid), int(tid), None, k, int(v)) for k, v in counts.items()
        ]
    for who, counts in want["players"].items():
        tid, aid = who.split("_")
        rows += [
            (league, int(gid), int(tid), int(aid), k, int(v)) for k, v in counts.items()
        ]
    for edge, plays in want.get("coverage", {}).items():
        cover += [(league, int(gid), edge, int(n)) for n in plays]
pl.DataFrame(
    rows,
    schema={
        "league": pl.String,
        "game_id": pl.Int32,
        "team_id": pl.Int32,
        "athlete_id": pl.Int32,
        "stat": pl.String,
        "value": pl.Int32,
    },
    orient="row",
).write_parquet(OUT / "second_chance_hand_counts.parquet")
pl.DataFrame(
    cover,
    schema={
        "league": pl.String,
        "game_id": pl.Int32,
        "edge": pl.String,
        "game_play_number": pl.Int32,
    },
    orient="row",
).write_parquet(OUT / "second_chance_coverage.parquet")
print("hand counts", len(rows), "coverage plays", len(cover))
for league, (pbp, _, _) in inputs.items():
    print(league, "games", pbp["game_id"].unique().sort().to_list())
rev = subprocess.check_output(
    ["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"], text=True
).strip()
# the README records the capture: the sdv-py commit and the date
print("sdv-py", rev, "captured", datetime.date.today().isoformat())
