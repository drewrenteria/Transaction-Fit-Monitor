# Who is gettable today? Each test is one player's story and the answer the
# board has to give.
# Run from the project root: Rscript tests/run.R

test_that("a player designated and then claimed is off the board", {
  result <- player_after(
    event(5, "DFA",     "Pirates"),
    event(2, "Claimed", "Reds")
  )

  expect_false(result$avail)
  expect_equal(result$st, "Claimed")
  expect_equal(result$by, "Reds")
})
