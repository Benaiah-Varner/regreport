test_that("reg_table returns expected columns", {
  model <- lm(mpg ~ wt + hp, data = mtcars)
  tbl <- reg_table(model)

  expect_true(is.data.frame(tbl))
  expect_true(all(c("term", "estimate", "p_value") %in% names(tbl)))
  expect_equal(nrow(tbl), 3)
})

test_that("model_fit returns one row", {
  model <- lm(mpg ~ wt + hp, data = mtcars)
  fit <- model_fit(model)

  expect_true(is.data.frame(fit))
  expect_equal(nrow(fit), 1)
  expect_true("r_squared" %in% names(fit))
})

test_that("interpret_coef returns text", {
  model <- lm(mpg ~ wt + hp, data = mtcars)
  txt <- interpret_coef(model, "wt")

  expect_true(is.character(txt))
  expect_true(grepl("one-unit increase", txt))
})

test_that("reg_summary returns text", {
  model <- lm(mpg ~ wt + hp, data = mtcars)
  txt <- reg_summary(model)

  expect_true(is.character(txt))
  expect_true(grepl("model explains", txt))
})
