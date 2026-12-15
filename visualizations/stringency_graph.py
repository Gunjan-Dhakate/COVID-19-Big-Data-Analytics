import pandas as pd
import matplotlib.pyplot as plt

file_path = "/home/gunjan/covid_project/visualizations/stringency_cases.csv"

df = pd.read_csv(
    file_path,
    header=None,
    names=[
        "stringency_level",
        "days",
        "avg_stringency",
        "avg_daily_cases"
    ],
    na_values=["\\N"]
)

df["avg_daily_cases"] = pd.to_numeric(
    df["avg_daily_cases"], errors="coerce"
)

df = df.dropna(subset=["avg_daily_cases"])

order = ["Low", "Moderate", "High"]

df["stringency_level"] = pd.Categorical(
    df["stringency_level"],
    categories=order,
    ordered=True
)

df = df.sort_values("stringency_level")

plt.figure(figsize=(9, 6))

plt.bar(
    df["stringency_level"].astype(str),
    df["avg_daily_cases"]
)

plt.title("Average Daily COVID-19 Cases by Stringency Level in India")
plt.xlabel("Stringency Level")
plt.ylabel("Average Daily Reported Cases")

plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()

plt.savefig(
    "/home/gunjan/covid_project/visualizations/stringency_cases.png",
    dpi=300
)

plt.show()
