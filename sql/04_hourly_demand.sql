-- Metrocar | Distribution of ride requests by hour of day.
-- Source request timestamps may have an unspecified timezone.

SELECT
    EXTRACT(HOUR FROM request_ts)::int AS hour_of_day,
    COUNT(*) AS request_count
FROM ride_requests
WHERE request_ts IS NOT NULL
GROUP BY EXTRACT(HOUR FROM request_ts)::int
ORDER BY hour_of_day;
