
<!-- README.md is generated from README.Rmd. Please edit that file -->

# smithgeoth

<!-- badges: start -->

[![R-CMD-check](https://github.com/Emily-bit-design/sds270groupproject/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Emily-bit-design/sds270groupproject/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

## Summary

`smithgeoth` provides visualization tools for exploring Smith College’s
geothermal construction schedule. The package includes functions for
cleaning the dataset by removing rows with missing values, standardizing
date formats, and filling in information omitted because of merged cells
in the original spreadsheet.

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

Then load the package:

``` r
library(smithgeoth)
```

## Data Sets Included

- `schedule_clean`: cleaned construction schedule data for the Smith
  College Geothermal Project.
- `smith_college_sf`: an sf spatial data object containing campus
  building geometries.

## Basic Usage

``` r
library(smithgeoth)
```

### Data Cleaning

`clean_data()` creates the cleaned construction schedule.

### Mapping the Geothermal Project

`geothermal_map()` creates an interactive map of the geothermal project.
By default, it includes all buildings. The README displays static
previews; run the code in R to use the interactive maps.

``` r
smithgeoth::geothermal_map()
```

<img src="man/figures/README-campus-map-1.png" alt="" width="100%" />

Use `end_date` to filter buildings by their geothermal work end dates.

``` r
smithgeoth::geothermal_map(end_date = "2026-02-27")
```

<img src="man/figures/README-filtered-map-1.png" alt="" width="100%" />

### Graphing the Geothermal Project

`plot_schedule_scatter()` plots scheduled duration against start date,
with a separate linear trend line for each construction phase.

``` r
smithgeoth::plot_schedule_scatter(smithgeoth::schedule_clean)
```

<img src="man/figures/README-scatter-plot-1.png" alt="" width="100%" />

`plot_schedule_box()` compares scheduled durations across construction
phases using box plots and jittered points.

``` r
smithgeoth::plot_schedule_box(smithgeoth::schedule_clean)
```

<img src="man/figures/README-box-plot-1.png" alt="" width="100%" />

## Contributors

- [Sally Geoghegan](https://github.com/geoghegansally)
- [Emily Xu](https://github.com/Emily-bit-design)
- [Wenxuan Qu](https://github.com/wqu07)
