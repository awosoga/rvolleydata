# Load cleaned team boxscore data from the volleydata repository.

Load cleaned team boxscore data from the volleydata repository.

## Usage

``` r
load_team_boxscore(league = NULL, seasons = NULL)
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

A tibble with one row per team per set.

|                          |      |
|--------------------------|------|
| Column Name              | Type |
| league                   | chr  |
| match_id                 | chr  |
| season                   | int  |
| team_involved            | chr  |
| team_name                | chr  |
| set_number               | int  |
| serves                   | int  |
| serve_errors             | int  |
| serve_aces               | int  |
| serve_efficiency         | dbl  |
| attack_attempts          | int  |
| attack_errors            | int  |
| attack_kills             | int  |
| spike_hp                 | int  |
| attack_success_ratio     | dbl  |
| attack_efficiency        | dbl  |
| receptions               | int  |
| reception_errors         | int  |
| positive_reception_ratio | dbl  |
| perfect_reception_ratio  | dbl  |
| block_points             | int  |
| block_touches            | int  |
| successful_digs          | int  |
| assists                  | int  |
| earned_points            | int  |
| points                   | int  |
| net_points               | int  |

## Examples

``` r
if (FALSE) { # interactive()
load_team_boxscore("mlv", 2024)
}
```
