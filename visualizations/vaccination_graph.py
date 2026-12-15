import pandas as pd
import matplotlib.pyplot as plt

# Load the exported Hive data
file_path = "/home/gunjan/covid_project/visualizations/monthly_vaccination.csv"

df = pd.read_csv(
    file_path,
    header=None,
    names=[
        "month",
        "fully_vaccinated",
        "population",
        "vaccination_coverage",
        "cumulative_deaths"
    ],
    na_values=["\\N"]
)

# Remove rows with missing vaccination coverage
df = df.dropna(subset=["vaccination_coverage"])

# Create the graph
plt.figure(figsize=(12, 6))

plt.plot(
    df["month"],
    df["vaccination_coverage"],
    marker="o",
    linewidth=2
)

plt.title("Monthly COVID-19 Vaccination Coverage in India (2021–2022)")
plt.xlabel("Month")
plt.ylabel("Fully Vaccinated Population (%)")
plt.xticks(rotation=45)
plt.grid(True, linestyle="--", alpha=0.5)

plt.tight_layout()

# Save the graph
plt.savefig(
    "/home/gunjan/covid_project/visualizations/vaccination_coverage.png",
    dpi=300
)

plt.show()
