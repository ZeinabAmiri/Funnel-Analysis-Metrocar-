-- Metrocar | Event-level ride progression (separate from unique-user funnel).
-- Each stage is measured in DISTINCT RIDE IDs, not user counts.
-- Verify reviews.ride_id exists in the source database.

WITH stages AS (
    SELECT 1 AS stage_order, 'Requested' AS stage,
           COUNT(DISTINCT ride_id) AS ride_count
    FROM ride_requests WHERE request_ts IS NOT NULL
    UNION ALL
    SELECT 2, 'Driver accepted', COUNT(DISTINCT ride_id)
    FROM ride_requests WHERE accept_ts IS NOT NULL
    UNION ALL
    SELECT 3, 'Completed', COUNT(DISTINCT ride_id)
    FROM ride_requests WHERE dropoff_ts IS NOT NULL
    UNION ALL
    SELECT 4, 'Approved payment', COUNT(DISTINCT r.ride_id)
    FROM ride_requests r
    JOIN transactions t ON t.ride_id = r.ride_id
    WHERE t.charge_status = 'Approved'
    UNION ALL
    SELECT 5, 'Reviewed', COUNT(DISTINCT r.ride_id)
    FROM ride_requests r
    JOIN reviews v ON v.ride_id = r.ride_id
)
SELECT stage_order, stage, ride_count,
       ROUND(100.0 * ride_count /
          NULLIF(FIRST_VALUE(ride_count) OVER (ORDER BY stage_order), 0), 2)
          AS pct_of_requested_rides,
       ROUND(100.0 * ride_count /
          NULLIF(LAG(ride_count) OVER (ORDER BY stage_order), 0), 2)
          AS pct_of_prior_ride_stage
FROM stages
ORDER BY stage_order;
