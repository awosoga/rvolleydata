# Load cleaned events log data from the volleydata repository.

Load cleaned events log data from the volleydata repository.

## Usage

``` r
load_events_log(league = NULL, seasons = NULL)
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

A tibble with one row per match event. One event can hold more than one
`event_type`, such as a rally and the libero swap after it, which then
share an `event_number`. A `newLibero` event has a row per libero named.

|                             |      |
|-----------------------------|------|
| Column Name                 | Type |
| league                      | chr  |
| match_id                    | chr  |
| season                      | int  |
| set_number                  | int  |
| event_number                | int  |
| event_type                  | chr  |
| event_time                  | dttm |
| event_end_time              | dttm |
| team_involved               | chr  |
| player_id                   | chr  |
| jersey_number               | int  |
| player_in_id                | chr  |
| player_in_jersey_number     | int  |
| player_out_id               | chr  |
| player_out_jersey_number    | int  |
| staff_type                  | chr  |
| point_winner                | chr  |
| is_verified                 | lgl  |
| is_super_point              | lgl  |
| super_point_team            | chr  |
| is_libero                   | lgl  |
| is_exceptional_substitution | lgl  |
| is_approved                 | lgl  |
| sanction_type               | chr  |
| challenge_reason            | chr  |
| challenge_method            | chr  |
| challenge_response          | chr  |
| challenge_score_change      | chr  |
| challenge_requested_time    | dttm |
| home_score                  | int  |
| away_score                  | int  |

## Examples

``` r
if (FALSE) { # interactive()
load_events_log("mlv", 2024)
}
```
