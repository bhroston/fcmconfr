

test_that("{shinytest2} recording: st2-2a42361d51d6", {
  local_app_support(test_path())
  # app <- AppDriver$new(test_path("../../../../../../var/folders/0m/xvsmz04d3_96670lf4cz9jh80000gn/T/RtmpCm7x74/st2-2a42361d51d6"),
     # variant = platform_variant(), name = "st2-2a42361d51d6", height = 765, width = 1201)
  app <- AppDriver$new(fcmconfr_gui())
  app$set_inputs(adj_matrices = "x")
  app$set_window_size(width = 1201, height = 765)
  app$expect_screenshot()
})
