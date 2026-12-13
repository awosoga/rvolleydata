# Load cleaned play-by-play data from the volleydata repository.

Load cleaned play-by-play data from the volleydata repository.

## Usage

``` r
load_pbp(league = NULL, seasons = NULL)
```

## Arguments

- league:

  A string, case ignored: `"mlv"` (Major League Volleyball, 2024
  onward), `"lovb"` (League One Volleyball Pro, 2025 onward), or
  `"aupvb"` (Athletes Unlimited Pro Volleyball, 2022 to 2025). `"au"`
  also works for `"aupvb"`.

- seasons:

  An integer vector of seasons, or `NULL` (the default) for all
  available seasons. Requesting a season with no data gives a warning.

## Value

A tibble with one row per touch.

|                |      |
|----------------|------|
| Column Name    | Type |
| league         | chr  |
| match_id       | chr  |
| season         | int  |
| set_number     | int  |
| point_number   | int  |
| play_number    | int  |
| team_involved  | chr  |
| player_id      | chr  |
| jersey_number  | int  |
| action         | chr  |
| action_name    | chr  |
| outcome        | chr  |
| point_winner   | chr  |
| home_score     | int  |
| away_score     | int  |
| serve_speed_ms | dbl  |

## Examples

``` r
if (FALSE) { # interactive()
load_pbp("mlv", 2024)
}
```
