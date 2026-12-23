library(rddtools)

data(house)
rd <- rdd_data(x = house$x, y = house$y, cutpoint = 0)

context("summary.rdd_reg_np coef consistency")

test_that("coef(summary(rdd_reg_np())) returns coefficient matrix like summary.lm", {
  reg_np <- rdd_reg_np(rd)
  s_np <- summary(reg_np)
  cf_np <- coef(s_np)

  expect_true(is.matrix(cf_np))
  expect_equal(cf_np, reg_np$coefMat)
  expect_equal(s_np$coefficients, reg_np$coefMat)
  expect_equal(colnames(cf_np), c("Estimate", "Std. Error", "z value", "Pr(>|z|)"))
  expect_equal(rownames(cf_np), "D")
  expect_equal(coef(reg_np), c(D = cf_np["D", "Estimate"]))
})

test_that("coef(summary(rdd_reg_np(..., inference='lm'))) matches lm summary coef format", {
  reg_lm <- rdd_reg_lm(rd)
  reg_np_lm <- rdd_reg_np(rd, inference = "lm")
  cf_lm <- coef(summary(reg_lm))
  cf_np_lm <- coef(summary(reg_np_lm))

  expect_true(is.matrix(cf_np_lm))
  expect_equal(cf_np_lm, reg_np_lm$coefMat)
  expect_equal(dimnames(cf_np_lm), dimnames(cf_lm))

  reg_np_same <- rdd_reg_np(rd, slope = "same", inference = "lm")
  cf_np_same <- coef(summary(reg_np_same))
  expect_true(is.matrix(cf_np_same))
  expect_equal(rownames(cf_np_same), c("(Intercept)", "D", "x"))
  expect_equal(colnames(cf_np_same), colnames(cf_lm))
})
