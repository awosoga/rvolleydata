# Load cleaned schedule data from the volleydata repository.

Load cleaned schedule data from the volleydata repository.

## Usage

``` r
load_schedule(league = NULL, seasons = NULL)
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

A tibble with one row per match.

|                                  |      |
|----------------------------------|------|
| Column Name                      | Type |
| league                           | chr  |
| season                           | int  |
| match_id                         | chr  |
| parent_match_id (lovb and aupvb) | chr  |
| start_time_utc                   | dttm |
| game_type                        | chr  |
| venue_name                       | chr  |
| home_team_id                     | chr  |
| away_team_id                     | chr  |
| home_team                        | chr  |
| away_team                        | chr  |
| home_team_set_wins               | int  |
| away_team_set_wins               | int  |
| is_neutral_site                  | lgl  |
| status                           | chr  |

## Examples

``` r
if (FALSE) { # interactive()
load_schedule("mlv", 2024)
}
```
