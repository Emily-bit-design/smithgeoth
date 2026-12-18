#' Smith College Geothermal Project Schedule
#'
#' A cleaned version of data about the schedule of renovations for the Smith College Geothermal Project. The data include names of buildings, systems to be installed, dates of installation, duration, and more construction details. Incomplete, mainly includes central campus. 
#'
#' @format ## `schedule_clean`
#' A data frame with 144 rows and 12 columns:
#' \describe{
#'   \item{code}{Abbreviation indicating the type of building. A is Academic/Admin, R is Residential, C is Community, and F is ?}
#'   \item{building}{Building name}
#'   \item{system}{What is worked on}
#'   \item{duration}{Duration}
#'   \item{spaces}{The types of spaces where work is done}
#'   \item{plans_received}{If and when plans were received}
#'   \item{plans_distributed}{If and when plans were distributed}
#'   \item{phase}{Enabling or final conversion}
#'   \item{start, end}{Start and end dates (planned or actual?)}
#'   \item{date_note}{Any notes about the dates}
#'   \item{comment}{Miscellaneous information}
#'   ...
#' }
#' @source <https://img1.wsimg.com/blobby/go/215d2dcf-1e9c-4199-bb30-bc36c1035d53/Central%20Building%20Conversion%20Sequence%20Fall%2026'.pdf>
"schedule_clean"