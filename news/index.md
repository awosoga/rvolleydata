# Changelog

## rvolleydata 3.0.0

### Breaking changes

- Data is now read from the re-published volleydata release, stored as
  parquet instead of CSV. Most columns keep their CSV names. “Upgrading
  from the CSV data” below lists every column that moved, was renamed or
  was dropped, and each function’s help page lists its columns. Notably:
  - `match_id` is now character in every dataset.
  - Times are date-times (`POSIXct`, UTC) instead of strings.
  - The `league` column now holds `"mlv"`, `"lovb"` or `"aupvb"`.
- The Athletes Unlimited league code is now `"aupvb"`. `"au"` still
  works.

### New features

- [`load_sets()`](https://awosoga.github.io/rvolleydata/reference/load_sets.md)
  returns one row per team per set: starting lineup by court zone,
  points scored, who served first, and set timing.
- [`load_player_info()`](https://awosoga.github.io/rvolleydata/reference/load_player_info.md)
  has `player_photo_url` and `team_logo_url`, links to each player’s
  headshot and team’s logo.

### Bug fixes

- `league` is now checked properly: an unknown league, `NULL`, or more
  than one league gives a clear error.
- Loaders now work when called through
  [`lapply()`](https://rdrr.io/r/base/lapply.html),
  [`purrr::map()`](https://purrr.tidyverse.org/reference/map.html),
  [`do.call()`](https://rdrr.io/r/base/do.call.html), or under another
  name.
- Since LOVB seasons start in December, the `season` column is adjusted
  accordingly instead of strictly looking at the calendar year.
  Requesting a season with no data gives a warning instead of an error
  or silently missing rows.
- A failed download is now an error in every loader. Previously
  [`load_pbp()`](https://awosoga.github.io/rvolleydata/reference/load_pbp.md)
  and
  [`load_events_log()`](https://awosoga.github.io/rvolleydata/reference/load_events_log.md)
  silently returned partial or empty data.

### Minor changes

- Dependencies reduced to nanoparquet (dplyr, lubridate, readr and
  tibble dropped).

### Upgrading from the CSV data

Most columns keep their CSV names, so code written against the CSV data
mostly runs unchanged. The differences are listed below.

In every dataset:

- `match_id` is text instead of a number.
- `match_datetime` is gone. Join
  [`load_schedule()`](https://awosoga.github.io/rvolleydata/reference/load_schedule.md)
  on `match_id` and use `start_time_utc`.
- Times are UTC date-times instead of text.
- `team_involved` (`home` or `away`) is in every dataset that has a
  team.

Columns that moved, were renamed or were dropped:

| Dataset | CSV column | Now |
|----|----|----|
| schedule | `date` | `start_time_utc`, a UTC date-time |
| schedule | `phase` | `game_type`: `regular season`, `quarter-final`, `semi-final`, `final`, `all-star`, `golden set`, `preseason` or `exhibition`. The week labels are gone. |
| schedule | `result` | Dropped. Use `home_team_set_wins` and `away_team_set_wins`. |
| pbp | `set` | `set_number` |
| pbp | `home_team_name`, `away_team_name` | Dropped. Join [`load_schedule()`](https://awosoga.github.io/rvolleydata/reference/load_schedule.md). |
| player_info | `set_1_is_starter` to `set_5_starting_position` | `set_starting_position` in [`load_player_boxscore()`](https://awosoga.github.io/rvolleydata/reference/load_player_boxscore.md), or `zone_1` to `zone_6` in [`load_sets()`](https://awosoga.github.io/rvolleydata/reference/load_sets.md) |
| player_info | `is_confederation` | Dropped |
| player_boxscore | `player_number` | `jersey_number` |
| player_boxscore | `id` | Dropped. The new `player_id` identifies the player. |
| team_boxscore | `id` | Dropped |
| events_log | `set` | `set_number` |
| events_log | `opening_set_*` and `deciding_set_*` (coin toss winner, serving team, left side team) | `won_coin_toss`, `served_first` and `started_left` in [`load_sets()`](https://awosoga.github.io/rvolleydata/reference/load_sets.md) |
| events_log | `set_start_time`, `set_end_time`, `set_duration`, `set_final_home_score`, `set_final_away_score` | `set_start_time`, `set_end_time`, `duration_minutes` and `points_scored` in [`load_sets()`](https://awosoga.github.io/rvolleydata/reference/load_sets.md) |
| events_log | `home_team_starter_position_1` to `away_team_starter_position_6` | `zone_1` to `zone_6` in [`load_sets()`](https://awosoga.github.io/rvolleydata/reference/load_sets.md), as player IDs instead of jersey numbers |
| events_log | `rally_start_time`, `rally_end_time`, `rally_point_winner` | `event_time`, `event_end_time`, `point_winner` |
| events_log | `libero_enters`, `libero_jersey_number`, `libero_substitute_jersey_number`, `substitute_in_jersey_number`, `substitute_out_jersey_number` | `player_in_jersey_number` and `player_out_jersey_number`, plus `player_in_id` and `player_out_id` |
| events_log | `challenge_at_home_score`, `challenge_at_away_score`, `current_home_score`, `current_away_score` | `home_score`, `away_score` |
| events_log | `challenge_approved` | `is_approved` (the field was a technical timeout’s approval) |
| events_log | `requested` | `challenge_requested_time` |
| events_log | `is_exceptional` | `is_exceptional_substitution` |
| events_log | `verified_time`, `verified_method` | `is_verified` |
| events_log | `players`, `liberos_home`, `liberos_away` | One `newLibero` row per libero, with `player_id` and `jersey_number` |
| events_log | `home_team_p1` to `away_team_p6`, `serving_team`, `left_side` | Dropped. They were only filled on `manualChange` events, a scorer’s correction. Those rows remain, with the corrected `home_score` and `away_score`. |
| events_log | `balance_*` | Dropped |
| events_log | `sanction_remark`, `sanction_staff_role`, `staff_first_name`, `staff_last_name`, `super_point_time`, `_id` | Dropped. `staff_type` and `is_super_point` remain. |

New columns:

- schedule: `venue_name`, `home_team_id`, `away_team_id`,
  `is_neutral_site`, `status`, and `parent_match_id` for LOVB and AU.
- pbp: `play_number`, `player_id`, `action_name` (the skill spelled out)
  and `serve_speed_ms`.
- player_info: `player_photo_url` and `team_logo_url`.
- player_boxscore: `player_id`.
- events_log: `event_number`, `player_id`, `jersey_number`,
  `player_in_id`, `player_out_id`, `is_libero`, `is_super_point` and
  `is_verified`.
- team_staff: `team_code`.

Values that changed:

- The schedule now includes upcoming matches, with `status` `scheduled`.
  Filter on `status == "completed"` for played matches only.
- `primary_position` is a word instead of a number: 1 is `libero`, 2
  `outside hitter`, 3 `opposite`, 4 `middle blocker` and 5 `setter`.
- The AU schedule has one row per match. The CSV repeated some matches,
  giving 251 rows for 139 matches.
- AU team names are cleaned up, such as `Team Valentin-Anderson` for
  `Team Valentin- Anderson`.
- MLV match 2145783, a neutral-site 2024 semi-final, lists home and away
  the other way round from the CSV.

## rvolleydata 2.0.0

CRAN release: 2026-01-08

### Major changes

- Deprecated all `load_league_xxx()` functions in favor of more general
  functions:
  - `load_pbp(league, seasons)`
  - `load_player_info(league, seasons)`
  - `load_events_log(league, seasons)`
  - `load_officials(league, seasons)`
  - `load_schedule(league, seasons)`
  - `load_team_staff(league, seasons)`
  - `load_team_boxscore(league, seasons)`
  - `load_player_boxscore(league, seasons)`

### Minor changes

- Updated AU data to match structure of MLV and LOVB.

## rvolleydata 1.1.1

### Patches

- Correct the documentation for different functions
- Fixed the `load_mlv_schedule()` function

## rvolleydata 1.1.0

CRAN release: 2025-10-20

### Minor changes

- Added `load_xxx_player_boxscore()` and `load_xxx_team_boxscore()`
  functions for MLV and LOVB.
- Updated logo courtesy of [Rebecca Lai](https://rebeccalai.net).
- `load_xxx_player_boxscore()` as `load_xxx_player_info()` for semantic
  consistency.

## rvolleydata 1.0.0

CRAN release: 2025-09-02

### Major changes

- Contains the following functions:

- `load_aupvb_leaderboards()`

- `load_aupvb_pbp()`

- `load_aupvb_player_info()`

- `load_lovb_events_log()`

- `load_lovb_officials()`

- `load_lovb_pbp()`

- `load_lovb_player_info()`

- `load_lovb_schedule()`

- `load_lovb_team_saff()`

- `load_mlv_events_log()`

- `load_mlv_officials()`

- `load_mlv_pbp()`

- `load_mlv_player_info()`

- `load_mlv_schedule()`

- `load_mlv_team_staff()`

- Added logo and badges to README file.

- Initial CRAN submission.
