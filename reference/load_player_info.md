# Load cleaned player info from the volleydata repository.

Load cleaned player info from the volleydata repository.

## Usage

``` r
load_player_info(league = NULL, seasons = NULL)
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

A tibble with one row per player per match, for the active roster and
the reserves. `player_photo_url` and `team_logo_url` link to the
player's headshot and the team's logo, where the league publishes one.

|                  |      |
|------------------|------|
| Column Name      | Type |
| league           | chr  |
| match_id         | chr  |
| season           | int  |
| team_involved    | chr  |
| team_name        | chr  |
| team_code        | chr  |
| team_short_name  | chr  |
| player_id        | chr  |
| first_name       | chr  |
| last_name        | chr  |
| jersey_number    | int  |
| primary_position | chr  |
| is_foreign       | lgl  |
| is_captain       | lgl  |
| is_libero        | lgl  |
| roster_status    | chr  |
| player_name      | chr  |
| player_photo_url | chr  |
| team_logo_url    | chr  |
| team_color       | chr  |

## Examples

``` r
if (FALSE) { # interactive()
load_player_info("mlv", 2024)
}
```
