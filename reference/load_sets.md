# Load cleaned set data from the volleydata repository.

Load cleaned set data from the volleydata repository.

## Usage

``` r
load_sets(league = NULL, seasons = NULL)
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

A tibble with one row per team per set. `zone_1` to `zone_6` hold the
`player_id` of the starter in each court zone.

|                  |      |
|------------------|------|
| Column Name      | Type |
| league           | chr  |
| match_id         | chr  |
| season           | int  |
| set_number       | int  |
| team_involved    | chr  |
| team_name        | chr  |
| zone_1           | chr  |
| zone_2           | chr  |
| zone_3           | chr  |
| zone_4           | chr  |
| zone_5           | chr  |
| zone_6           | chr  |
| points_scored    | int  |
| served_first     | lgl  |
| started_left     | lgl  |
| set_start_time   | dttm |
| set_end_time     | dttm |
| duration_minutes | int  |
| won_coin_toss    | lgl  |

## Examples

``` r
if (FALSE) { # interactive()
load_sets("mlv", 2024)
}
```
