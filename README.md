
<!-- README.md is generated from README.Rmd. Please edit that file -->

# smithgeoth

<!-- badges: start -->

[![R-CMD-check](https://github.com/Emily-bit-design/sds270groupproject/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Emily-bit-design/sds270groupproject/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

## Summary

`smithgeoth` provides visualization tools for exploring Smith College’s
geothermal construction schedule. The package includes functions for
cleaning and reshaping the dataset, standardizing date formats, and
filling in information omitted because of merged cells in the original
spreadsheet.

The package also includes graphing and mapping functions. The graphing
functions visualize the relationship between scheduled start dates and
durations, compare durations across construction phases, and show the
distribution of construction types through pie charts and bar graphs.
The mapping function creates an interactive map of campus buildings and
geothermal construction information.

## Installation

You can install the development version of `smithgeoth` from GitHub:

``` r
# If you have not installed remotes:
# install.packages("remotes")

remotes::install_github("Emily-bit-design/smithgeoth")
```

## Data Sets Included

- `schedule_clean`: cleaned construction schedule data for the Smith
  College Geothermal Project.
- `smith_college_sf`: an sf spatial data object containing campus
  building geometries.

## Functions Included

- `clean_data()`: imports, cleans, and reshapes the original
  construction schedule.
- `geothermal_map()`: creates an interactive map of construction
  locations, with options to filter by end date.
- `bar()`: creates a bar chart of counts for a selected categorical
  column.
- `pie_chart()`: creates a polar-coordinate chart for a selected column.
- `plot_schedule_scatter()`: plots scheduled duration against start
  date, with separate linear trend lines by construction phase and an
  optional building filter.
- `plot_schedule_box()`: compares scheduled durations across
  construction phases using box plots and jittered points, with an
  optional building filter.

## Basic Usage

### Data Cleaning

`clean_data()` creates the cleaned construction schedule.

A preview of the cleaned construction schedule is shown below.

<figure>
<img src="inst/figures/schedule-clean-preview.png"
alt="Preview of the cleaned construction schedule" />
<figcaption aria-hidden="true">Preview of the cleaned construction
schedule</figcaption>
</figure>

### Mapping the Geothermal Project

`geothermal_map()` creates an interactive map of the geothermal project.
By default, it includes all buildings. The README displays static
previews; run the code in R to use the interactive maps.

``` r
smithgeoth::geothermal_map()
```

<img src="inst/figures/README-campus-map-1.png" alt="" width="100%" />

Use `end_date` to filter buildings by their geothermal work end dates.

``` r
smithgeoth::geothermal_map(end_date = "2026-02-27")
```

<img src="inst/figures/README-filtered-map-1.png" alt="" width="100%" />

Use `buildings` to choose specific buildings, and `color_by` to color
code by a variable from schedule_clean.

``` r
smithgeoth::geothermal_map(buildings = c("Campus Center", "Lyman Plant House", "Dewey", "Tyler", "Fine Arts Center", "Ford"),
                           color_by = "code")
```

<img src="inst/figures/README-buildings-code-map-1.png" alt="" width="100%" />

### Graphing the Geothermal Project

`plot_schedule_scatter()` plots scheduled duration against start date,
with a separate linear trend line for each construction phase.

``` r
smithgeoth::plot_schedule_scatter(smithgeoth::schedule_clean)
```

<img src="inst/figures/README-scatter-plot-1.png" alt="" width="100%" />

To show records for one building, use the `building` argument:

``` r
smithgeoth::plot_schedule_scatter(
  smithgeoth::schedule_clean,
  building = "Ford"
)
```

<img src="inst/figures/README-scatter-ford-1.png" alt="" width="100%" />

`plot_schedule_box()` compares scheduled durations across construction
phases using box plots and jittered points.

``` r
smithgeoth::plot_schedule_box(smithgeoth::schedule_clean)
```

<img src="inst/figures/README-box-plot-1.png" alt="" width="100%" />

To show the box plot for one building:

``` r
smithgeoth::plot_schedule_box(
  smithgeoth::schedule_clean,
  building = "Ford"
)
```

<img src="inst/figures/README-box-ford-1.png" alt="" width="100%" />

Building names must match the data exactly. Omit `building` to include
all buildings, or use `building = c("Ford", "Haven")` to include both.

## Contributors

- [Sally Geoghegan](https://github.com/geoghegansally)
- [Emily Xu](https://github.com/Emily-bit-design)
- [Wenxuan Qu](https://github.com/wqu07)
