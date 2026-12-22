"""Write tests/testthat/fixtures/on_court/: whole saved games and sportsdataverse-py's lineups for them.

Nothing is requested from the stats sites. The payloads are copied from local clones of the public
SportsDataverse raw repositories (or sportsdataverse-py's own fixtures), and the expected players
come from sportsdataverse-py's lineup code on the same payloads. Run from the package root:

    SDV_PY_DIR=<sportsdataverse-py checkout> STATS_RAW_DIR=<raw repository clone> \\
        python data-raw/on_court_goldens.py
"""

import csv
import gzip
import io
import json
import os
import pathlib
import subprocess
import sys

PY = pathlib.Path(os.environ["SDV_PY_DIR"])
RAW = os.environ["STATS_RAW_DIR"]
sys.path.insert(0, str(PY))

from sportsdataverse.nba import nba_lineups as lu  # noqa: E402
from sportsdataverse.nba.nba_enhanced_pbp import enhanced_pbp_from_payload  # noqa: E402

GAMES = {
    # a substitution typed between two free throws and listed after them
    "0021801162": "nba_stats/json/{}/2019/0021801162.json",
    # players who share a last name, and a suffix the feed leaves out
    "0021700234": "nba_stats/json/{}/2018/0021700234.json",
    # a rotation with a negative clock
    "0021500101": "nba_stats/json/{}/2016/0021500101.json",
    # a G League game
    "2022400003": "tests/fixtures/nbagl_engine/2022400003",
}
ENDPOINTS = ("playbyplayv3", "gamerotation", "boxscoretraditionalv3")
OUT = pathlib.Path("tests/testthat/fixtures/on_court")


def payload(game: str, endpoint: str) -> bytes:
    where = GAMES[game]
    if where.startswith("tests/"):
        return (PY / where / f"{endpoint}.json").read_bytes()
    return subprocess.run(
        ["git", "-C", RAW, "show", f"HEAD:{where.format(endpoint)}"], check=True, capture_output=True
    ).stdout


def write_gz(path: pathlib.Path, body: bytes) -> None:
    buffer = io.BytesIO()
    with gzip.GzipFile(fileobj=buffer, mode="wb", mtime=0) as f:
        f.write(body)
    path.write_bytes(buffer.getvalue())


OUT.mkdir(parents=True, exist_ok=True)
for game in GAMES:
    bodies = {e: payload(game, e) for e in ENDPOINTS}
    for endpoint, body in bodies.items():
        write_gz(OUT / f"{game}_{endpoint}.json.gz", body)
    pbp, rotation, box = (json.loads(bodies[e]) for e in ENDPOINTS)
    enhanced = enhanced_pbp_from_payload(pbp)
    home, away = lu.boxscore_home_away(box)
    stints = lu.parse_rotation_resultsets(rotation)
    players = lu.players_on_court_from_rotation(enhanced, stints, home_team_id=home, away_team_id=away)
    source = "rotation"
    if players.is_empty():
        players = lu.players_on_court_from_pbp(enhanced, box, home_team_id=home, away_team_id=away)
        source = "substitutions"
    key = dict(enhanced.select("order_index", "action_id").iter_rows())
    sides = [f"{side}_player_{i}" for side in ("away", "home") for i in range(1, 6)]
    text = io.StringIO()
    writer = csv.writer(text, lineterminator="\n")
    writer.writerow(["action_id", *[c.replace("player_", "player") for c in sides]])
    for row in sorted(players.to_dicts(), key=lambda r: key[r["order_index"]]):
        writer.writerow([key[row["order_index"]], *[row[c] if row[c] is not None else "NA" for c in sides]])
    write_gz(OUT / f"{game}_{source}.csv.gz", text.getvalue().encode())
    print(game, source, players.height)
