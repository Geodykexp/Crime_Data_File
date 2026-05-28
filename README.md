# Crime Data Analysis SQL Project

## Project Overview
This project analyzes United States crime statistics using SQL queries applied on the Uniform Crime Reporting (UCR) csv dataset. The primary goal is to explore violent crime trends over time, identify high-crime cities and years, and investigate whether violent crime decreased after 1995.

## Files
- `Crime_Data_Analsysis.sql` - Main SQL script containing data loading commands and analysis queries.
- `ucr_crime_1975_2015.csv` - Primary dataset covering crime data from 1975 through 2015.
- `ucr_crime_export_1.csv`, `ucr_crime_export_2.csv`, `ucr_crime_export_3.csv`, `ucr_crime_export_4.csv` - Exported UCR csv dataset after the SQL queries have been applied.
- `Crime_report_project.twb` - Tableau workbook file for visual reporting, if available.

## Dataset Description
The dataset includes yearly crime data aggregated by city, including:
- `year`
- `city_name` (formerly `department_name`)
- `total_pop`
- `homs_sum` (homicides)
- `rape_sum`
- `rob_sum` (robberies)
- `agg_ass_sum` (aggravated assaults)
- `violent_crime`
- `months_reported`
- Crime rates per 100k population for violent crime, homicide, rape, robbery and aggravated assault
- `source` and `url`

## Key Analysis Questions
- What are the earliest and latest years in the dataset?
- Which cities and years have the highest violent crime totals?
- What is the year-over-year trend for total violent crime?
- Does violent crime decrease after 1995?
- Which city had the highest violent crime each year?
- What are the totals for homicides, rape, robbery, and aggravated assault across the dataset?

## SQL Queries Included
The `Crime_Data_Analsysis.sql` script includes queries for:
- Loading CSV data into a SQL table
- Inspecting sample rows and row counts
- Aggregating crime totals by city and year
- Ranking cities by annual violent crime totals
- Calculating average rape rate per city and year
- Comparing crime before and after 1995
- Computing year-over-year crime changes

## Usage
1. Open your SQL client or MySQL environment.
2. Create a database for the project (if needed).
3. Load `ucr_crime_1975_2015.csv` into a SQL table such as `ucr_crime_1975_2015`.
4. Run the queries in `Crime_Data_Analsysis.sql` to reproduce the analysis.

## Notes
- The SQL script includes commented-out `CREATE TABLE` and `LOAD DATA` commands in favour of the SQL Table Data Import Wizard to upload the CSV file.
- If using Tableau, open `Crime_report_project.twb` to view visual crime reports and dashboards.
- This repository is basically for SQL practice, exploratory data analysis, and crime trend reporting.
