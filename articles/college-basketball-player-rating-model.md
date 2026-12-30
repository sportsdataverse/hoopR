# Men's College Basketball Player Rating Model

**How good is this player?** The box score says what they did. On-court
results say what happened to the score while they played.
[`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md)
returns one rating that uses both: it starts from the box score, then
moves toward the on-court results. It is in points per 100 possessions
against an average Division I player.

The numbers under [How did it do?](#how-did-it-do) come from the test in
the [sportsdataverse-py
write-up](https://py.sportsdataverse.org/docs/guides/models/college-blended-rating).
Everything else is computed here from the published ratings.

## Which rating should I use?

`hoopR` has three league-wide ratings of college players. They answer
different questions, so don’t rank players from two of them together.

| Loader | Reads | Use it for |
|----|----|----|
| [`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md) | Box score, minutes, team strength, last season and on-court results | The best single guess at how good a player is |
| [`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md) | On-court results only | What happened with the player on the floor ([article](https://hoopR.sportsdataverse.org/articles/college-basketball-rapm-model.md)) |
| [`load_mbb_player_value()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md) | Box score only | What the box score alone says ([article](https://hoopR.sportsdataverse.org/articles/college-basketball-player-value-model.md)) |

## Loading the ratings

``` r

library(hoopR)
library(dplyr)
library(ggplot2)

ratings <- load_ncaa_mbb_blended_rating(seasons = 2026)

ratings |>
  summarise(players = n(), rated = sum(has_rating))
#> # A tibble: 1 × 2
#>   players rated
#>     <int> <int>
#> 1    4978  3054
```

There is one row per player and season, starting with 2013 (2012-13). A
player needs 1,000 possessions, offense and defense together, to get a
rating. The others are listed with `has_rating` `FALSE` and an empty
rating. That means not rated, not average.

``` r

ratings |>
  filter(has_rating) |>
  arrange(desc(rating)) |>
  select(player, team, class, off_poss, offense, defense, rating) |>
  mutate(across(offense:rating, \(x) round(x, 1))) |>
  head(15)
#> # A tibble: 15 × 7
#>    player           team            class off_poss offense defense rating
#>    <chr>            <chr>           <chr>    <int>   <dbl>   <dbl>  <dbl>
#>  1 Zuby Ejiofor     St. John's (NY) Sr.       1961     6.7     8.5   15.2
#>  2 Maliq Brown      Duke            Sr.       1247     4       9.9   13.9
#>  3 Joseph Tugler    Houston         Jr.       1417     3      10.8   13.9
#>  4 Cameron Boozer   Duke            Fr.       2116     8.4     5.1   13.5
#>  5 Joshua Jefferson Iowa St.        Sr.       1854     6.5     6.3   12.7
#>  6 Tamin Lipsey     Iowa St.        Sr.       1832     7.6     5.1   12.6
#>  7 Tarris Reed Jr.  UConn           Sr.       1563     3.9     8.5   12.4
#>  8 JT Toppin        Texas Tech      Jr.       1495     5.8     6.5   12.3
#>  9 Yaxel Lendeborg  Michigan        Sr.       2128     6.2     5.8   12  
#> 10 Graham Ike       Gonzaga         Sr.       1667     6.1     5.8   12  
#> 11 Braden Smith     Purdue          Sr.       2184     8.7     2.9   11.6
#> 12 Mohamed Wague    Oklahoma        Sr.       1402     3       8.4   11.4
#> 13 Motiejus Krivas  Arizona         Jr.       1766     2.9     8.2   11.1
#> 14 Tobe Awaka       Arizona         Sr.       1430     3.2     7.8   11  
#> 15 Flory Bidunga    Kansas          So.       1869     2.3     8.6   10.9
```

`rating` is `offense` plus `defense`, and higher is better in all three,
defense included. Read the list in tiers, not as an exact order.

## How it works

1.  **The start.** The player’s box score and minutes, how strong the
    team is, last season’s rating, and whether they are new to college
    basketball.
2.  **The update.** Every stretch of play with the same ten players on
    the floor. A player whose team did better or worse than expected in
    those stretches moves up or down. Results from last season count
    too, but less.

Each season is rated on its own games and on earlier seasons only.

## Players and their teams

`team_rating` is the team’s own rating on the same scale. Good teams
have good players, but some strong players are on weak teams:

``` r

rated <- ratings |>
  filter(has_rating, !is.na(team_rating))

ggplot(rated, aes(team_rating, rating)) +
  geom_hline(yintercept = 0, colour = "grey70") +
  geom_point(alpha = 0.25, size = 0.9, colour = "#2C3D50") +
  labs(
    title = "Player rating against team rating, 2025-26",
    subtitle = "Men's Division I players with 1,000+ possessions",
    x = "Team rating (points per 100 possessions)",
    y = "Player rating (points per 100 possessions)",
    caption = "Data: hoopR::load_ncaa_mbb_blended_rating()"
  ) +
  theme_minimal()
```

![Scatter plot of each rated player's rating against the team's rating
in 2025-26 men's college basketball. The two rise together, with a wide
spread of players on every
team.](college-basketball-player-rating-model_files/figure-html/team-1.png)

The five best rated players on teams below the Division I average:

``` r

rated |>
  filter(team_rating < 0) |>
  slice_max(rating, n = 5) |>
  select(player, team, class, rating, team_rating) |>
  mutate(across(c(rating, team_rating), \(x) round(x, 1)))
#> # A tibble: 5 × 5
#>   player              team               class rating team_rating
#>   <chr>               <chr>              <chr>  <dbl>       <dbl>
#> 1 Dylan Faulkner      Samford            Jr.      6          -2.2
#> 2 Michael Osei-Bonsu  Missouri St.       Sr.      5.8        -1.7
#> 3 Jason Rivera-Torres Monmouth           Jr.      5.4        -1.5
#> 4 Christian Reeves    Col. of Charleston Jr.      5          -0.6
#> 5 Niko Rocak          UC Davis           Sr.      4.9        -1.6
```

## Following a player across seasons

stats.ncaa.org gives a player a new `player_id` every season.
`person_id` stays the same, so use it to join seasons. About 2 in 100
returning players still get a new one.

``` r

two <- load_ncaa_mbb_blended_rating(seasons = 2025:2026) |>
  filter(has_rating)

pairs <- inner_join(
  two |> filter(season == 2025) |> select(person_id, rating_2025 = rating),
  two |> filter(season == 2026) |> select(person_id, rating_2026 = rating),
  by = "person_id", relationship = "one-to-one"
)
c(players = nrow(pairs), r = round(cor(pairs$rating_2025, pairs$rating_2026), 2))
#> players       r 
#> 1483.00    0.83
```

That correlation is high partly by design: last season’s rating is one
of the things the new one starts from. It isn’t evidence that the rating
is right. The next section is.

## How did it do?

The rule was written before anything was fitted: rate players through
January, then predict the margin of every later stretch of play. The
error is squared points per 100 possessions, over the 2023 to 2026
seasons (7,915 games). Each row says how much lower this rating’s error
was than a rival’s, with a 95% range from whole games.

| Rival                            | Lower error by       | Seasons won |
|----------------------------------|----------------------|-------------|
| Box score alone                  | 1.47 (0.88 to 2.07)  | 3 of 4      |
| On-court results alone           | 6.90 (5.55 to 8.22)  | 4 of 4      |
| Team ratings alone               | 8.25 (6.92 to 9.57)  | 4 of 4      |
| Its own start, before the update | 0.10 (-0.01 to 0.21) | 1 of 4      |

A season counts as won when its own 95% range is on the rating’s side of
zero. These are small steps: the error itself is about 2,799, and most
of that is the luck of a few possessions.

It also said the most about the next season. Its correlation with a
player’s on-court results a year later was 0.56, against 0.55 for the
box score alone and 0.51 for this season’s on-court results.

## Limitations

- **The on-court part adds nothing we could measure.** Most of the
  rating is its start, as the last row of the table shows.
- **It is no better at the margin of a whole game.** Its typical miss is
  9.17 points, against 9.13 for the box score alone and 9.14 for team
  ratings alone.
- **The box score rival doesn’t use minutes, and this rating does.** So
  it isn’t a win over every possible box score rating.
- **Only 2026 was fully unseen.** An earlier study had looked at a box
  score rating on 2016 to 2025. In 2026 this rating beat the box score
  alone by 1.9.
- **`low_80` and `high_80` are empty so far.** They are not error bars.
  They say where a rating should stand at the end of the season in
  progress, and only a file built between February 1 and the end of
  March fills them in.
- **The season in progress is a snapshot.** The help page of
  [`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md)
  says how recent it is.

## Where to go next

- [Men’s college
  RAPM](https://hoopR.sportsdataverse.org/articles/college-basketball-rapm-model.md),
  [player
  value](https://hoopR.sportsdataverse.org/articles/college-basketball-player-value-model.md),
  [team
  ratings](https://hoopR.sportsdataverse.org/articles/college-basketball-team-ratings-model.md)
  and [win
  probability](https://hoopR.sportsdataverse.org/articles/college-basketball-win-probability-model.md).
- Reference:
  [`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md).
