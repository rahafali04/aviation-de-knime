-- queries_corrections.sql
-- Corrected Q2 and Q5 for sonorous-parsec-452413-a4.aviation_curated
-- Logic tested on the 599-row Fact_Incidents table (DuckDB); expected totals below.
-- BigQuery notes: SAFE_CAST works whether event_date was imported as DATE or STRING.

-- =====================================================================
-- Q2a. Most frequent weather codes (aggregate the FACT table only).
-- The dimension holds 28 (weather_code, weather_condition) pairs for 13 codes,
-- so joining on weather_code alone repeats rows. Expected: 13 rows, sum(incident_count) = 599.
-- Top rows: code 3 = 222, 51 = 86, 0 = 53, 53 = 50, 2 = 40.
-- =====================================================================
SELECT
  weather_code,
  COUNT(*)                                  AS incident_count,
  SUM(total_fatal_injuries)                 AS total_fatal_injuries,
  ROUND(AVG(total_fatal_injuries), 2)       AS avg_fatal_per_incident
FROM `sonorous-parsec-452413-a4.aviation_curated.Fact_Incidents`
GROUP BY weather_code
ORDER BY incident_count DESC;

-- =====================================================================
-- Q2b. Adverse (drizzle, rain, snow: WMO code >= 51) against clear / cloudy (0 to 3).
-- Expected: Adverse 248 incidents, 304 deaths, 1.23 avg, 24.6 pct fatal;
--           Clear / Cloudy 351 incidents, 110 deaths, 0.31 avg, 19.1 pct fatal.
-- =====================================================================
SELECT
  CASE WHEN weather_code >= 51 THEN 'Adverse (drizzle, rain, snow)'
       ELSE 'Clear / Cloudy' END                              AS weather_bucket,
  COUNT(*)                                                    AS incident_count,
  SUM(total_fatal_injuries)                                   AS total_fatal_injuries,
  ROUND(AVG(total_fatal_injuries), 2)                         AS avg_fatal_per_incident,
  ROUND(100 * COUNTIF(total_fatal_injuries > 0) / COUNT(*), 1) AS fatal_incident_pct
FROM `sonorous-parsec-452413-a4.aviation_curated.Fact_Incidents`
GROUP BY weather_bucket
ORDER BY weather_bucket;

-- =====================================================================
-- Q5a. Countries with the most incidents. Expected: United States 566, Venezuela 5, Bahamas 3,
--      then Australia, Canada, France with 2 each.
-- =====================================================================
SELECT TRIM(country) AS country, COUNT(*) AS incident_count
FROM `sonorous-parsec-452413-a4.aviation_curated.Fact_Incidents`
GROUP BY country
ORDER BY incident_count DESC
LIMIT 10;

-- =====================================================================
-- Q5b. Locations with the most incidents (case unified).
--      Expected maximum 4: LAKELAND, FL / LEESBURG, VA / WASILLA, AK.
-- =====================================================================
SELECT UPPER(TRIM(location)) AS location, COUNT(*) AS incident_count
FROM `sonorous-parsec-452413-a4.aviation_curated.Fact_Incidents`
GROUP BY 1
ORDER BY incident_count DESC, location
LIMIT 10;

-- =====================================================================
-- Q5c. Incident volume over time.
--      Expected: 2000 = 8, 2001 = 35, 2002 = 83, 2003 = 92, 2004 = 93, 2005 = 104,
--      2006 = 83, 2007 = 100 (plus one record dated 1979, a suspected date error).
-- =====================================================================
SELECT
  EXTRACT(YEAR FROM SAFE_CAST(event_date AS DATE)) AS event_year,
  COUNT(*)                                         AS incident_count,
  SUM(total_fatal_injuries)                        AS total_fatal_injuries
FROM `sonorous-parsec-452413-a4.aviation_curated.Fact_Incidents`
GROUP BY event_year
ORDER BY event_year;
