
# File: tests/testthat/test-fcmconfr_gui.R

# Script will fail if missing "shinytest2"
# Note: If false, will skip if session is non interactive.
rlang::check_installed("shinytest2")

library(shinytest2)
pkgload::load_all()

test_sample_fcm_app <- function() {
  test_env_store <- new.env(parent=.GlobalEnv)
  x <- fcmconfr::sample_fcms$simple_fcms$conventional_fcms
  test_env_store$x <- x
  fcmconfr_gui(search_env = test_env_store)
}

# shinytest2::record_test(test_sample_fcm_app())

test_that("{shinytest2} recording: st2-1692237266368", {
  # Don't run these tests on the CRAN build servers
  #   skip_on_cran()

  app <- shinytest2::AppDriver$new(
    test_sample_fcm_app(),
    variant = platform_variant(),
    height = 765, width = 1201,
  )
  chromote_session <- app$get_chromote_session()

  app$set_inputs(adj_matrices = "x")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(initial_state_Public.Education.Programs = character(0))
  app$set_inputs(initial_state_Public.Education.Programs = 0)
  app$set_inputs(state_vector_tabs = "Clamping Vector")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(clamping_Salts.Added.during.Water.Treatment = 1)
  app$set_inputs(nav_panel = "Agg. and Monte Carlo Options")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(aggregation_fun = "median")
  app$set_inputs(perform_monte_carlo = FALSE)
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(perform_monte_carlo = TRUE)
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(ci_centering_function = "median")
  app$set_inputs(num_ci_bootstraps = 10000)
  app$set_inputs(nav_panel = "Simulation Options")
  app$set_window_size(width = 1201, height = 765)
  app$set_inputs(activation = "kosko")
  app$set_inputs(activation = "modified-kosko")
  app$set_inputs(activation = "rescale")
  app$set_inputs(squashing = "tanh")
  app$click("estimate_lambda_button")

  # Have to click outside the pop-up to continue interacting with
  # app after selecting estimate lambda
  Sys.sleep(1)
  chromote_session$Input$dispatchMouseEvent(
    type = "mousePressed", x = 100, y = 100, button = "left", clickCount = 1
  )
  chromote_session$Input$dispatchMouseEvent(
    type = "mouseReleased", x = 100, y = 100, button = "left", clickCount = 1
  )

  app$set_inputs(point_of_inference = "peak")
  app$set_inputs(point_of_inference = "final")
  app$set_inputs(nav_panel = "Runtime Options")
  app$set_inputs(parallel = "TRUE")
  app$set_inputs(n_cores = character(0))
  app$set_inputs(n_cores = 6)
  app$set_inputs(show_progress = "FALSE")
  app$set_inputs(show_progress = "TRUE")
  app$click("get_code")
  app$set_window_size(width = 1201, height = 765)

  chromote_session$Input$dispatchMouseEvent(
    type = "mouseWheel", x = 100, y = 100, deltaX = 0, deltaY = 500
  )

  app$expect_screenshot()
})


# test_that("fcmconfr_gui works", {
#   # Don't run these tests on the CRAN build servers
#   skip_on_cran()
#
#   app <- AppDriver$new(test_sample_fcm_app(), variant = platform_variant(), height = 765, width = 1201)
#
#   app$set_inputs(adj_matrices = "x")
#   app$set_window_size(width = 1201, height = 765)
#   app$set_inputs(state_vector_tabs = "Clamping Vector")
#   app$set_window_size(width = 1201, height = 765)
#   app$set_inputs(clamping_Public.Education.Programs = 1)
#   app$set_inputs(nav_panel = "Agg. and Monte Carlo Options")
#   app$set_window_size(width = 1201, height = 765)
#   app$set_inputs(aggregation_fun = "median")
#   app$set_inputs(include_sims_in_output = FALSE)
#   app$set_inputs(ci_centering_function = "median")
#   app$set_inputs(nav_panel = "Simulation Options")
#   app$set_window_size(width = 1201, height = 765)
#   app$set_inputs(squashing = "tanh")
#   app$set_inputs(activation = "modified-kosko")
#   app$set_inputs(nav_panel = "Runtime Options")
#   app$set_inputs(show_progress = "FALSE")
#   app$click("get_code")
#   app$set_window_size(width = 1201, height = 765)
#   app$expect_screenshot()
# })
#
#
#
#
#
#
#
#
