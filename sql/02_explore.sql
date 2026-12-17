-- Week 3 exercises: questions a building owner might ask, answered in SQL.
-- The first three are solved as examples. Write the rest yourself,
-- then check your answers in notebooks/01_explore.ipynb.

-- Q1 (solved). How many buildings of each use type have electricity data?
SELECT b.use_type, COUNT(DISTINCT e.building_id) AS n_buildings
FROM electricity e
JOIN buildings b USING (building_id)
GROUP BY b.use_type
ORDER BY n_buildings DESC;

-- Q2 (solved). Annual electricity use intensity (kWh per m2) by use type, 2017.
WITH annual AS (
    SELECT building_id, SUM(kwh) AS kwh_2017
    FROM electricity
    WHERE year(ts) = 2017
    GROUP BY building_id
)
SELECT b.use_type,
       COUNT(*)                                             AS n_buildings,
       ROUND(MEDIAN(a.kwh_2017 / b.floor_area_m2), 1)       AS median_eui_kwh_m2
FROM annual a
JOIN buildings b USING (building_id)
WHERE b.floor_area_m2 > 0 AND b.use_type IS NOT NULL
GROUP BY b.use_type
HAVING COUNT(*) >= 10
ORDER BY median_eui_kwh_m2 DESC;

-- Q3 (solved). Average load profile by hour of day: weekdays vs weekends, offices only.
SELECT hour(e.ts)                                        AS hour_of_day,
       CASE WHEN dayofweek(e.ts) IN (0, 6) THEN 'weekend' ELSE 'weekday' END AS day_type,
       ROUND(AVG(e.kwh), 1)                              AS avg_kwh
FROM electricity e
JOIN buildings b USING (building_id)
WHERE b.use_type = 'Office'
GROUP BY ALL
ORDER BY day_type, hour_of_day;

-- Q4 (your turn). Top 10 buildings by total 2017 electricity use. Show site and use type.

-- Q5 (your turn). Which site has the highest median EUI for education buildings?

-- Q6 (your turn). Monthly total electricity for one site of your choice, 2016 vs 2017.

-- Q7 (your turn). Join weather: average office load per 5 degC air temperature band.
--     Hint: join on site_id and ts; FLOOR(air_temp_c / 5) * 5 AS temp_band.

-- Q8 (your turn). Find buildings with more than 30 consecutive days of zero readings
--     (likely meter faults). Hint: window functions, week 4.

-- Q9 (your turn). For each building, the peak hourly load and when it happened.
--     Hint: ROW_NUMBER() OVER (PARTITION BY building_id ORDER BY kwh DESC).

-- Q10 (your turn). Rolling 7-day average daily load for one office building.
--     Hint: aggregate to daily first, then AVG(...) OVER (ORDER BY day ROWS 6 PRECEDING).
