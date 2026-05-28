-- CREATE DATABASE IF NOT EXISTS Projects;

-- USE Projects;

-- CREATE TABLE crime_rate_dataset(
-- ORI INT PRIMARY KEY,
-- year INT,
-- department_name VARCHAR(255),
-- total_pop INT,
-- homs_sum INT,
-- rape_sum INT,
-- rob_sum INT,
-- agg_ass_sum INT,
-- violent_crime INT,
-- months_reported INT,
-- violent_per_100k DECIMAL(10, 9),
-- homs_per_100k DECIMAL(10, 9),
-- rape_per_100k DECIMAL(10, 9),
-- rob_per_100k DECIMAL(10, 9),
-- agg_ass_per_100k DECIMAL(10, 9),
-- source	VARCHAR(100),
-- url VARCHAR(100)

-- );

-- SET GLOBAL local_infile = 1;
-- LOAD DATA LOCAL INFILE 'C://Users//Ikenna George//Backup//Documents//DATA SCIENCE & PROGRAMMING//IBM SKILLBUILD//SQL//PROJECTS//ucr_crime_1975_2015.csv'
-- INTO TABLE crime_rate_dataset
-- FIELDS TERMINATED BY ',' 
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n'
-- IGNORE 1 ROWS;

-- SHOW VARIABLES LIKE "secure_file_priv";

-- Select all data

# This project analyzes UCR crime data from 1975 to 2015 to determine whether violent crime decreased after 1995. 
# The analysis uses SQL for data aggregation and Python for visualization.


-- Select all data from the data
SELECT
*
FROM 
ucr_crime_1975_2015
LIMIT 100;


-- Select the the oldest and nearest year
SELECT
MIN(year), MAX(year)
FROM 
ucr_crime_1975_2015;


-- Change the name of a column (Already changed)
-- ALTER TABLE ucr_crime_1975_2015
-- RENAME COLUMN department_name TO city_name;


-- Selecting the total rape for different years
SELECT
city_name, SUM(rape_sum) AS total_rape, year
FROM
ucr_crime_1975_2015
GROUP BY city_name, year
ORDER BY 
total_rape DESC
LIMIT 10;


SELECT COUNT(*)
FROM 
ucr_crime_1975_2015;


SELECT year, city_name, SUM(violent_crime) AS Total_crime
FROM ucr_crime_1975_2015
GROUP BY year, city_name
ORDER BY Total_crime ASC
limit 20;

-- Crimes in cities per annum
SELECT year, city_name, SUM(violent_crime) AS Total_crime
FROM ucr_crime_1975_2015
GROUP BY year, city_name 
ORDER BY Total_crime DESC
LIMIT 30;


SELECT COUNT(*)
FROM (
SELECT year, city_name, SUM(violent_crime) AS Total_crime
FROM ucr_crime_1975_2015
GROUP BY year, city_name 
ORDER BY Total_crime DESC
LIMIT 30
) AS Top_Crimes;


SELECT year, city_name, Total_crime
FROM (
SELECT year, city_name, 
MAX(violent_crime) AS Total_crime,
RANK() OVER(PARTITION BY year ORDER BY SUM(violent_crime) DESC) as crime_rank
FROM ucr_crime_1975_2015
GROUP BY year, city_name
) AS ranked_crime
WHERE crime_rank = 1
ORDER BY year ASC;


SELECT
*
FROM
uCR_crime_1975_2015
LIMIT 10;


SELECT year, city_name, AVG(rape_per_100k) AS avg_rape_case
FROM
ucr_crime_1975_2015
GROUP BY year, city_name
ORDER BY avg_rape_case desc
LIMIT 100;


SELECT
SUM(homs_sum) AS total_homicide,
SUM(rape_sum) AS total_rape,
SUM(rob_sum) AS total_robbery,
SUM(agg_ass_sum) AS total_agressive_assault
FROM
ucr_crime_1975_2015;


-- Trend of a city's crime
SELECT year, city_name, violent_crime
FROM
ucr_crime_1975_2015
WHERE city_name = 'Los Angeles'
ORDER BY year ASC;


