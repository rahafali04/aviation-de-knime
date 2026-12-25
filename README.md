# Aviation Incidents & Weather Data Engineering Pipeline (KNIME + BigQuery)
rahaf
- **Repository:** https://github.com/rahafali04/aviation-de-knime
- **Active Branch:** `main`
- **Course:** 908402 – Data Engineering 
- **Instructor:** Dr. Mohammad Aloun
- **Semester:** First, 2026/2027
- **Institution:** Al-al-Bayt University – Faculty of Prince Al-Hussein Bin Abdallah II for IT
- **Deadline:** December 26, 2026

## Quick Links
- **Repository Root:** https://github.com/rahafali04/aviation-de-knime/tree/main
- **Raw Data (`data/raw`):** https://github.com/rahafali04/aviation-de-knime/tree/main/data/raw
- **Clean Data (`data/clean`):** https://github.com/rahafali04/aviation-de-knime/tree/main/data/clean
- **Bad Rows (`data/clean/bad_rows`):** https://github.com/rahafali04/aviation-de-knime/tree/main/data/clean/bad_rows
- **Curated Data (`data/curated`):** https://github.com/rahafali04/aviation-de-knime/tree/main/data/curated
- **KNIME Workflows (`workflows`):** https://github.com/rahafali04/aviation-de-knime/tree/main/workflows
- **SQL Queries (`sql/queries.sql`):** https://github.com/rahafali04/aviation-de-knime/blob/main/sql/queries.sql
- **BigQuery Dataset:** `sonorous-parsec-452413-a4.aviation_curated`

## Project Overview
This project adapts the course Data Engineering pipeline brief (originally written for AWS Glue and Amazon S3) to **KNIME Analytics Platform** as a free, instructor-approved alternative, paired with **GitHub** for version control and **Google BigQuery** for SQL analytics[cite: 11, 12, 13]. Data moves across three zones (`raw`, `clean`, `curated`), is modeled into a Star Schema, and is queried to answer five analytical questions[cite: 7, 8, 9, 10, 11, 13].

### Dataset Sources & Usage Notes
- **Aviation Incidents Dataset (`data/raw/ntsb_sample.csv`):** Sourced from **Kaggle** (CSV format) for academic coursework and analysis[cite: 10, 12].
- **Historical Weather Data (`data/raw/weather.json`):** Weather records (JSON format) joined with incident events on `event_id`[cite: 10].
- **Excluded duplicate file:** `weather_backup.csv` was intentionally excluded from `data/raw/` to prevent duplicate ingestion[cite: 10].
- **Sample size transparency:** The brief specifies at least 5,000 rows in total; this repository uses a curated working sample (e.g., `Fact_Incidents` with 599 rows after cleaning/joining), documented transparently for grading[cite: 11].
- **Dimension modeling adaptation:** Because aircraft manufacturer and model columns are not present in the NTSB sample, `Dim_Aircraft` is modeled around `phase_of_flight` alongside `Dim_Weather_Condition` and `Fact_Incidents`[cite: 1, 2, 3, 4, 5, 7].
- **Security & hygiene:** No passwords, API keys, credentials, or stray `settings.xml` files are stored in this repository[cite: 12].

