#!/usr/bin/env Rscript
# Runs every test. No network needed.
suppressPackageStartupMessages(library(testthat))
source("R/00_config.R")
source("R/04_availability.R")
source("tests/helpers.R")
test_file("tests/test_availability.R", env = globalenv(), stop_on_failure = TRUE)
