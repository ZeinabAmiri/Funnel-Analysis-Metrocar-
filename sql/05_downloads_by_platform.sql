-- Metrocar | Platform mix of app downloads.
-- In the original Word file, this grouping was incorrectly described as
-- "ride requests by platform". app_downloads measures downloads, not rides.

SELECT
    platform,
    COUNT(DISTINCT app_download_key) AS downloads
FROM app_downloads
GROUP BY platform
ORDER BY downloads DESC;
