#' @title Clean and import the original geothermal dataset
#'
#' @description
#' Imports the original geothermal construction schedule, cleans and
#' reshapes the data, and returns a cleaned tibble.
#'
#' @param in_file Path to the original geothermal schedule CSV file.
#' @param year Year used to interpret the construction schedule.
#'
#' @return A cleaned tibble containing the geothermal construction schedule.
#'
#' @importFrom dplyr
#'   across bind_rows case_when coalesce everything
#'   filter group_by if_all if_else matches mutate
#'   select ungroup
#' @importFrom readr read_csv write_csv
#' @importFrom lubridate dmy
#' @importFrom stringr str_detect str_remove str_replace str_replace_all str_squish str_to_lower
#' @importFrom tidyr fill
#' @importFrom rlang .data
#' @examples
#' \dontrun{
#' # Import and clean the original geothermal construction schedule
#' schedule <- clean_data(year = 2026)
#' # Preview the cleaned dataset
#' head(schedule)
#' 
#' @export
clean_data <- function(
    in_file = system.file(
      "extdata", "data_raw",
      "central_building_conversion_sequence_fall26.csv",
      package = "smithgeoth"
    ),
                       year = 2026) {
  raw <- read_csv(in_file, col_types = "c", show_col_types = FALSE)
  names(raw) <- c("code", "building", "system", "duration", "spaces",
                  "plans_received", "plans_distributed",
                  "enab_start", "enab_end", "enab_comments",
                  "final_start", "final_end", "final_comments")

  df <- raw |>
    mutate(across(everything(), str_squish),
           across(!matches("start|end"),
                  ~ replace(.x, str_to_lower(.x) %in% c("", "-", "n/a", "unknown"), NA))) |>
    mutate(
      building = building |>
        str_replace("^Unknown\\((.+?)\\??\\)$", "\\1") |>
        str_replace_all("\\\\", "/") |>
        str_remove("\\s*\\(.+\\)") |>
        str_remove("\\s-\\s.+$") |>
        str_remove("\\s+Enabling Work$"),
      code   = str_remove(code, "\\*"),
      system = str_replace(system, "Electical", "Electrical")
    ) |>
    fill(building, .direction = "down") |>
    group_by(building) |>
    fill(code:plans_distributed, .direction = "downup") |>
    ungroup()

  to_date <- function(x) {
    d <- suppressWarnings(case_when(
      str_detect(x, "^\\d{1,2}-[A-Za-z]+$|^[A-Za-z]+-\\d{2}$") ~ dmy(paste0(x, "-", year)),
      TRUE ~ as.Date(NA)))
    list(date = d, text = if_else(is.na(d) & !is.na(x) & x != "-", x, NA))
  }

  phase <- function(p, s, e, cmt) {
    st <- to_date(df[[s]]); en <- to_date(df[[e]])
    df |>
      select(code:plans_distributed) |>
      mutate(phase = p, start = st$date, end = en$date,
             date_note = coalesce(st$text, en$text), comment = df[[cmt]])
  }

  clean <- bind_rows(
    phase("Enabling","enab_start",  "enab_end",  "enab_comments"),
    phase("Final Connection", "final_start", "final_end", "final_comments")
  ) |>
    filter(!if_all(c(start, end, date_note, comment), is.na))

  write_csv(clean, "schedule_clean.csv", na = "")
  print(clean, n = Inf)
  invisible(clean)
}


