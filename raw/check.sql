SELECT obs_date, count(*) AS readings, sum(prcp_mm) AS rain_mm,
       string_agg(reading_id, ' ' ORDER BY reading_id) AS readings_kept
FROM analytics.fct_rain_hourly
GROUP BY obs_date
ORDER BY obs_date;
