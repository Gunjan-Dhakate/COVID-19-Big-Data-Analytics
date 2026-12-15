import pandas as pd
import matplotlib.pyplot as plt

# Load India's daily COVID data
file_path = "/home/gunjan/covid_project/visualizations/india_daily_trends.csv"

df = pd.read_csv(
    file_path,
    header=None,
    names=[
        "date",
        "new_cases",
        "new_deaths",
        "total_cases",
        "total_deaths"
    ],
    na_values=["\\N"]
)

# Convert columns into numeric values
df["date"] = pd.to_datetime(df["date"])
df["new_cases"] = pd.to_numeric(df["new_cases"], errors="coerce")
df["new_deaths"] = pd.to_numeric(df["new_deaths"], errors="coerce")

# Replace missing values with zero for plotting
df["new_cases"] = df["new_cases"].fillna(0)
df["new_deaths"] = df["new_deaths"].fillna(0)

# Create two graphs
fig, axes = plt.subplots(2, 1, figsize=(14, 10))

# Daily cases
axes[0].plot(df["date"], df["new_cases"])
axes[0].set_title("Daily New COVID-19 Cases in India")
axes[0].set_ylabel("New Cases")
axes[0].grid(True, linestyle="--", alpha=0.5)

# Daily deaths
axes[1].plot(df["date"], df["new_deaths"])
axes[1].set_title("Daily New COVID-19 Deaths in India")
axes[1].set_xlabel("Date")
axes[1].set_ylabel("New Deaths")
axes[1].grid(True, linestyle="--", alpha=0.5)

plt.tight_layout()

plt.savefig(
    "/home/gunjan/covid_project/visualizations/india_daily_trends.png",
    dpi=300
)

plt.show()
