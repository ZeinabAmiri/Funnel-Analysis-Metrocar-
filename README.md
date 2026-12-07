# Metrocar | Ride-Hailing Funnel & Product Analytics

**SQL · Conversion Funnel · Cohort Segmentation · Ride Operations · Business Intelligence**

An end-to-end academic product analytics case examining the journey from mobile app download to ride request, driver acceptance, completion, payment and review.

**Analyst:** Zeinab Askari Nejad Amiri  
**Portfolio focus:** Product Analytics / Data Analytics / Business Intelligence

![Metrocar dashboard](assets/figures/dashboard.png)

## Executive overview

Metrocar's exported **seven-stage funnel** highlights a substantial decrease between driver acceptance and the next user completion stage. Demand is concentrated around morning and evening commute hours. The project includes user-level stage summaries, ride-event metrics, platform and age breakdowns, and hourly request patterns.

### Reported funnel (seven stages)

| Step | Stage | Count | Share vs initial downloads | Retention vs previous step |
|---:|---|---:|---:|---:|
| 1 | App downloads | 23,608 | 100.0% | — |
| 2 | Signups | 17,623 | 74.6% | 74.6% |
| 3 | Users requesting rides | 12,406 | 52.5% | 70.4% |
| 4 | Users with driver acceptance | 12,278 | 52.0% | 99.0% |
| 5 | Users with completed rides | 6,233 | 26.4% | 50.8% |
| 6 | Users with approved payments | 6,233 | 26.4% | 100.0% |
| 7 | Users with reviews | 4,348 | 18.4% | 69.8% |

**Most important observed transition:** 12,278 users with an accepted ride versus 6,233 users reaching completion (**49.2% fewer**). This warrants investigating cancellations, unfinished trips, timing and cohort/measurement alignment before assuming an operational cause.

**Interpretation caution:** the first stage counts **download events/keys**, while the subsequent stages count **distinct users**. Thus, ratios from downloads are useful *directional stage-reach proxies*, **not a fully linked individual-user conversion rate**. The stages are separately aggregated, not a proven nested cohort.

### Ride-event metrics — a different unit of analysis

| Metric | Reported count |
|---|---:|
| Ride requests | **385,477** |
| Driver-accepted ride requests | **248,379** |
| Completed rides | **223,652** |
| Rides with approved payments | **212,628** |
| Rides associated with reviews (segmented export) | **156,211** |

These are **ride counts**, not unique user counts; do not combine them in the same funnel denominator.

### Demand distribution

The highest volumes appear at **09:00 (60,210 requests)**, **08:00 (60,071)**, **16:00 (58,527)** and **17:00 (58,176)** in the source hourly export. This pattern suggests commute-related peaks but does not establish why demand is elevated.

![Hourly ride requests](assets/figures/ride_requests_by_hour.png)

## Exploratory analysis

| Product funnel | Ride funnel |
|---|---|
| ![Unique-user funnel](assets/figures/user_count_funnel.png) | ![Ride-count funnel](assets/figures/ride_count_funnel.png) |
| [Explore platform funnel](assets/figures/platform_funnel.png) | [Explore age-range funnel](assets/figures/age_range_funnel.png) |

**Segmentation:** [Platform](assets/figures/platform_funnel.png) · [Age range](assets/figures/age_range_funnel.png) · [Ride counts](assets/figures/ride_count_funnel.png). The detailed aggregate dataset enables platform × age × download-date exploration; age has missing entries that should be treated as unknown, not zero.

## Workflow & skills demonstrated

1. **SQL and data extraction:** count app downloads, signups, ride requests, completed rides, accepted transactions and review stages.
2. **Data cleaning and grouping:** organise seven stage labels and isolate **user-count** versus **ride-count** metrics.
3. **Funnel analysis:** compute stage-to-stage progression, identify the largest observed losses, and avoid alphabetic sorting of steps.
4. **Segmentation:** compare outcomes by mobile platform, age range and download date.
5. **Temporal patterns:** examine hourly ride-request distribution and peak-demand periods.
6. **Decision support:** translate observed friction points into hypotheses that operations/product teams could investigate.

## Repository structure

```text
Metrocar/
├── README.md
├── sql/
│   ├── 01_core_kpis.sql
│   ├── 02_stage_reach_funnel.sql
│   ├── 03_ride_event_funnel.sql
│   ├── 04_hourly_demand.sql
│   ├── 05_downloads_by_platform.sql
│   └── README.md
├── analysis/
│   └── validate_data.py
├── data/processed/
│   ├── funnel_stages.csv
│   ├── funnel_by_platform_age_date.csv
│   └── ride_requests_by_hour_of_day.csv
├── docs/
│   ├── methodology.md
│   ├── source_notes.md
│   └── reports/
├── assets/figures/
├── .github/workflows/validate.yml
├── .gitignore
└── SECURITY.md
```

[Original project report](docs/reports/analysis_report.pdf) · [Original presentation](docs/reports/presentation.pdf) · [SQL files](sql/) · [Data dictionary and source notes](docs/source_notes.md)

### Validate the published aggregate exports

No database connection required. From the repository root:

```bash
python analysis/validate_data.py
```

The check compares all seven stage totals with the platform/age/date breakdown and verifies ride totals and the 24-hour distribution. It uses Python standard library only.

### SQL reproduction

The [refactored SQL scripts](sql/) are PostgreSQL-style queries using the original coursework table names (`app_downloads`, `signups`, `ride_requests`, `transactions`, `reviews`). They have **not** been executed against the original database in this update. The source schema and keys for the review table must be confirmed before execution.

## Analytical constraints

- Source counts are from an educational/portfolio case. Not production data or live 2026 metrics.
- Reported download-to-user ratios span different counting units; they should not be described as a strict cohort conversion rate.
- CSV exports are preaggregated; they do not prove every later stage is a subset of the previous stage.
- A high decline between two stage totals is an *investigation priority*, not proof of a particular churn/cancellation cause.
- Hourly totals reflect the supplied time stamps; timezone attribution was not verified.
- Historical charts are preserved as supplied; some original display labels may differ from the documented technical definitions.

## Attribution and data security

Individual academic portfolio by Zeinab Askari Nejad Amiri. Source workbook/Word material is converted into readable SQL and data documentation. **No database password or connection string is intentionally included in the current repository.** See [SECURITY.md](SECURITY.md): the previously committed SQL Word/PDF appeared to contain a database credential and its rotation and Git history review are required.
