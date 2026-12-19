test_that("schedule_clean has the expected structure", {
  
  data <- smithgeoth::schedule_clean
  
  expect_s3_class(data, "data.frame")
  expect_true(nrow(data) > 0)
  expect_equal(ncol(data), 12)
  
  expect_s3_class(data$start, "Date")
  expect_s3_class(data$end, "Date")
})

test_that("smith_college_sf contains building data", {
  
  data <- smithgeoth::smith_college_sf
  
  expect_s3_class(data, "sf")
  expect_true(nrow(data) > 0)
  expect_true("RefName" %in% names(data))
})
