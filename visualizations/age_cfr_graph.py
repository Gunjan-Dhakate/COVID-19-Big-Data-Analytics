import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Load country-level data
file_path = "/home/gunjan/covid_project/visualizations/age_cfr.csv"

df = pd.read_csv(
    file_path,
    header=None,
    names=["country", "median_age", "cfr"],
    na_values=["\\N"]
)

# Convert columns to numeric
df["median_age"] = pd.to_numeric(df["median_age"], errors="coerce")
df["cfr"] = pd.to_numeric(df["cfr"], errors="coerce")

# Remove missing and invalid values
df = df.dropna(subset=["median_age", "cfr"])
df = df[(df["cfr"] >= 0) & (df["cfr"] <= 100)]

# Create scatter plot
plt.figure(figsize=(11, 7))

sns.scatterplot(
    data=df,
    x="median_age",
    y="cfr",
    s=65
)

plt.title("Median Age vs COVID-19 Case Fatality Rate")
plt.xlabel("Median Age of Population (Years)")
plt.ylabel("Case Fatality Rate (%)")
plt.grid(True, linestyle="--", alpha=0.4)

plt.tight_layout()

plt.savefig(
    "/home/gunjan/covid_project/visualizations/age_cfr_scatter.png",
    dpi=300
)

plt.show()
