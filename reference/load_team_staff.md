# Load cleaned team staff data from the volleydata repository.

Load cleaned team staff data from the volleydata repository.

## Usage

``` r
load_team_staff(league = NULL, seasons = NULL)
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

A tibble with one row per staff member per team per match.

|               |      |
|---------------|------|
| Column Name   | Type |
| league        | chr  |
| match_id      | chr  |
| season        | int  |
| team_involved | chr  |
| team_name     | chr  |
| team_code     | chr  |
| staff_type    | chr  |
| first_name    | chr  |
| last_name     | chr  |
| full_name     | chr  |

## Examples

``` r
if (FALSE) { # interactive()
load_team_staff("mlv", 2024)
}
```
