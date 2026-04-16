test_that("filtre_base renvoie un data frame", {
  res <- filtre_base(species = "Human", min_height = 170)
  expect_s3_class(res, "data.frame")
})

test_that("stats_base renvoie un data frame", {
  res <- stats_base()
  expect_s3_class(res, "data.frame")
})

test_that("plot_base renvoie un ggplot", {
  p <- plot_base()
  expect_s3_class(p, "ggplot")
})
