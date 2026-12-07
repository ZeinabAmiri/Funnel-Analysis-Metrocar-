-- Metrocar | Seven-stage reach comparison, original coursework framing.
--
-- IMPORTANT: Stage 1 is unique DOWNLOAD KEYS, while the remaining stages are
-- unique USERS. This is a mixed-grain comparison, NOT a fully linked cohort.
-- The levels may not be truly nested. Review schema and identity mappings
-- before reporting strict step-to-step conversion probabilities.
--
-- Assumes reviews.ride_id links reviews to rides (verify against source schema).

WITH stages AS (
    SELECT 1 AS stage_order, 'App downloads' AS stage,
           'download keys' AS counting_unit,
           COUNT(DISTINCT app_download_key) AS stage_count
    FROM app_downloads
    UNION ALL
    SELECT 2, 'Signups', 'users', COUNT(DISTINCT user_id)
    FROM signups
    UNION ALL
    SELECT 3, 'Users requesting rides', 'users', COUNT(DISTINCT user_id)
    FROM ride_requests WHERE request_ts IS NOT NULL
    UNION ALL
    SELECT 4, 'Users with driver acceptance', 'users', COUNT(DISTINCT user_id)
    FROM ride_requests WHERE accept_ts IS NOT NULL
    UNION ALL
    SELECT 5, 'Users with completed rides', 'users', COUNT(DISTINCT user_id)
    FROM ride_requests WHERE dropoff_ts IS NOT NULL
    UNION ALL
    SELECT 6, 'Users with approved payments', 'users',
           COUNT(DISTINCT r.user_id)
    FROM ride_requests r
    JOIN transactions t ON t.ride_id = r.ride_id
    WHERE t.charge_status = 'Approved'
    UNION ALL
    SELECT 7, 'Users with ride reviews', 'users', COUNT(DISTINCT r.user_id)
    FROM ride_requests r
    JOIN reviews v ON v.ride_id = r.ride_id
)
SELECT stage_order,
       stage,
       counting_unit,
       stage_count,
       ROUND(100.0 * stage_count /
           NULLIF(FIRST_VALUE(stage_count) OVER (ORDER BY stage_order), 0), 2)
           AS pct_of_download_count,
       ROUND(100.0 * stage_count /
           NULLIF(LAG(stage_count) OVER (ORDER BY stage_order), 0), 2)
           AS pct_of_previous_stage
FROM stages
ORDER BY stage_order;

-- Unlike the original SQL saved in Word, LAG explicitly orders by stage_order,
-- not the stage's alphabetic label.
