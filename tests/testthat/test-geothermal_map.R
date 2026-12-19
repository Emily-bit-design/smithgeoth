test_that("non-date becomes date", {
  expect_identical(geothermal_map(), geothermal_map(end_date = "2026-09-03"))
})

test_that("long color_by vector works", {
  expect_no_condition(geothermal_map(color_by = "comment"))
})