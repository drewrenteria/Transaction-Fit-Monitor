# Small builders so a test reads like a transaction log.

AS_OF_TEST <- as.Date("2026-07-15")

#' One transaction, dated in days before the test date.
#' Types are the ones in MARKET_OPEN and MARKET_CLOSE in R/00_config.R.
event <- function(days_ago, type, org) {
  tibble::tibble(mlbam_id = 1L, date = AS_OF_TEST - days_ago, txn_type = type,
                 org = org, scope = "MLB", level = "MLB")
}

#' Run one player's events through build_availability and return his result.
player_after <- function(...) {
  txns <- dplyr::bind_rows(...)
  txns$txn_id <- seq_len(nrow(txns))
  build_availability(txns, as_of = AS_OF_TEST)[["1"]]
}
