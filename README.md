# EirGrid Electricity Analysis

Analysis of Irish wind generation and system demand from EirGrid's public data, written in Julia. Two datasets, ~2,880 records each at 15-minute intervals over four weeks.

## Wind: actual vs forecast

![Wind generation](wind-gen.png)

Forecasts overshoot actual output by ~23% on average across the period (n = 2,853; rows with missing values excluded). The gap widens at high output: in the top quartile of actual generation the mean relative error is 29.5% and the median 30.2% (n = 713), indicating a consistent bias rather than a few outliers.

## Hourly system demand

![System demand](system-demand.png)

Demand shows consistent morning and evening peaks across all 30 days.

## Data

`wind-gen.csv` and `system-demand.csv` from EirGrid's smart grid dashboard. Missing readings appear as `-` and are handled during cleaning.

## Running

    julia analysis.jl

Requires CSV, DataFrames, Dates, CairoMakie.