## Repository Structure
```text
**Repository:** https://github.com/rahafali04/aviation-de-knime


## Quick Links

- Repository root: https://github.com/rahafali04/aviation-de-knime/tree/main
- Raw data: [data/raw](data/raw)
- Clean data: [data/clean](data/clean) and isolated bad rows: [data/clean/bad_rows](data/clean/bad_rows)
- Curated data: [data/curated](data/curated)
- KNIME workflows: [knime](knime)
- SQL queries: [sql/queries.sql](sql/queries.sql) and aggregated views: [sql/queries_corrections.sql](sql/queries_corrections.sql)
- Full documentation: [docs/Project_Documentation.pdf](docs/Project_Documentation.pdf)
- BigQuery dataset: `sonorous-parsec-452413-a4.aviation_curated`

## Project Overview

This project adapts the course Data Engineering pipeline brief (written for AWS Glue and Amazon S3) to **KNIME Analytics Platform**, an instructor-approved free alternative, together with **GitHub** for version control and **Google BigQuery** for SQL analytics. Data moves through three zones (raw, clean, curated), is modelled as a Star Schema, and is used to answer five analytical questions.

![Pipeline](docs/figures/fig01_pipeline.png)

## Contents

1. [Overview](#project-overview)
2. [Results at a glance](#results-at-a-glance)
3. [Datasets](#dataset-sources-and-usage-notes)
4. [Repository structure](#repository-structure)
5. [Work completed](#end-to-end-work-completed)
6. [Questions and answers (SQL result and chart)](#analytical-questions-and-answers)
7. [Data quality rules](#8-data-quality-rules-and-results)
8. [Validation](#validation-knime-against-sql)
9. [How to run](#how-to-run)
10. [Screenshots](#screenshots)
11. [Limitations](#limitations)
12. [Team contributions](#team-contributions)

## Results at a glance

| Question | Answer (599 incidents) |
| --- | --- |
| Q1 Flight phase | Maneuvering has the most deaths among known phases (56; 0.85 per incident). Landing: 154 incidents, 2 deaths. |
| Q2 Weather | Overcast is most frequent (222 incidents). IMC incidents are 59.0% fatal against 18.2% for VMC. |
| Q3 Temperature and rain | Fatal share rises with precipitation: 18.6% dry, 22.4% for 0.1 to 5 mm, 31.4% above 5 mm. |
| Q4 Wind | No: 1 of 12 incidents at 35 km/h or more is fatal (8.3%) against 21.6% below; only 12 cases. |
| Q5 Geography and time | United States 566 of 599 (94.5%); Alaska 51 and Florida 47 lead the states. |

## Dataset Sources and Usage Notes

- **Aviation incidents** (`data/raw/ntsb_sample.csv`): NTSB incident records from Kaggle (CSV), 600 rows.
- **Historical weather** (`data/raw/weather.json`): Open-Meteo Historical API records (JSON), 600 records, joined with the incidents on `event_id`. `weather_code` follows the WMO scale.
- **Excluded duplicate file:** `weather_backup.csv` is intentionally not stored in `data/raw/` to prevent duplicate ingestion.
- **Sample size transparency:** the brief asks for at least 5,000 rows; this repository uses a working sample (`Fact_Incidents` has 599 rows after cleaning and joining). The gap is documented and all results are labelled as sample results.
- **Dimension modelling adaptation:** the NTSB sample has no aircraft manufacturer or model columns, so `Dim_Aircraft` is built around `phase_of_flight`.
- **Supplementary dataset (analysed separately, no shared key):** Kaggle "Airplane Crashes Since 1908" (5,237 rows after removing 31 duplicates), used in KNIME workflow 03 for context on weather and average fatalities.
- **Security and hygiene:** no passwords, API keys, credentials or stray `settings.xml` files are stored in this repository.

## Repository Structure

```
main
aviation-de-knime/
├── data/
│   ├── raw/
│   │   ├── ntsb_sample.csv
│   │   └── weather.json
│   ├── clean/
│   │   ├── bad_rows/
│   │   ├── ntsb_clean.csv
│   │   └── weather_clean.csv
│   └── curated/
│       ├── Fact_Incidents.csv
│       ├── Dim_Weather_Condition.csv
│       └── Dim_Aircraft.csv
 rahaf
├── workflows/
│   ├── 01_ingest_and_clean/
│   └── 02_join_and_model/
├── sql/
│   └── queries.sql
├── knime/
│   ├── 01_ingest_and_clean.knwf
│   ├── 02_join_and_model.knwf
│   └── 03_analysis_visualization.knwf
├── sql/
│   ├── queries.sql
│   └── queries_corrections.sql
├── docs/
│   ├── Project_Documentation.pdf
│   ├── figures/
│   ├── sql_results/
│   └── screenshots/
 main
