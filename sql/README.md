# SQL query portfolio

The source assignment stored queries in `SQL Codes.docx`. They are now separated into readable, auditable, PostgreSQL-style files. The original Word document also contained a credential, which is **intentionally excluded**.

| File | Question addressed | Unit |
|---|---|---|
| `01_core_kpis.sql` | Counts, approved revenue, average ride duration | Explicitly mixed |
| `02_stage_reach_funnel.sql` | Seven-stage reach | Download key, then unique user |
| `03_ride_event_funnel.sql` | Requested → approved → reviewed ride progression | Unique ride |
| `04_hourly_demand.sql` | Request volume by hour | Ride request |
| `05_downloads_by_platform.sql` | Platform mix of downloads | Download key |

**Source tables:** `app_downloads`, `signups`, `ride_requests`, `transactions`, `reviews`.

**Important corrections:** the original seven-stage SQL used `LAG(count) OVER (ORDER BY step)`, which sorts stage labels alphabetically rather than in actual funnel order; the replacement uses numeric `stage_order`. The original five-stage SQL also required both `accept_ts` and `cancel_ts` on a request to count it as requested, which changes the intended population and has been removed. The original platform count was mislabeled as ride requests even though it selected from `app_downloads`.

**Review joins:** the new example uses `reviews.ride_id` as a presumed join key. Verify this against the database schema before running it.

The scripts are **not represented as independently tested against the live database**. The aggregate `analysis/validate_data.py` reproduces internal consistency from the published CSV exports without needing a database password.
