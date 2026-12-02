
pkgload::load_all()

test_sample_fcm_app <- function() {
  test_env_store <- new.env(parent=.GlobalEnv)
  x <- fcmconfr::sample_fcms$simple_fcms$conventional_fcms
  test_env_store$x <- x
  fcmconfr::fcmconfr_gui(test_env_store)
}

test_sample_fcm_app()
