# EirGrid Electricity Analysis

Analysis of Irish wind generation and system demand from EirGrid's public data, written in Julia. Two datasets, ~2,880 records each at 15-minute intervals over four weeks.

## Wind: actual vs forecast

![Wind generation](wind-gen.png)

Forecasts were about 23% higher than actual output on average across the period (n = 2,853, excluding rows with missing values). The difference was larger at higher output levels: in the top quartile of actual generation, the mean relative error was 29.5% and the median was 30.2% (n = 713). Because the mean and median are so similar, the result appears to reflect a consistent upward bias rather than a small number of extreme errors.

## Hourly system demand

![System demand](system-demand.png)

Demand shows consistent morning and evening peaks across all 30 days.

## Data

`wind-gen.csv` and `system-demand.csv` from EirGrid's smart grid dashboard. Missing readings appear as `-` and are handled during cleaning.

## Running

    julia analysis.jl

Requires CSV, DataFrames, Dates, CairoMakie.
