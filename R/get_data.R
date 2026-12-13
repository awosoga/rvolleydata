#' Load cleaned schedule data from the volleydata repository.
#'
#' @param league A string, case ignored: `"mlv"` (Major League Volleyball,
#'   2024 onward), `"lovb"` (League One Volleyball Pro, 2025 onward), or
#'   `"aupvb"` (Athletes Unlimited Pro Volleyball, 2022 to 2025). `"au"` also
#'   works for `"aupvb"`.
#' @param seasons An integer vector of seasons, or `NULL` (the default) for
#'   all available seasons. Requesting a season with no data gives a warning.
#'
#' @returns A tibble with one row per match.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |season                           |  int   |
#' |match_id                         |  chr   |
#' |parent_match_id (lovb and aupvb) |  chr   |
#' |start_time_utc                   |  dttm  |
#' |game_type                        |  chr   |
#' |venue_name                       |  chr   |
#' |home_team_id                     |  chr   |
#' |away_team_id                     |  chr   |
#' |home_team                        |  chr   |
#' |away_team                        |  chr   |
#' |home_team_set_wins               |  int   |
#' |away_team_set_wins               |  int   |
#' |is_neutral_site                  |  lgl   |
#' |status                           |  chr   |
#' @export
#'
#' @examplesIf interactive()
#' load_schedule("mlv", 2024)

load_schedule <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "schedule")
}

#' Load cleaned set data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per team per set. `zone_1` to `zone_6` hold
#'   the `player_id` of the starter in each court zone.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |set_number                       |  int   |
#' |team_involved                    |  chr   |
#' |team_name                        |  chr   |
#' |zone_1                           |  chr   |
#' |zone_2                           |  chr   |
#' |zone_3                           |  chr   |
#' |zone_4                           |  chr   |
#' |zone_5                           |  chr   |
#' |zone_6                           |  chr   |
#' |points_scored                    |  int   |
#' |served_first                     |  lgl   |
#' |started_left                     |  lgl   |
#' |set_start_time                   |  dttm  |
#' |set_end_time                     |  dttm  |
#' |duration_minutes                 |  int   |
#' |won_coin_toss                    |  lgl   |
#' @export
#'
#' @examplesIf interactive()
#' load_sets("mlv", 2024)

load_sets <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "sets")
}

#' Load cleaned officials data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per official per match.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |officials_type                   |  chr   |
#' |first_name                       |  chr   |
#' |last_name                        |  chr   |
#' |level                            |  chr   |
#' |full_name                        |  chr   |
#' @export
#'
#' @examplesIf interactive()
#' load_officials("mlv", 2024)

load_officials <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "officials")
}

#' Load cleaned play-by-play data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per touch.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |set_number                       |  int   |
#' |point_number                     |  int   |
#' |play_number                      |  int   |
#' |team_involved                    |  chr   |
#' |player_id                        |  chr   |
#' |jersey_number                    |  int   |
#' |action                           |  chr   |
#' |action_name                      |  chr   |
#' |outcome                          |  chr   |
#' |point_winner                     |  chr   |
#' |home_score                       |  int   |
#' |away_score                       |  int   |
#' |serve_speed_ms                   |  dbl   |
#' @export
#'
#' @examplesIf interactive()
#' load_pbp("mlv", 2024)

load_pbp <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "pbp")
}

#' Load cleaned player info from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per player per match, for the active roster
#'   and the reserves. `player_photo_url` and `team_logo_url` link to the
#'   player's headshot and the team's logo, where the league publishes one.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |team_involved                    |  chr   |
#' |team_name                        |  chr   |
#' |team_code                        |  chr   |
#' |team_short_name                  |  chr   |
#' |player_id                        |  chr   |
#' |first_name                       |  chr   |
#' |last_name                        |  chr   |
#' |jersey_number                    |  int   |
#' |primary_position                 |  chr   |
#' |is_foreign                       |  lgl   |
#' |is_captain                       |  lgl   |
#' |is_libero                        |  lgl   |
#' |roster_status                    |  chr   |
#' |player_name                      |  chr   |
#' |player_photo_url                 |  chr   |
#' |team_logo_url                    |  chr   |
#' |team_color                       |  chr   |
#' @export
#'
#' @examplesIf interactive()
#' load_player_info("mlv", 2024)

load_player_info <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "player-info")
}

