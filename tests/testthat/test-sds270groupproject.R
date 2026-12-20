HEADER <- paste(
  "code,building,system,duration,spaces,plans_received,plans_distributed,",
  "enab_start,enab_end,enab_comments,final_start,final_end,final_comments"
)

write_csv_fixture <- function(...) {
  path <- tempfile(fileext = ".csv")
  writeLines(c(HEADER, ...), path)
  path
}

with_fixture <- function(..., year = 2026, code = {
  p <- write_csv_fixture(...)
  on.exit(unlink(p), add = TRUE)
  old <- setwd(tempdir()); on.exit(setwd(old), add = TRUE)
  suppressMessages(clean_data(p, year = year))
}) code

one_good_row <- "A1,B1,Electrical,1,1,1-Jan,1-Feb,1-Mar,1-Apr,,1-May,1-Jun,"


test_that("clean_data() returns a tibble invisibly", {
  v <- withVisible(with_fixture(one_good_row))
  expect_false(v$visible)
  expect_s3_class(v$value, c("tbl_df", "data.frame"))
})

test_that("clean_data() writes schedule_clean.csv to the temp wd", {
  with_fixture(one_good_row)
  expect_true(file.exists(file.path(tempdir(), "schedule_clean.csv")))
})

test_that("clean_data() returns expected columns and both phases", {
  out <- with_fixture(one_good_row)
  expect_setequal(names(out), c(
    "code", "building", "system", "duration", "spaces",
    "plans_received", "plans_distributed",
    "phase", "start", "end", "date_note", "comment"))
  expect_setequal(unique(out$phase), c("Enabling", "Final Connection"))
})

test_that("clean_data() normalizes building/system/code text", {
  out <- with_fixture(
    "A1*,Unknown(Building One?),Electical,1,1,1-Jan,1-Feb,1-Mar,1-Apr,,1-May,1-Jun,",
    "A2,,Electrical,1,1,1-Jan,1-Feb,1-Mar,1-Apr,,1-May,1-Jun,",
    "A3,Building Four - Phase 2,Electrical,1,1,1-Jan,1-Feb,1-Mar,1-Apr,,1-May,1-Jun,"
  )
  expect_false(any(grepl("\\*", out$code)))
  expect_false(any(out$system == "Electical", na.rm = TRUE))
  expect_false(any(grepl("\\(.+\\)| - ", out$building)))
  expect_true(all(out$building[out$code == "A2"] == "Building One"))
})

test_that("clean_data() parses dates and keeps unparsed text", {
  out <- with_fixture(
    "A1,B1,Electrical,1,1,1-Jan,1-Feb,Jan-26,Feb-26,,1-May,1-Jun,",
    "A2,B2,Electrical,1,1,1-Jan,1-Feb,TBD,soon,,1-May,1-Jun,"
  )
  parsed <- out$start[!is.na(out$start)]
  expect_true(length(parsed) > 0)
  expect_true(all(format(parsed, "%Y") == "2026"))
  expect_true(any(!is.na(out$date_note)))
})

test_that("clean_data() drops rows with no phase information", {
  expect_equal(nrow(with_fixture("A1,B1,Electrical,1,1,1-Jan,1-Feb,-,-,,-,-,")), 0)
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



