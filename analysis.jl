using CSV, DataFrames, Dates, CairoMakie

# ── PART 1: Wind Generation ──────────────────────────────────────────────────

wind = CSV.File("wind-gen.csv") |> DataFrame
rename!(wind, strip.(names(wind)))
select!(wind, Not("REGION"))

for col in ["ACTUAL WIND(MW)", "FORECAST WIND(MW)"]
    wind[!, col] = map(wind[!, col]) do d
        if d === missing
            missing
        elseif d == "-"
            missing
        elseif d isa Number
            Float64(d)
        else
            parse(Float64, d)
        end
    end
end

dates_wind = map(wind."DATE & TIME") do d
    s = strip(string(d))
    parts = split(s)
    Date(join(parts[1:3], " "), dateformat"dd U yyyy")
end

unique_days_wind = sort(unique(dates_wind))

Monday_positions = Int[]
Monday_labels = String[]
for (i, d) in pairs(unique_days_wind)
    idx = findfirst(x -> x == d, dates_wind)
    if dayofweek(d) == 1
        push!(Monday_positions, idx)
        push!(Monday_labels, string(d))
    end
end

f1 = Figure(size=(1600, 800), fontsize=30)
ax1 = Axis(f1[1, 1];
    xlabel="Date",
    ylabel="Wind Generation (MW)",
    xticks=(Monday_positions, Monday_labels)
)
lines!(ax1, 1:nrow(wind), wind."ACTUAL WIND(MW)", color=:blue, label="Actual")
lines!(ax1, 1:nrow(wind), wind."FORECAST WIND(MW)", color=:orange, label="Forecast")
axislegend(ax1, position=:lt)
CairoMakie.save("wind-gen.png", f1)

# ── PART 2: System Demand Heatmap ────────────────────────────────────────────

system = CSV.File("system-demand.csv") |> DataFrame
rename!(system, strip.(names(system)))
select!(system, ["DATE & TIME", "ACTUAL DEMAND(MW)"])

system."ACTUAL DEMAND(MW)" = map(system."ACTUAL DEMAND(MW)") do d
    d == "-" ? missing : parse(Int, d)
end
system."ACTUAL DEMAND(MW)" = replace(system."ACTUAL DEMAND(MW)", missing => 0)
system."DATE & TIME" = DateTime.(system."DATE & TIME", dateformat"dd U yyyy HH:MM")

system.hour_index = ceil.(Int, (1:nrow(system)) ./ 4)

systemHourly = combine(groupby(system, :hour_index),
    "DATE & TIME" => first => "DATE & TIME",
    "ACTUAL DEMAND(MW)" => (x -> sum(x) / length(x)) => "ACTUAL DEMAND(MW)"
)
select!(systemHourly, Not(:hour_index))
systemHourly."ACTUAL DEMAND(MW)" = round.(Int, systemHourly."ACTUAL DEMAND(MW)")
systemHourly.date = Date.(systemHourly."DATE & TIME")
systemHourly.hour = hour.(systemHourly."DATE & TIME")

dates = systemHourly.date
hours = systemHourly.hour
values = systemHourly."ACTUAL DEMAND(MW)"
days = sort(unique(dates))
ndays = length(days)

heat = fill(0, ndays, 24)
for (day_idx, d) in pairs(days)
    for i in 1:length(dates)
        if dates[i] == d
            heat[day_idx, hours[i] + 1] = values[i]
        end
    end
end

Monday_positions2 = findall(d -> dayofweek(d) == 1, days)
Monday_labels2 = string.(days[Monday_positions2])

f2 = Figure(size=(1600, 800), fontsize=30)
ax2 = Axis(f2[1, 1];
    xlabel="Day",
    ylabel="Hour",
    xticks=(Monday_positions2, Monday_labels2),
    yticks=(0:23, string.(0:23))
)
hm = heatmap!(ax2, 1:ndays, 0:23, heat)
Colorbar(f2[1, 2], hm)

for day_idx in 1:ndays
    for h in 0:23
        val = heat[day_idx, h + 1]
        text!(
            ax2,
            string(val),
            position=(day_idx, h),
            align=(:center, :center),
            color=val < 1 ? :white : :black,
            fontsize=15
        )
    end
end

CairoMakie.save("system-demand.png", f2)
