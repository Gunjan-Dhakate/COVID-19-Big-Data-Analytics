# COVID-19 Data Analysis Using Big Data Technologies

## Project Overview
This project analyses historical COVID-19 data using Hadoop, MapReduce, Apache Pig, Apache Hive and Python.

It analyses cases, deaths, vaccination coverage, government stringency and demographic indicators.

## Technologies Used
- Ubuntu 22.04 (WSL)
- Java 8
- Hadoop 3.3.6
- Apache Pig 0.17.0
- Apache Hive 3.1.3
- Python 3
- Pandas, Matplotlib and Seaborn
- HDFS and Parquet

## Dataset

Source: Our World in Data
https://ourworldindata.org/covid-deaths

The original dataset is not included because of its large file size.

The preprocessing script prepares the cleaned dataset using 15 selected columns and excludes aggregate OWID records from country-level analysis.

## Project Structure

- preprocessing/ : Data preprocessing script
- mapreduce/ : Mapper and reducer Python scripts
- visualizations/ : Visualization scripts, CSV files and graphs
- results/ : Analytical output files
- screenshots/ : Project visualization images
- README.md : Project documentation
- requirements.txt : Python dependencies

## Main Modules

### 1. Data Preprocessing
Python script for selecting relevant columns and preparing the cleaned dataset.

### 2. Hadoop MapReduce
- Country-wise maximum cumulative cases and deaths.
- Highest daily reported cases by country.

### 3. Apache Pig
Filtering, grouping, aggregation and ranking of countries by reported deaths per million.

### 4. Apache Hive
- Yearly COVID-19 summaries.
- Seven-day moving average for India.
- Vaccination coverage analysis.
- Stringency index classification.
- Median age versus case-fatality ratio.
- Parquet conversion and year-based partitioning.

### 5. Python Visualization
Five visualizations:
1. Monthly vaccination coverage in India.
2. Top 15 countries by deaths per million.
3. Daily COVID-19 trends in India.
4. Median age versus case-fatality ratio.
5. Stringency level versus average daily cases.

## Results

- Filtered country-level records: 395,311.
- Parquet partitions: 2020, 2021, 2022, 2023 and 2024.
- Countries in median-age and CFR comparison: 194.
- Five visualizations generated.

## Installation

Install Python dependencies:

pip install -r requirements.txt

Run the scripts in an appropriately configured Hadoop environment.

Pig and Hive query scripts are included in the pig/ and hive/ directories.

## Limitations

- Historical data only; not real-time statistics.
- Reporting practices vary between countries.
- Some daily records contain irregular reported values.
- Correlation does not establish causation.

---

## Project Information

**Institution:** MIT Academy of Engineering, Alandi, Pune  
**Project Guide:** Prof. Suvidha Shaha  
**Team Size:** 4 Students

### Team Members

1. Name: Gunjan Dhakate | Roll Number: 202301070039
2. Name: Abhishek Dani | Roll Number: 202301070029
3. Name: Parshva Dongare | Roll Number: 202301070033
4. Name: Sakshi Bhagat | Roll Number: 202301070049
