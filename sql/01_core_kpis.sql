-- Metrocar | Core operational KPIs (PostgreSQL)
-- Different counts have different grains: downloads, users, ride events.
-- Validate this against the original DB schema before use.

SELECT 'app_downloads' AS metric, COUNT(*) AS result FROM app_downloads
UNION ALL
SELECT 'signed_up_users', COUNT(DISTINCT user_id) FROM signups
UNION ALL
SELECT 'ride_requests', COUNT(*) FROM ride_requests
UNION ALL
SELECT 'unique_ride_requesters', COUNT(DISTINCT user_id) FROM ride_requests
UNION ALL
SELECT 'driver_accepted_ride_requests', COUNT(*) FROM ride_requests
WHERE accept_ts IS NOT NULL
UNION ALL
SELECT 'completed_rides', COUNT(*) FROM ride_requests
WHERE dropoff_ts IS NOT NULL
UNION ALL
SELECT 'approved_payment_rides', COUNT(DISTINCT r.ride_id)
FROM ride_requests r
JOIN transactions t ON t.ride_id = r.ride_id
WHERE t.charge_status = 'Approved';

-- Revenue from approved charges. If multiple approved transactions can be
-- recorded for one ride, review duplicate/payment-retry handling before use.
SELECT
    COUNT(DISTINCT r.ride_id) AS paid_rides,
    SUM(t.purchase_amount_usd) AS approved_revenue_usd
FROM ride_requests r
JOIN transactions t ON t.ride_id = r.ride_id
WHERE t.charge_status = 'Approved';

-- Mean ride duration (only rides with both pickup and dropoff timestamps).
SELECT
    ROUND(AVG(EXTRACT(EPOCH FROM (dropoff_ts - pickup_ts)) / 60)::numeric, 2)
        AS mean_ride_duration_minutes
FROM ride_requests
WHERE pickup_ts IS NOT NULL
  AND dropoff_ts IS NOT NULL
  AND dropoff_ts >= pickup_ts;
