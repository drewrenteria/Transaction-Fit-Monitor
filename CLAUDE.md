# Working on this project

Transaction Fit Monitor sorts league-wide MLB transactions down to the players
a club could get today who fit a need. Background is in README.md.

## Who does what
- Andrew picks the question, writes the main logic and writes the conclusions.
- Claude reviews, writes supporting code, checks numbers and asks questions.
- Before fixing something, explain the problem and let Andrew try it first.

## Rules
- Work on a branch. Never push to main or merge without Andrew's approval.
- R first. `python/` holds the prototype and the backtests.
- Every tunable number lives in `R/00_config.R`.
- Run `Rscript tests/run.R` after any change to availability.
- Never make up a stat. Say when a sample is small or a result is weak.
- Public data only. No club data, passwords or keys.
- Leave the daily rebuild workflow and its commit author as they are.

## Commands
- Build the page: `Rscript build.R` (needs the network)
- Run the tests: `Rscript tests/run.R`
