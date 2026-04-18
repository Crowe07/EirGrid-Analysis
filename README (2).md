# EirGrid Electricity Analysis

Analysis of real Irish electricity generation and demand data from [EirGrid](https://www.eirgridgroup.com/), Ireland's electricity transmission system operator.

## What This Project Does

This project processes and visualises two datasets from EirGrid:

1. **Wind Generation** — compares actual vs. forecast wind generation (MW) over time
2. **System Demand** — visualises hourly electricity demand as a heatmap across days

## Tools Used

- **Julia**
- Julia packages: CSV, DataFrames, Dates, CairoMakie

## What I Did

### Wind Generation (wind-gen.csv)
- Loaded and cleaned raw CSV data, handling missing values and non-numeric entries (`"-"`)
- Parsed date strings into Julia `Date` objects
- Plotted actual vs. forecast wind generation as a line graph, with Monday dates on the x-axis for readability

### System Demand (system-demand.csv)
- Cleaned demand data and parsed full datetime strings
- Aggregated 15-minute interval readings into hourly averages
- Built a 2D heatmap (days × hours) showing demand patterns across the dataset
- Annotated each cell with its MW value

## Output

| Chart | Description |
|-------|-------------|
| `wind-gen.png` | Line graph — actual vs. forecast wind generation |
| `system-demand.png` | Heatmap — hourly electricity demand by day |

## Key Insight

Wind generation forecast accuracy varies considerably across the period, with the largest gaps between actual and forecast output visible during high-generation periods. The demand heatmap shows a clear daily pattern — lower overnight demand and peaks in the morning and evening — consistent across the weeks in the dataset.

## How to Run

1. Clone the repo
2. Add your own `wind-gen.csv` and `system-demand.csv` files from [EirGrid's data portal](https://www.eirgridgroup.com/customer-and-industry/general-customer-information/system-information/)
3. Install dependencies:
```julia
using Pkg
Pkg.add(["CSV", "DataFrames", "CairoMakie"])
```
4. Run the script:
```julia
include("analysis.jl")
```

---

*Built as part of a first-year programming assignment at the University of Limerick.*
