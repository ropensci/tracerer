test_that("C++ functions can only be called by symbol", {
  # CRAN gives a NOTE if this is not the case
  dll <- getLoadedDLLs()[["tracerer"]]
  expect_false(dll[["dynamicLookup"]])
  expect_error(
    .Call("_tracerer_calc_std_error_of_mean_cpp", PACKAGE = "tracerer"),
    "not available for .Call"
  )
})
