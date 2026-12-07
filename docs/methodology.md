# Metrocar analysis — methodology and interpretation

## Scope

Historical educational product-analytics project looking at a ride-hailing app's journey through seven milestones: app download, signup, ride request, driver acceptance, completed ride, approved payment and review.

## Counting units

**Download stage:** 23,608 unique app download keys in source model.

**User stages:** downstream values are distinct users reaching a given milestone. Their published counts were 17,623 (signup), 12,406 (ride requested), 12,278 (driver accepted), 6,233 (completed), 6,233 (payment approved) and 4,348 (review).

**Ride-event stages:** 385,477 total ride requests; 248,379 accepted; 223,652 completed; 212,628 with approved payment; 156,211 associated with reviews in the supplied segmented export.

The source report originally mixed counting units inside the funnel SQL. This update documents that issue and separates two independent representations: **seven-stage reach proxy** and **ride-event funnel**.

## Data processing

The user uploaded two 29,360-row segment exports:
- `Funnel &Platform&Age&Date.csv` (stage, platform, age, date, user_count);
- `Funnel &RideCount.csv` (same cohort keys plus ride_count).

The latter contains the relevant user totals and ride counts, so the former is redundant for the clean current repository. Retain the richer export as `data/processed/funnel_by_platform_age_date.csv`.

The seven-stage summary, renamed `data/processed/funnel_stages.csv`, uses stage ordering 1–7. Percentage columns in that historical report are percentages of separately aggregated stage counts, not true linked-cohort survival estimates.

Hourly requests were summed from 10,073 user-supplied timestamp bins into 24 hourly totals. The sum is **385,477** and reconciles with total ride requests.

## Derived results

- Download → signup ratio: 74.65% (cross-unit proxy).
- Signup → ride requester stage ratio: 70.40%.
- Driver-accepted-user stage → completed-user stage ratio: 50.77%, equivalent to a **49.23% decline** across reported stage counts.
- Download count → reviewed-user count ratio: 18.42% (cross-unit proxy).
- Peak times: 09:00 = 60,210 requests; 08:00 = 60,071; 16:00 = 58,527; 17:00 = 58,176.

## Limitations

These are exported and preaggregated results. Without original identity-linked events, we cannot independently verify sequential membership of each later stage, or whether the drop is caused by cancellation, supply constraints, incomplete rides, observational windows or data definitions. The original database was not available for query execution in this review.

Age ranges include missing values (3120 rows in the combined segment export); interpret them as missing. Timezone normalization and platform meaning should be checked. Historical presentation images are preserved from the original project and may not embody the methodological clarification.

The original SQL Word document included a credential and is not included in the current branch; see `SECURITY.md`.
