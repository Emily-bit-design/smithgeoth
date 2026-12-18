test_that("box plot calculates durations and omits missing dates", {
  
  test_data <- data.frame(
    start = c("2026-05-01", "2026-06-01", NA),
    end = c("2026-05-05", "2026-06-11", "2026-06-15"),
    phase = c("Enabling", "Final Connection", "Enabling")
  )
  
  box <- plot_schedule_box(test_data)
  
  expect_s3_class(box, "ggplot")
  expect_equal(box$data$scheduled_days, c(4, 10))
  
  expect_snapshot({
    print(box$data[, c("phase", "scheduled_days")])
  })
})

test_that("box plot filters by building", {
  
  test_data <- data.frame(
    building = c("Ford", "Haven", "Ford"),
    start = c("2026-05-01", "2026-06-01", "2026-05-10"),
    end = c("2026-05-05", "2026-06-11", "2026-05-16"),
    phase = c("Enabling", "Final Connection", "Final Connection")
  )
  
  box <- plot_schedule_box(test_data, building = "Ford")
  
  expect_equal(box$data$building, c("Ford", "Ford"))
  expect_equal(box$data$scheduled_days, c(4, 6))
})