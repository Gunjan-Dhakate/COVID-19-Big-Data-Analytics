import pandas as pd
import matplotlib.pyplot as plt

# Read Pig output
file_path = "/home/gunjan/covid_project/visualizations/top15_deaths.tsv"

df = pd.read_csv(
    file_path,
    sep="\t",
    header=None,
    names=[
        "country",
        "total_cases",
        "total_deaths",
        "deaths_per_million"
    ]
)

# Sort countries for horizontal bar chart
df = df.sort_values("deaths_per_million", ascending=True)

# Create graph
plt.figure(figsize=(12, 8))

plt.barh(
    df["country"],
    df["deaths_per_million"]
)

plt.title("Top 15 Countries by COVID-19 Deaths per Million")
plt.xlabel("Deaths per Million Population")
plt.ylabel("Country")

plt.grid(axis="x", linestyle="--", alpha=0.5)
plt.tight_layout()

# Save graph
plt.savefig(
    "/home/gunjan/covid_project/visualizations/top15_deaths.png",
    dpi=300
)

plt.show()
