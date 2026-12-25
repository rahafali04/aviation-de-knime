-- Q1: Which flight phases (phase_of_flight) record the highest total_fatal_injuries,
-- and what is the average fatal injuries per incident in each phase?
SELECT
  COALESCE(NULLIF(TRIM(d.string_field_0), ''), f.phase_of_flight) AS phase_of_flight,
  COUNT(*) AS incident_count,
  SUM(SAFE_CAST(f.total_fatal_injuries AS INT64)) AS total_fatal_injuries,
  ROUND(AVG(SAFE_CAST(f.total_fatal_injuries AS FLOAT64)), 2) AS avg_fatal_per_incident
FROM `aviation_curated.Fact_Incidents` AS f
LEFT JOIN `aviation_curated.Dim_Aircraft` AS d
  ON TRIM(f.phase_of_flight) = TRIM(d.string_field_0)
GROUP BY phase_of_flight
ORDER BY total_fatal_injuries DESC;


-- Q2: Which weather_code and weather_condition values appear most frequently in joined incidents,
-- and are total_fatal_injuries higher in adverse weather compared to clear conditions?
WITH joined_weather AS (
  SELECT
    f.event_id,
    SAFE_CAST(f.weather_code AS INT64) AS weather_code,
    COALESCE(w.weather_condition, 'Unknown') AS weather_condition,
    SAFE_CAST(f.total_fatal_injuries AS INT64) AS total_fatal_injuries,
    CASE
      WHEN LOWER(COALESCE(w.weather_condition, '')) LIKE '%clear%'
        OR LOWER(COALESCE(w.weather_condition, '')) LIKE '%vfr%'
        THEN 'Clear / Favorable'
      ELSE 'Adverse / Non-Clear'
    END AS weather_bucket
  FROM `aviation_curated.Fact_Incidents` AS f
  LEFT JOIN `aviation_curated.Dim_Weather_Condition` AS w
    ON SAFE_CAST(f.weather_code AS INT64) = SAFE_CAST(w.weather_code AS INT64)
)
SELECT
  weather_bucket,
  weather_code,
  weather_condition,
  COUNT(*) AS incident_count,
  SUM(total_fatal_injuries) AS total_fatal_injuries,
  ROUND(AVG(SAFE_CAST(total_fatal_injuries AS FLOAT64)), 2) AS avg_fatal_per_incident
FROM joined_weather
GROUP BY weather_bucket, weather_code, weather_condition
ORDER BY incident_count DESC;

-- Q3: How is injury_severity distributed across temperature (temp_mean_c)
-- and precipitation (precip_mm) buckets?
SELECT
  CASE
    WHEN SAFE_CAST(temp_mean_c AS FLOAT64) < 0 THEN 'Below 0 C'
    WHEN SAFE_CAST(temp_mean_c AS FLOAT64) < 15 THEN '0 to <15 C'
    WHEN SAFE_CAST(temp_mean_c AS FLOAT64) < 25 THEN '15 to <25 C'
    ELSE '25+ C'
  END AS temp_bucket,
  CASE
    WHEN SAFE_CAST(precip_mm AS FLOAT64) = 0 THEN '0 mm (Dry)'
    WHEN SAFE_CAST(precip_mm AS FLOAT64) <= 5 THEN '0.1 - 5 mm'
    ELSE '> 5 mm'
  END AS precip_bucket,
  injury_severity,
  COUNT(*) AS incident_count
FROM `aviation_curated.Fact_Incidents`
GROUP BY temp_bucket, precip_bucket, injury_severity
ORDER BY incident_count DESC;

-- Q4: Do incidents where wind_max_kmh exceeds a threshold (e.g., 35 km/h)
-- have a higher share of fatal or severe incidents?
WITH wind_flagged AS (
  SELECT
    SAFE_CAST(wind_max_kmh AS FLOAT64) AS wind_max_kmh,
    SAFE_CAST(total_fatal_injuries AS INT64) AS total_fatal_injuries,
    injury_severity,
    CASE
      WHEN SAFE_CAST(wind_max_kmh AS FLOAT64) >= 35 THEN 'High Wind (>=35 km/h)'
      ELSE 'Normal Wind (<35 km/h)'
    END AS wind_group
  FROM `.aviation_curated.Fact_Incidents`
)
SELECT
  wind_group,
  COUNT(*) AS total_incidents,
  COUNTIF(total_fatal_injuries > 0) AS fatal_incidents,
  ROUND(100.0 * COUNTIF(total_fatal_injuries > 0) / COUNT(*), 2) AS fatal_incident_pct,
  ROUND(AVG(wind_max_kmh), 2) AS avg_wind_kmh
FROM wind_flagged
GROUP BY wind_group
ORDER BY wind_group;

-- Q5: Which countries and locations record the most incidents,
-- and how does incident volume change over event_date?
SELECT
  country,
  location,
  SAFE_CAST(event_date AS DATE) AS event_date,
  COUNT(*) AS incident_count,
  SUM(SAFE_CAST(total_fatal_injuries AS INT64)) AS total_fatal_injuries
FROM `aviation_curated.Fact_Incidents`
GROUP BY country, location, event_date
ORDER BY incident_count DESC, event_date DESC
LIMIT 50;