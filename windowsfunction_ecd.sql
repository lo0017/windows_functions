----Use a window function to add columns showing:
----The maximum population (max_pop) for each county.
SELECT *,
    MAX(population) OVER (PARTITION BY county) AS max_pop
FROM
    population;
	
----The minimum population (min_pop) for each county.
SELECT *,
    MIN(population) OVER (PARTITION BY county) AS min_pop
FROM
    population;

----Rank counties from largest to smallest population for each year.
SELECT *,
    RANK() OVER (PARTITION BY year ORDER BY population DESC) AS pop_rank
FROM
    population;

----Use the unemployment table:
----Calculate the rolling 12-month average unemployment rate using the unemployment table.
SELECT
    county,
    year,
    period,
    value AS unemployment_rate,
    ROUND(
        AVG(value) OVER (
            PARTITION BY county
            ORDER BY year, period
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS rolling_12_month_avg
FROM
    unemployment
ORDER BY
    county,
    year,
    period;

----Include the current month and the preceding 11 months.
----Hint: Reference two columns in the ORDER BY argument (county and period).
SELECT *,
        ROUND(AVG(value) OVER (
            PARTITION BY county
            ORDER BY county, period
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
        ),
        2)
AS rolling_12_month_avg
FROM
    unemployment
ORDER BY
    county,
    year,
    period;