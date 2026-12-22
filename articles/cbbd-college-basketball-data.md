# CollegeBasketballData (CBD) Endpoints

The `cbbd_*()` functions wrap the [CollegeBasketballData
API](https://collegebasketballdata.com), the men’s college basketball
sibling of CollegeFootballData (which `cfbfastR` wraps with `cfbd_*`).
They cover the full v1 endpoint surface — games, play-by-play,
substitutions, team/player statistics, lineups, ratings, rankings,
betting lines, recruiting, the transfer portal, the NBA draft, and
reference data for teams, venues and conferences.

Every wrapper returns a tidy `hoopR_data` tibble and prints its usage
with the shared hoopR theming.

### Registering an API key

The CollegeBasketballData API requires a free Bearer-token API key.
Request one at
[collegebasketballdata.com/key](https://collegebasketballdata.com/key),
then store it as the `CBBD_API_KEY` environment variable. The easiest
way is to add it to your `.Renviron` file:

``` r

usethis::edit_r_environ()
# add this line, save, and restart R:
# CBBD_API_KEY = XXXX-YOUR-API-KEY-HERE-XXXXX
```

For one-off use within a single session:

``` r

Sys.setenv(CBBD_API_KEY = "XXXX-YOUR-API-KEY-HERE-XXXXX")
```

Confirm the key is detected and inspect the registration help:

``` r

library(hoopR)

has_cbbd_key()
#> [1] TRUE

?register_cbbd

# Your key's tier and monthly calls left (this request costs no calls)
cbbd_api_key_info()
```

### Reference data: conferences, teams, venues

Start with the lookups you will use to filter the other endpoints. The
`id` values returned here are the CollegeBasketballData ids consumed
elsewhere; `source_id` holds the matching ESPN id.

``` r

# Conferences (and historical membership)
cbbd_conferences()
cbbd_conferences_history(conference = "ACC")

# Teams for a season, and a single team's roster
cbbd_teams(conference = "ACC", season = 2024)
cbbd_teams_roster(season = 2024, team = "Duke")

# Venues
cbbd_venues()
```

[`cbbd_teams_directory()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_directory.md)
returns every team and conference for a season in one call, as a list of
two tibbles (`teams` and `conferences`).
[`cbbd_teams_season_overview()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_season_overview.md)
returns a stored full-season summary of one team as a named list of
tibbles: `team`, `record`, `ratings`, `efficiency`, `shooting`,
`players`, `schedule` and `sources`. It takes the CollegeBasketballData
`team_id` from
[`cbbd_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams.md)
or the directory.

``` r

directory <- cbbd_teams_directory(season = 2025)
directory$teams
directory$conferences

overview <- cbbd_teams_season_overview(team_id = 72, season = 2025)
overview$record
overview$players
```

### Games and box scores

[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
returns the schedule/results; the `*_teams` and `*_players` variants
return team- and player-level box scores.
[`cbbd_scoreboard()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
returns live and same-day games (so it is empty in the off-season).

``` r

games <- cbbd_games(season = 2024, team = "Duke")
games

cbbd_games_media(season = 2024, team = "Duke")    # broadcast info
cbbd_games_teams(season = 2024, team = "Duke")    # team box scores
cbbd_games_players(season = 2024, team = "Duke")  # player box scores

cbbd_scoreboard(conference = "ACC")
```

[`cbbd_records()`](https://hoopR.sportsdataverse.org/reference/cbbd_records.md)
returns win-loss records and splits, one row per team season. Give it a
`season`, a `team` / `team_id`, or both; pass `season = NULL` with a
team to get every season that team played.

``` r

cbbd_records(season = 2025, team = "Duke")
cbbd_records(season = 2025, conference = "ACC")
cbbd_records(season = NULL, team = "Duke")    # every season
```

[`cbbd_teams_matchup()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_matchup.md)
returns the games between two teams, one row per game. The series
summary (`team1_wins`, `team2_wins`, the season range and so on) rides
along as attributes of the tibble.

``` r

matchup <- cbbd_teams_matchup(team1 = "Duke", team2 = "North Carolina",
                              min_season = 2015)
matchup
attr(matchup, "team1_wins")
attr(matchup, "team2_wins")
```

[`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md)
returns the games on one date (by default today, or the next day with
games).
[`cbbd_games_preview()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_preview.md)
returns one game’s details and pregame analysis as a named list of
tibbles, and
[`cbbd_games_pregame_features()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_pregame_features.md)
has one row of pregame features per team per game. The last two need a
Patreon Tier 2 key, and pregame features need Tier 3 for earlier
seasons.

``` r

upcoming <- cbbd_games_schedule()
preview <- cbbd_games_preview(game_id = upcoming$game_id[1])
preview$teams
```

Long results come in pages of up to 500 rows. Pass the `next_cursor`
attribute of one page as `cursor` to get the next:

``` r

pages <- list()
cursor <- NULL
repeat {
  page <- cbbd_games_pregame_features(cursor = cursor)
  # A page that could not be read is a plain, empty data.frame
  if (!inherits(page, "hoopR_data")) stop("A page could not be read")
  pages <- c(pages, list(page))
  cursor <- attr(page, "next_cursor")
  if (is.null(cursor)) break
}
features <- dplyr::bind_rows(pages)
```

Most by-id endpoints take a CollegeBasketballData `game_id` from
[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md):

``` r

game_id <- games$id[1]
```

### Play-by-play

Pull play-by-play by game, by player, by team, by date, or by
tournament. Pass `shooting_plays_only = TRUE` to restrict to shot
events.

``` r

cbbd_plays_game(game_id = game_id)
cbbd_plays_team(season = 2024, team = "Duke")
cbbd_plays_player(player_id = 160, season = 2024)
cbbd_plays_date(date = "2024-02-01T00:00:00.000Z")
cbbd_plays_tournament(tournament = "NCAA", season = 2024)

# Reference: the list of play types
cbbd_play_types()
```

### Substitutions

``` r

cbbd_substitutions_game(game_id = game_id)
cbbd_substitutions_team(season = 2024, team = "Duke")
cbbd_substitutions_player(player_id = 160, season = 2024)
```

### Team and player statistics

Season aggregates for teams and players, plus dedicated shooting splits
and a team leaderboard. Nested statistic objects are flattened into
prefixed columns (e.g. `team_stats_*`, `field_goals_*`).

``` r

cbbd_stats_team_season(season = 2024, team = "Duke")
cbbd_stats_team_leaderboard(season = 2024)
cbbd_stats_team_shooting_season(season = 2024, team = "Duke")

cbbd_stats_player_season(season = 2024, team = "Duke")
cbbd_stats_player_shooting_season(season = 2024, team = "Duke")
```

[`cbbd_players_search()`](https://hoopR.sportsdataverse.org/reference/cbbd_players_search.md)
finds a player’s id by name, and both
[`cbbd_stats_player_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)
and
[`cbbd_games_players()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
take it as `athlete_id`.
[`cbbd_stats_player_summary()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_player_summary.md)
has season totals, ratings, win shares and shooting breakdowns by player
and team, in pages like the ones above (Patreon Tier 2 key). The API
does not serve every season; for the others the call reports HTTP 422
and returns an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html).

``` r

players <- cbbd_players_search(search_term = "Flagg")
cbbd_stats_player_season(season = 2025, athlete_id = players$id[1])
cbbd_stats_player_summary(season = 2025, team = "Duke")
```

### Lineups

Five-player lineup stats for a team-season or a single game.

``` r

cbbd_lineups_team(season = 2024, team = "Duke")
cbbd_lineups_game(game_id = game_id)
```

### Ratings and rankings

``` r

cbbd_ratings_srs(season = 2024)        # Simple Rating System
cbbd_ratings_adjusted(season = 2024)   # adjusted offensive/defensive efficiency
cbbd_ratings_elo(season = 2024)        # Elo

# Daily adjusted-efficiency and SRS snapshots. Needs a Patreon Tier 2 key
# for the current season, Tier 3 for earlier ones such as 2025.
cbbd_ratings_history(season = 2025, team = "Duke")

cbbd_rankings(season = 2024, poll_type = "ap")
```

### Betting lines

``` r

cbbd_lines(season = 2024, team = "Duke")
cbbd_lines_providers()

# Against-the-spread records, one row per team
cbbd_teams_ats(season = 2025, conference = "ACC")
cbbd_teams_ats(season = 2025, team = "Duke")
```

### Recruiting and the transfer portal

``` r

cbbd_recruiting_players(year = 2024)
cbbd_recruiting_teams(year = 2024)
cbbd_recruiting_portal(year = 2024)
```

### NBA draft

``` r

cbbd_draft_teams()
cbbd_draft_positions()
cbbd_draft_picks(year = 2024)
```

### Where to go next

- Browse the full function reference under the **CollegeBasketballData
  (CBD)** section of the [reference
  index](https://hoopR.sportsdataverse.org/reference/index.md).
- Each wrapper’s help page
  ([`?cbbd_games`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
  [`?cbbd_plays_game`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  …) documents its parameters and the columns it returns.
- Inspect your remaining API usage and rate limits in the response
  headers from the [CollegeBasketballData
  API](https://collegebasketballdata.com).

## **Our Authors**

- [Saiem Gilani](https://x.com/saiemgilani)
  [![@saiemgilani](https://img.shields.io/twitter/follow/saiemgilani?color=blue&label=%40saiemgilani&logo=x&style=for-the-badge)](https://x.com/saiemgilani)
  [![@saiemgilani](https://img.shields.io/github/followers/saiemgilani?color=eee&logo=Github&style=for-the-badge)](https://github.com/saiemgilani)

### **Our Contributors**

- [Jason Lee](https://x.com/theFirmAISports)
  [![@theFirmAISports](https://img.shields.io/twitter/follow/theFirmAISports?color=blue&label=%40theFirmAISports&logo=x&style=for-the-badge)](https://x.com/theFirmAISports)
  [![@papagorgio23](https://img.shields.io/github/followers/papagorgio23?color=eee&logo=Github&style=for-the-badge)](https://github.com/papagorgio23)
- Billy Fryer
- [Ross Drucker](https://x.com/rossdrucker9)
  [![@rossdrucker9](https://img.shields.io/twitter/follow/rossdrucker9?color=blue&label=%40rossdrucker9&logo=x&style=for-the-badge)](https://x.com/rossdrucker9)
  [![@rossdrucker](https://img.shields.io/github/followers/rossdrucker?color=eee&logo=Github&style=for-the-badge)](https://github.com/rossdrucker)
- [Vladislav Shufinskiy](https://x.com/vshufinskiy)
  [![@vshufinskiy](https://img.shields.io/twitter/follow/vshufinskiy?color=blue&label=%40vshufinskiy&logo=x&style=for-the-badge)](https://x.com/vshufinskiy)
  [![@shufinskiy](https://img.shields.io/github/followers/shufinskiy?color=eee&logo=Github&style=for-the-badge)](https://github.com/shufinskiy)

### **Citation**

To cite the [**`hoopR`**](https://hoopR.sportsdataverse.org/) R package
in publications, use:

BibTeX Citation

``` bibtex
@misc{hoopr,
  author = {Saiem Gilani},
  title = {hoopR: Access Men’s Basketball Play by Play Data.},
  url = {https://hoopR.sportsdataverse.org/},
  year = {2026}
}
```

### **Related SportsDataverse packages**

- [**cfbfastR**](https://cfbfastR.sportsdataverse.org/) - college
  football
- [**hoopR**](https://hoopR.sportsdataverse.org/) - men’s basketball
- [**wehoop**](https://wehoop.sportsdataverse.org/) - women’s basketball
- [**baseballr**](https://baseballr.sportsdataverse.org/) - baseball
- [**fastRhockey**](https://fastRhockey.sportsdataverse.org/) - hockey
- [**oddsapiR**](https://oddsapiR.sportsdataverse.org/) - betting odds
- [**sportyR**](https://sportyR.sportsdataverse.org/) - playing surfaces
- [**sportsdataverse-py**](https://py.sportsdataverse.org/) - the Python
  package
- [**sportsdataverse-R**](https://r.sportsdataverse.org/) - the R
  meta-package
