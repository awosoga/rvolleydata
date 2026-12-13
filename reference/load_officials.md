# Load cleaned officials data from the volleydata repository.

Load cleaned officials data from the volleydata repository.

## Usage

``` r
load_officials(league = NULL, seasons = NULL)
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

A tibble with one row per official per match.

|                |      |
|----------------|------|
| Column Name    | Type |
| league         | chr  |
| match_id       | chr  |
| season         | int  |
| officials_type | chr  |
| first_name     | chr  |
| last_name      | chr  |
| level          | chr  |
| full_name      | chr  |

## Examples

``` r
if (FALSE) { # interactive()
load_officials("mlv", 2024)
}
```
