# Sources, structure & data dictionary

## Original supplied artifacts

- `Fuunel Analyse.csv` — 7-row summary of stage counts and percentage ratios; preserved as `data/processed/funnel_stages.csv`.
- `Funnel &Platform&Age&Date.csv` — 29,360-row segment export with stage, platform, age, download date, user_count.
- `Funnel &RideCount.csv` — 29,360-row richer segment export with above fields plus ride_count; retained as `data/processed/funnel_by_platform_age_date.csv`. The simpler duplicate is excluded.
- `Ride request distribution.csv` — 10,073 timestamp-level hourly request totals; condensed to the existing 24-hour table `data/processed/ride_requests_by_hour_of_day.csv`.
- `SQL Codes.docx` — source queries and a database connection credential; not published in the current cleaned branch.
- Original project report/presentation and PNG figures are preserved, with descriptive paths.

## Published CSV schema

### funnel_stages.csv
- `funnel_step`: integer ordinal 1–7.
- `funnel_name`: stage identifier.
- `value`: reported stage total; **not all seven have identical counting units**.
- `percentage_previous_value`: stage total / previous stage total ×100.
- `percentage_first_value`: stage total / initial download count ×100.

### funnel_by_platform_age_date.csv
- `funnel_step`: stage ordinal.
- `funnel_name`: stage label.
- `platform`: android, ios or web.
- `age_range`: age-band string; missing values exist.
- `download_date`: date used in the original download-based segmentation.
- `user_count`: preaggregated users/downloads at this stage.
- `ride_count`: associated ride-event count; zero at download/signup stages.

### ride_requests_by_hour_of_day.csv
- `hour_of_day`: integer 0–23 (source timestamp timezone not documented).
- `request_count`: total requests in the named hour across source period.

## Data quality checks

`analysis/validate_data.py` verifies that the seven published funnel totals match sums of the segmentation rows, that ride-request and completed/paid ride totals reconcile, and that hourly bins sum to overall requests.

These are aggregated coursework figures. They should not be mistaken for real-time platform production data.