-- year over year change
SELECT
year,
SUM(violent_crime) AS total_crime,
LAG(SUM(violent_crime)) OVER (ORDER BY year) AS prev_year,
SUM(violent_crime) - LAG(SUM(violent_crime)) OVER (ORDER BY year) AS 'CHANGE'
FROM ucr_crime_1975_2015
GROUP BY year;


SELECT
*
FROM
ucr_crime_1975_2015
LIMIT 20;


-- Did crime decrease after 1995?
SELECT
CASE
WHEN year < 1995 THEN 'Before 1995'
ELSE 'After 1995'
END AS Period,
SUM(violent_crime) AS total_crime
FROM ucr_crime_1975_2015
GROUP BY Period;


SELECT
CASE
WHEN year > 1995 THEN 'Before 1995'
ELSE 'After 1995'
END AS Period,
AVG(violent_crime) AS avg_crimes
FROM ucr_crime_1975_2015
GROUP BY Period;


SELECT
year, 
SUM(violent_crime) AS total_crimes
FROM
ucr_crime_1975_2015
GROUP BY year
ORDER BY year;


-- Comparison between Average crime before and afetr 1995
SELECT
CASE 
WHEN year < 1995 THEN 'Before 1995'
ELSE 'After 1995'
END AS period,
AVG(violent_crime) AS avg_crime
FROM ucr_crime_1975_2015
GROUP BY period;


SELECT year,
SUM(violent_crime) AS crime_rate
FROM
ucr_crime_1975_2015
GROUP BY year
ORDER BY year;




-- Year-over-Year Crime change
SELECT
year,
SUM(violent_crime) AS total_crime,
SUM(violent_crime) - LAG(SUM(violent_crime)) OVER (ORDER BY year) AS yearly_change
FROM
ucr_crime_1975_2015
GROUP BY year
ORDER BY year;


-- Rolling Average
SELECT 
    year, 
    SUM(violent_crime) AS total_crime,
    AVG(SUM(violent_crime)) OVER (
        ORDER BY year 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS rolling_avg_3yr
FROM ucr_crime_1975_2015
GROUP BY year
ORDER BY year;


-- Peak Crime Rate (Critical Insight)
SELECT *
FROM (
	SELECT
    year,
    SUM(violent_crime) AS total_crime,
    RANK() OVER (ORDER BY SUM(violent_crime) DESC) AS rnk
FROM ucr_crime_1975_2015
GROUP BY year
)t
WHERE rnk = 1;	


-- Top 5 Most Dangerous Cities
SELECT 
*
FROM (
	SELECT 
		city_name,
        SUM(violent_crime) AS total_crime,
        RANK() OVER (ORDER BY SUM(violent_crime) DESC) as rnk
	FROM ucr_crime_1975_2015
    GROUP BY city_name
)t
WHERE rnk <= 5;


-- Crime trend by city
SELECT
	city_name,
    year,
    violent_crime,
    violent_crime - LAG(violent_crime) OVER (
    PARTITION BY city_name
    ORDER BY year
    ) AS yearly_change
FROM ucr_crime_1975_2015;
        
        
-- Before vs After 1995 (Statistically Stronger)
SELECT	
	period,
    AVG(total_crime) AS avg_crime,
    MIN(total_crime) AS min_crime,
    MAX(total_crime) AS max_crime
FROM (
	SELECT
		year,
		SUM(violent_crime) AS total_crime,
            CASE
            WHEN year < 1995 THEN 'Before 1995'
            ELSE 'After 1995'
		END AS period
	FROM ucr_crime_1975_2015
    GROUP BY year
) t
GROUP BY period;


-- Percentage Change After 1995
WITH yearly AS(
	SELECT
		year,
        SUM(violent_crime) AS total_crime
	FROM ucr_crime_1975_2015
    GROUP BY year
),
baseline AS (
	SELECT total_crime AS crime_1995
    FROM yearly
    WHERE year = 1995
)
SELECT
y.year,
y.total_crime,
ROUND (
	(y.total_crime - b.crime_1995) * 100.0/ b.crime_1995,
    2
) AS pct_change_from_1995
FROM yearly y
CROSS JOIN baseline b
ORDER BY y.year;












