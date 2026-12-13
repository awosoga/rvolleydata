get_data <- function(league, seasons, type) {
  league <- tolower(league)
  if (identical(league, "au")) league <- "aupvb" # league code before 3.0.0
  stopifnot(
    "league must be one of 'mlv', 'lovb', or 'aupvb'" =
      length(league) == 1 && league %in% c("mlv", "lovb", "aupvb")
  )

  data <- nanoparquet::read_parquet(
    url(sprintf(
      "https://github.com/awosoga/volleydata/releases/download/%s/%s_%s.parquet",
      type, league, gsub("-", "_", type)
    )),
    options = nanoparquet::parquet_options(class = c("tbl_df", "tbl"))
  )

  if (is.null(seasons)) {
    return(data)
  }
  missing <- setdiff(seasons, data$season)
  if (length(missing) > 0) {
    warning("No ", league, " ", type, " data for season(s) ", toString(missing), call. = FALSE)
  }
  data[data$season %in% seasons, ]
}
