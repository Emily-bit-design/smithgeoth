
HEADER <- paste(
  "code,building,system,duration,spaces,plans_received,plans_distributed,",
  "enab_start,enab_end,enab_comments,final_start,final_end,final_comments"
)

test_that("clean_data() returns a cleaned tibble", {
  path <- tempfile(fileext = ".csv")
  writeLines(c(HEADER,
               "A1*,Unknown(Building One?),Electical,1,1,1-Jan,1-Feb,1-Mar,1-Apr,,1-May,1-Jun,"
  ), path)
  
  out <- clean_data(path, year = 2026)
  
  expect_s3_class(out, "tbl_df")
  expect_true(all(c("phase", "start", "end", "date_note") %in% names(out)))
  expect_equal(unique(out$building), "Building One")
  expect_equal(unique(out$system), "Electrical")
  expect_equal(unique(out$code), "A1")
  unlink(path)
})

test_that("clean_data() parses dates and keeps unparsed text", {
  path <- tempfile(fileext = ".csv")
  writeLines(c(HEADER,
               "A1,B1,Electrical,1,1,1-Jan,1-Feb,TBD,soon,,1-May,1-Jun,"
  ), path)
  
  out <- clean_data(path, year = 2026)
  
  expect_true(any(!is.na(out$start)))
  expect_true(any(!is.na(out$date_note)))
  unlink(path)
})

test_that("clean_data() removes rows without phase information", {
  path <- tempfile(fileext = ".csv")
  writeLines(c(HEADER,
               "A1,B1,Electrical,1,1,1-Jan,1-Feb,-,-,,-,-,"
  ), path)
  
  expect_equal(nrow(clean_data(path, year = 2026)), 0)
  unlink(path)
})


test_that("bar() keeps its structural contract and forwards ... to geom_bar()", {
  p <- bar(data.frame(system = c("A", "A", "B")), "system", fill = "steelblue")
  expect_s3_class(p, "ggplot")
  expect_equal(rlang::as_label(p$mapping$x), "system")
  expect_s3_class(p$coordinates, "CoordFlip")
  expect_s3_class(p$layers[[1]]$geom, "GeomBar")
  expect_equal(p$layers[[1]]$aes_params$fill, "steelblue")
  expect_silent(ggplot2::ggplot_build(p))
})


test_that("bar() sets title/xlab/ylab; NULL leaves them unset", {
  df  <- data.frame(system = c("A", "B"))
  p0  <- bar(df, "system")
  p   <- bar(df, "system", title = "T", xlab = "Count", ylab = "")
  expect_null(p0$labels$title); expect_null(p0$labels$x); expect_null(p0$labels$y)
  expect_equal(p$labels$title, "T")
  expect_equal(p$labels$x, "Count")
  expect_equal(p$labels$y, "")
})


test_that("pie_chart() returns a ggplot with correct mapping and polar coordinates", {
  p <- pie_chart(
    data.frame(building = c("A", "A", "B", "C")),
    "building",
    colour = "black"
  )
  
  expect_s3_class(p, "ggplot")
  expect_equal(p$mapping$x, "")
  expect_equal(rlang::as_label(p$mapping$y), "NULL")
  expect_equal(rlang::as_label(p$mapping$fill), "building")
  expect_s3_class(p$coordinates, "CoordPolar")
  expect_equal(p$coordinates$theta, "y")
})


test_that("pie_chart() applies the specified border colour and builds successfully", {
  p <- pie_chart(
    data.frame(building = c("A", "A", "B", "C")),
    "building",
    colour = "black"
  )
  
  expect_equal(p$layers[[1]]$aes_params$colour, "black")
  expect_silent(ggplot2::ggplot_build(p))
})



