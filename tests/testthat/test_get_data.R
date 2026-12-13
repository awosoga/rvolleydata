test_that("an invalid league errors before any download", {
  for (league in list("nba", NULL, c("mlv", "lovb"), 2023)) {
    expect_error(load_schedule(league), "league must be one of")
  }
})

test_that("'au' and upper case resolve to aupvb, and seasons filter", {
  skip_on_cran()
  skip_if_offline()
  x <- load_schedule("AU", 2025)
  expect_gt(nrow(x), 0)
  expect_equal(unique(x$league), "aupvb")
  expect_equal(unique(x$season), 2025L)
  expect_s3_class(x, "tbl_df")
})

test_that("loaders work through lapply and do.call", {
  skip_on_cran()
  skip_if_offline()
  out <- lapply(c("mlv", "lovb"), load_schedule)
  expect_equal(vapply(out, function(x) unique(x$league), ""), c("mlv", "lovb"))
  expect_gt(nrow(do.call(load_team_staff, list("mlv", 2025))), 0)
})

test_that("seasons without data warn and the rest are returned", {
  skip_on_cran()
  skip_if_offline()
  expect_warning(x <- load_officials("lovb", c(2023, 2025)), "2023")
  expect_equal(unique(x$season), 2025L)
})

test_that("seasons are not capped at the current calendar year", {
  skip_on_cran()
  skip_if_offline()
  next_year <- as.integer(format(Sys.Date(), "%Y")) + 1L
  expect_no_error(suppressWarnings(load_schedule("lovb", next_year)))
  x <- load_schedule("lovb")
  expect_equal(nrow(load_schedule("lovb", unique(x$season))), nrow(x))
})

test_that("every loader returns data", {
  skip_on_cran()
  skip_if_offline()
  loaders <- list(
    load_schedule, load_sets, load_officials, load_pbp, load_player_info,
    load_player_boxscore, load_team_boxscore, load_team_staff, load_events_log
  )
  for (load in loaders) {
    expect_gt(nrow(load("mlv", 2025)), 0)
  }
})
