
# File: tests/testthat/test-sample_app.R
library(shinytest2)
pkgload::load_all()

test_sample_fcm_app <- function() {
  test_env_store <- new.env(parent=.GlobalEnv)
  x <- fcmconfr::sample_fcms$simple_fcms$conventional_fcms
  test_env_store$x <- x
  fcmconfr_gui(search_env = test_env_store)
}

test_that("fcmconfr_gui works", {
  # Don't run these tests on the CRAN build servers
  skip_on_cran()

  app <- AppDriver$new(test_sample_fcm_app(), variant = platform_variant(), height = 765, width = 1201)

  app$set_inputs(adj_matrices = "x")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(state_vector_tabs = "Clamping Vector")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(clamping_Public.Education.Programs = 1)
  app$set_inputs(nav_panel = "Agg. and Monte Carlo Options")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(aggregation_fun = "median")
  app$set_inputs(include_sims_in_output = FALSE)
  app$set_inputs(ci_centering_function = "median")
  app$set_inputs(nav_panel = "Simulation Options")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(squashing = "tanh")
  app$set_inputs(activation = "modified-kosko")
  app$set_inputs(nav_panel = "Runtime Options")
  app$set_inputs(show_progress = "FALSE")
  app$click("get_code")
  app$set_window_size(width = 1201, height = 765)
  app$expect_screenshot()
})








