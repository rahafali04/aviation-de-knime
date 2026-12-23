# Aviation Incidents & Weather Data Engineering Pipeline (KNIME + BigQuery)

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
├── workflows/
│   ├── 01_ingest_and_clean/
│   └── 02_join_and_model/
├── sql/
│   └── queries.sql
└── README.md
```

## End-to-End Work Completed
1. **Repository Setup:** Created `rahafali04/aviation-de-knime` with `raw`, `clean` (including `bad_rows`), and `curated` zones, and committed deliverables directly to `main`[cite: 9, 10, 12].
2. **Ingestion, Cleaning & Bad-Row Isolation (`workflows/01_ingest_and_clean`):**
   - **NTSB CSV branch:** `CSV Reader` → `String Manipulation` (`strip`) → `String Manipulation (Multi Column)` → `Duplicate Row Filter` → `Row Splitter` (exporting duplicates/bad rows via `CSV Writer`) → `Column Filter` → `Missing Value` → `CSV Writer` (`ntsb_clean.csv`)[cite: 8, 9].
   - **Weather JSON branch:** `JSON Reader` → `JSON Path` → `Ungroup` → `JSON to Table` → `String Manipulation` → `Duplicate Row Filter` → `Row Splitter` (bad rows export) → `Column Filter` → `Missing Value` → `CSV Writer` (`weather_clean.csv`)[cite: 8, 9].
   - Executed all nodes to green status[cite: 8].
3. **Star Schema Join & Curated Export (`workflows/02_join_and_model`):**
   - Joined `ntsb_clean.csv` and `weather_clean.csv` on `event_id` using `Joiner`[cite: 5, 7, 9].
   - **Dim_Weather_Condition:** Filtered to `weather_code` and `weather_condition`, removed duplicates (`Remove duplicate rows`), and exported `data/curated/Dim_Weather_Condition.csv`[cite: 1, 6, 7, 9]