└── README.md
```

## End-to-End Work Completed
 rahaf
1. **Repository Setup:** Created `rahafali04/aviation-de-knime` with `raw`, `clean` (including `bad_rows`), and `curated` zones, and committed deliverables directly to `main`[cite: 9, 10, 12].
2. **Ingestion, Cleaning & Bad-Row Isolation (`workflows/01_ingest_and_clean`):**
   - **NTSB CSV branch:** `CSV Reader` → `String Manipulation` (`strip`) → `String Manipulation (Multi Column)` → `Duplicate Row Filter` → `Row Splitter` (exporting duplicates/bad rows via `CSV Writer`) → `Column Filter` → `Missing Value` → `CSV Writer` (`ntsb_clean.csv`)[cite: 8, 9].
   - **Weather JSON branch:** `JSON Reader` → `JSON Path` → `Ungroup` → `JSON to Table` → `String Manipulation` → `Duplicate Row Filter` → `Row Splitter` (bad rows export) → `Column Filter` → `Missing Value` → `CSV Writer` (`weather_clean.csv`)[cite: 8, 9].
   - Executed all nodes to green status[cite: 8].
3. **Star Schema Join & Curated Export (`workflows/02_join_and_model`):**
   - Joined `ntsb_clean.csv` and `weather_clean.csv` on `event_id` using `Joiner`[cite: 5, 7, 9].
   - **Dim_Weather_Condition:** Filtered to `weather_code` and `weather_condition`, removed duplicates (`Remove duplicate rows`), and exported `data/curated/Dim_Weather_Condition.csv`[cite: 1, 6, 7, 9].
   - **Dim_Aircraft:** Filtered to `phase_of_flight`, removed duplicates (`Remove duplicate rows`), and exported `data/curated/Dim_Aircraft.csv`[cite: 2, 3, 6, 7, 9].
   - **Fact_Incidents:** Excluded `weather_condition`, retained keys, location/operational fields, and metrics (`event_id`, `event_date`, `location`, `country`, `latitude`, `longitude`, `injury_severity`, `total_fatal_injuries`, `phase_of_flight`, `weather_code`, `temp_mean_c`, `precip_mm`, `wind_max_kmh`), and exported `data/curated/Fact_Incidents.csv`[cite: 4, 5, 7, 9].
4. **BigQuery Warehouse & SQL Queries (`sql/queries.sql`):**
   - Loaded `Dim_Aircraft`, `Dim_Weather_Condition`, and `Fact_Incidents` into BigQuery dataset `sonorous-parsec-452413-a4.aviation_curated`[cite: 13].
   - Wrote and executed **Q1–Q5** in `sql/queries.sql` and captured result screenshots[cite: 13].
   - **Q1 compatibility note:** `Dim_Aircraft` is joined using `TRIM` and `COALESCE` against the BigQuery-imported column name (`string_field_0`) so the SQL matches the captured screenshot exactly[cite: 13].

## Analytical Questions (`sql/queries.sql`)
1. **Q1 – Flight Phases & Fatalities:** Which `phase_of_flight` values record the highest `total_fatal_injuries`, and what is the average fatal injuries per incident in each phase?
2. **Q2 – Weather Conditions & Severity:** Which `weather_code` and `weather_condition` values appear most frequently in joined incidents, and are `total_fatal_injuries` higher in adverse weather compared to clear conditions?
3. **Q3 – Temperature, Precipitation & Injury Severity:** How is `injury_severity` distributed across `temp_mean_c` and `precip_mm` buckets?
4. **Q4 – High Wind Impact:** Do incidents where `wind_max_kmh` exceeds a threshold (e.g., `35 km/h`) have a higher share of fatal or severe incidents?
5. **Q5 – Geography & Timeline:** Which `country` and `location` entries record the most incidents, and how does incident volume change over `event_date`?

## 8 Data Quality Rules
1. `event_id` is non-null and trimmed across NTSB records.
2. Duplicate NTSB incident records are isolated into `data/clean/bad_rows/`[cite: 8, 9].
3. Duplicate weather records are isolated into `data/clean/bad_rows/`[cite: 8, 9].
4. Leading and trailing whitespace is removed from text fields prior to joins[cite: 8].
5. Missing values are handled via `Missing Value` prior to curated export[cite: 8].
6. `weather_code` is deduplicated in `Dim_Weather_Condition`[cite: 1, 6, 7].
7. `phase_of_flight` is deduplicated in `Dim_Aircraft`[cite: 2, 3, 6, 7].
8. `weather_condition` is excluded from `Fact_Incidents` to avoid duplicate storage alongside `Dim_Weather_Condition`[cite: 1, 4, 5].

## How to Run
1. Open `workflows/01_ingest_and_clean` in KNIME Analytics Platform and execute all nodes to generate `data/clean/` and `data/clean/bad_rows/`[cite: 8, 9, 12].
2. Open `workflows/02_join_and_model` in KNIME and execute all nodes to generate `data/curated/*.csv`[cite: 7, 9, 12].
3. Load the three curated CSVs into BigQuery dataset `sonorous-parsec-452413-a4.aviation_curated` and run `sql/queries.sql`[cite: 9, 13].

## Team Contributions
=======

1. **Repository setup:** `rahafali04/aviation-de-knime` with raw, clean (including `bad_rows`) and curated zones.
2. **Ingestion, cleaning and bad-row isolation** (`knime/01_ingest_and_clean.knwf`):
   - NTSB CSV branch: CSV Reader, String Manipulation (strip), String Manipulation (Multi Column), Duplicate Row Filter, Row Splitter (duplicates and bad rows exported with CSV Writer), Column Filter, Missing Value, CSV Writer (`ntsb_clean.csv`).
   - Weather JSON branch: JSON Reader, JSON Path, Ungroup, JSON to Table, String Manipulation, Duplicate Row Filter, Row Splitter (bad rows export), Column Filter, Missing Value, CSV Writer (`weather_clean.csv`).
   - All nodes executed to green status.
3. **Star Schema join and curated export** (`knime/02_join_and_model.knwf`):
   - `ntsb_clean.csv` and `weather_clean.csv` joined on `event_id` with Joiner (599 rows, 0 unmatched).
   - `Dim_Weather_Condition`: `weather_code` and `weather_condition`, duplicates removed.
   - `Dim_Aircraft`: `phase_of_flight`, duplicates removed.
   - `Fact_Incidents`: `weather_condition` excluded; keys, location and operational fields and metrics retained (`event_id`, `event_date`, `location`, `country`, `latitude`, `longitude`, `injury_severity`, `total_fatal_injuries`, `phase_of_flight`, `weather_code`, `temp_mean_c`, `precip_mm`, `wind_max_kmh`).
4. **BigQuery warehouse and SQL** (`sql/queries.sql`): the three curated tables are loaded into `sonorous-parsec-452413-a4.aviation_curated`; Q1 to Q5 were written and executed and result screenshots were captured. `Dim_Aircraft` is joined with TRIM and COALESCE against the imported column name `string_field_0`.
5. **Analysis and visualization** (`knime/03_analysis_visualization.knwf`): an independent KNIME workflow rebuilds the 599-row join from the raw files (CSV Reader and JSON Reader, Duplicate Row Filter, Joiner), derives the buckets used in the SQL, and produces the charts for Q1 to Q5. Its numbers were checked against the SQL results (see "Validation" below).

### Star Schema

![Star Schema](docs/figures/fig02_star_schema.png)

## Analytical Questions and Answers

Results are for the 599-incident sample. "Fatal incident" means an incident with `total_fatal_injuries > 0` (128 incidents) unless stated; counting severity labels that start with "Fatal" gives 127, because one record labelled "Incident" has one death.

### Q1 - Flight phases and fatalities

**Answer:** among recorded phases, **MANEUVERING** has the most deaths (56 in 66 incidents, 0.85 per incident), followed by CRUISE (48; 0.52), APPROACH (29; 0.54) and TAKEOFF (28; 0.24). LANDING has the most incidents (154) but only 2 deaths (0.01 per incident). The Unknown phase has 231 deaths (34 incidents) because it contains the two largest crashes (Lagos 117, Chachapoyas 46); it is missing data, not a phase. SQL shows "Unknown" (224) and "UNKNOWN" (7) as separate rows because of text case.

BigQuery result (SQL): ![Q1 SQL result](docs/sql_results/sql_result_q1.png)

KNIME / analysis chart:

![Q1](docs/figures/fig03_q1_phase_of_flight.png)

### Q2 - Weather conditions and severity

**Answer:** the most frequent `weather_code` is 3 (overcast): 222 incidents (37%), then 51 (light drizzle, 86), 0 (clear sky, 53), 53 (moderate drizzle, 50) and 2 (partly cloudy, 40). `weather_condition` is VMC in 554 incidents, IMC in 39 and Unknown in 6. Deaths per incident are higher in adverse weather (codes 51 and above): **1.23 against 0.31** in clear or cloudy weather (codes 0 to 3), but two crashes drive this; without them it is 0.57 against 0.31. The share of incidents with a death is 24.6% against 19.1% (not significant, Fisher p = 0.11). The strongest signal is visibility: **59.0% of IMC incidents are fatal against 18.2% of VMC incidents** (p < 0.001).

BigQuery result (SQL): ![Q2 SQL result](docs/sql_results/sql_result_q2.png)

KNIME / analysis chart:

![Q2 frequency](docs/figures/fig04_q2_weather_code_frequency.png)
![Q2 adverse vs clear](docs/figures/fig05_q2_adverse_vs_clear.png)

### Q3 - Temperature, precipitation and injury severity

**Answer:** the fatal share rises with precipitation: 18.6% on dry days (n = 355), 22.4% with 0.1 to 5 mm (n = 174) and 31.4% above 5 mm (n = 70; dry against above 5 mm, Fisher p = 0.023). By temperature it is 6.0% below 0 C (n = 50), 25.0% for 0 to <15 C, 22.9% for 15 to <25 C and 17.9% at 25 C and above. The highest cell is 0 to <15 C with more than 5 mm: 41.7% (10 of 24). Buckets follow the SQL (temperature: below 0, 0 to <15, 15 to <25, 25+; precipitation: 0 mm, 0.1 to 5 mm, above 5 mm).

BigQuery result (SQL): ![Q3 SQL result](docs/sql_results/sql_result_q3.png)

KNIME / analysis chart:

![Q3 severity](docs/figures/fig06_q3_severity_distribution.png)
![Q3 heat map](docs/figures/fig07_q3_heatmap_fatal_share.png)

### Q4 - High wind

**Answer:** **no**. Incidents with wind of 35 km/h or more have a lower fatal share in this sample: 1 of 12 (8.3%) against 127 of 587 (21.6%). With only 12 high-wind incidents the result is inconclusive (Fisher p = 0.48): there is no evidence that strong wind raises the fatal share.

BigQuery result (SQL): ![Q4 SQL result](docs/sql_results/sql_result_q4.png)

KNIME / analysis chart:

![Q4](docs/figures/fig08_q4_wind.png)

### Q5 - Geography and timeline

**Answer:** the United States has 566 of 599 incidents (94.5%). Outside the US: Venezuela 5, Bahamas 3, Australia, Canada and France 2 each (18 more countries have one each). Locations are almost unique (maximum 4: Leesburg VA, Wasilla AK, Lakeland FL), so states are more informative: AK 51, FL 47, TX 44, CA 44, AZ 32. Incidents per year: 2000: 8, 2001: 35, 2002: 83, 2003: 92, 2004: 93, 2005: 104, 2006: 83, 2007: 100. The rise from 2000 to 2002 most likely reflects which records have dates and coordinates in the sampled source. One record dated 1979 (event ID from 2017) is a suspected date error.

BigQuery result (SQL): ![Q5 SQL result](docs/sql_results/sql_result_q5.png)

KNIME / analysis chart:

![Q5](docs/figures/fig09_q5_geography_timeline.png)

## 8 Data Quality Rules and Results

| # | Rule | Result |
| --- | --- | --- |
| 1 | `event_id` is non-null and trimmed in NTSB records | 0 missing; all 600 IDs in both files had trailing spaces and were trimmed |
| 2 | Duplicate NTSB records isolated in `data/clean/bad_rows/` | 1 duplicate (600 to 599) |
| 3 | Duplicate weather records isolated in `data/clean/bad_rows/` | 1 duplicate (600 to 599) |
| 4 | Leading and trailing whitespace removed from text fields before joins | all text columns trimmed |
| 5 | Missing values handled before curated export | `total_fatal_injuries` blank in 465 rows (set to 0); `phase_of_flight` blank in 31 and `weather_condition` blank in 6 (set to "Unknown"); `country` blank in 1 row, kept |
| 6 | `weather_code` de-duplicated in `Dim_Weather_Condition` | 13 codes; 28 code and condition pairs in the dimension |
| 7 | `phase_of_flight` de-duplicated in `Dim_Aircraft` | 12 values ("Unknown" and "UNKNOWN" counted separately) |
| 8 | `weather_condition` excluded from `Fact_Incidents` | 13 columns, 599 rows, 0 unmatched in the join |

Additional findings: four records have impossible longitudes (Cokato NC, Tucson AZ, Rexburg ID, Midland TX); one record is dated 1979 with a 2017 event ID; text case is inconsistent (Unknown / UNKNOWN, ANCHORAGE / Anchorage).

## Validation: KNIME against SQL

The SQL results in BigQuery are the reference answers for the project. The independent KNIME workflow (03) reproduces them: Q1 and Q4 match exactly, and the 59 temperature, precipitation and severity combinations of Q3 match. For Q2 and Q5, `sql/queries_corrections.sql` adds aggregated views of the same Fact table that the charts use:

- **Q2:** incidents, deaths and average deaths per `weather_code` (13 codes, total 599), and adverse (WMO code 51 and above) against clear or cloudy (0 to 3).
- **Q5:** incidents by country, by location (case unified) and by year.

## How to Run

1. Open `knime/01_ingest_and_clean.knwf` in KNIME Analytics Platform and execute all nodes to generate `data/clean/` and `data/clean/bad_rows/`.
2. Open `knime/02_join_and_model.knwf` and execute all nodes to generate `data/curated/*.csv`.
3. Load the three curated CSVs into the BigQuery dataset `sonorous-parsec-452413-a4.aviation_curated`, then run `sql/queries.sql` and `sql/queries_corrections.sql`.
4. Open `knime/03_analysis_visualization.knwf` in KNIME, run Reset all and then Execute all, and open the chart nodes (View) to reproduce Q1 to Q5. The workflow reads `data/raw/ntsb_sample.csv` and `data/raw/weather.json` (adjust the reader paths to your local clone).

## Screenshots

| Evidence | File |
| --- | --- |
| KNIME workflow 01, ingest and clean | [docs/screenshots/knime_01_ingest_and_clean.jpeg](docs/screenshots/knime_01_ingest_and_clean.jpeg) |
| KNIME workflow 02, join and model | [docs/screenshots/knime_02_join_and_model.jpeg](docs/screenshots/knime_02_join_and_model.jpeg) |
| BigQuery tables (Dim_Aircraft, Dim_Weather_Condition, Fact_Incidents) | [docs/screenshots/bigquery_tables.jpeg](docs/screenshots/bigquery_tables.jpeg) |
| SQL results Q1 to Q5 | [docs/sql_results](docs/sql_results) |
| Analysis charts | [docs/figures](docs/figures) |

## Limitations

- The sample (599 incidents) is below the 5,000 rows of the brief and is 94.5% American.
- Two crashes (117 and 46 deaths) dominate death totals, so averages are shown with and without them.
- Weather is a daily value at the incident coordinates, not at the exact time of the accident.
- Results are associations in a convenience sample, not causes.

## Team Contributions

| Member | Contribution |
| --- | --- |
| Rahaf | Repository and zones; KNIME workflows 01 and 02; bad-row isolation; Star Schema export; BigQuery load; SQL queries Q1 to Q5; the eight data-quality rules |
| Rand | KNIME workflow 03: independent rebuild of the join from the raw files, analysis and charts for Q1 to Q5, validation of SQL against KNIME, aggregated Q2 and Q5 views, supplementary 1908 dataset analysis |
| Both | README, documentation (`docs/Project_Documentation.pdf`) and the presentation, with sections and slides split equally |
main