#' Load cleaned player boxscore data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per player per set.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |team_involved                    |  chr   |
#' |team_name                        |  chr   |
#' |player_id                        |  chr   |
#' |first_name                       |  chr   |
#' |last_name                        |  chr   |
#' |jersey_number                    |  int   |
#' |is_captain                       |  lgl   |
#' |is_libero                        |  lgl   |
#' |sets_played                      |  int   |
#' |set_number                       |  int   |
#' |set_starting_position            |  chr   |
#' |serves                           |  int   |
#' |serve_errors                     |  int   |
#' |serve_aces                       |  int   |
#' |serve_efficiency                 |  dbl   |
#' |attack_attempts                  |  int   |
#' |attack_errors                    |  int   |
#' |attack_kills                     |  int   |
#' |spike_hp                         |  int   |
#' |attack_success_ratio             |  dbl   |
#' |attack_efficiency                |  dbl   |
#' |receptions                       |  int   |
#' |reception_errors                 |  int   |
#' |positive_reception_ratio         |  dbl   |
#' |perfect_reception_ratio          |  dbl   |
#' |block_points                     |  int   |
#' |block_touches                    |  int   |
#' |successful_digs                  |  int   |
#' |assists                          |  int   |
#' |earned_points                    |  int   |
#' |points                           |  int   |
#' |net_points                       |  int   |
#' |player_name                      |  chr   |
#' @export
#'
#' @examplesIf interactive()
#' load_player_boxscore("mlv", 2024)

load_player_boxscore <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "player-boxscore")
}

#' Load cleaned team boxscore data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per team per set.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |team_involved                    |  chr   |
#' |team_name                        |  chr   |
#' |set_number                       |  int   |
#' |serves                           |  int   |
#' |serve_errors                     |  int   |
#' |serve_aces                       |  int   |
#' |serve_efficiency                 |  dbl   |
#' |attack_attempts                  |  int   |
#' |attack_errors                    |  int   |
#' |attack_kills                     |  int   |
#' |spike_hp                         |  int   |
#' |attack_success_ratio             |  dbl   |
#' |attack_efficiency                |  dbl   |
#' |receptions                       |  int   |
#' |reception_errors                 |  int   |
#' |positive_reception_ratio         |  dbl   |
#' |perfect_reception_ratio          |  dbl   |
#' |block_points                     |  int   |
#' |block_touches                    |  int   |
#' |successful_digs                  |  int   |
#' |assists                          |  int   |
#' |earned_points                    |  int   |
#' |points                           |  int   |
#' |net_points                       |  int   |
#' @export
#'
#' @examplesIf interactive()
#' load_team_boxscore("mlv", 2024)

load_team_boxscore <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "team-boxscore")
}

#' Load cleaned team staff data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per staff member per team per match.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |team_involved                    |  chr   |
#' |team_name                        |  chr   |
#' |team_code                        |  chr   |
#' |staff_type                       |  chr   |
#' |first_name                       |  chr   |
#' |last_name                        |  chr   |
#' |full_name                        |  chr   |
#' @export
#'
#' @examplesIf interactive()
#' load_team_staff("mlv", 2024)

load_team_staff <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "team-staff")
}

#' Load cleaned events log data from the volleydata repository.
#'
#' @inheritParams load_schedule
#'
#' @returns A tibble with one row per match event. One event can hold more than
#'   one `event_type`, such as a rally and the libero swap after it, which then
#'   share an `event_number`. A `newLibero` event has a row per libero named.
#' |Column Name                      |  Type  |
#' |:------------------------------- |:-------|
#' |league                           |  chr   |
#' |match_id                         |  chr   |
#' |season                           |  int   |
#' |set_number                       |  int   |
#' |event_number                     |  int   |
#' |event_type                       |  chr   |
#' |event_time                       |  dttm  |
#' |event_end_time                   |  dttm  |
#' |team_involved                    |  chr   |
#' |player_id                        |  chr   |
#' |jersey_number                    |  int   |
#' |player_in_id                     |  chr   |
#' |player_in_jersey_number          |  int   |
#' |player_out_id                    |  chr   |
#' |player_out_jersey_number         |  int   |
#' |staff_type                       |  chr   |
#' |point_winner                     |  chr   |
#' |is_verified                      |  lgl   |
#' |is_super_point                   |  lgl   |
#' |super_point_team                 |  chr   |
#' |is_libero                        |  lgl   |
#' |is_exceptional_substitution      |  lgl   |
#' |is_approved                      |  lgl   |
#' |sanction_type                    |  chr   |
#' |challenge_reason                 |  chr   |
#' |challenge_method                 |  chr   |
#' |challenge_response               |  chr   |
#' |challenge_score_change           |  chr   |
#' |challenge_requested_time         |  dttm  |
#' |home_score                       |  int   |
#' |away_score                       |  int   |
#' @export
#'
#' @examplesIf interactive()
#' load_events_log("mlv", 2024)

load_events_log <- function(league = NULL, seasons = NULL) {
  get_data(league, seasons, "events-log")
}
