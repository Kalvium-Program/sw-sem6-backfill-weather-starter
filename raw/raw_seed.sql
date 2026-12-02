CREATE SCHEMA raw;

-- Every hourly rain reading we received. Each delivery is one batch for one date.
-- When NOAA corrects a date, it sends the COMPLETE date again as a new batch.
CREATE TABLE raw.rain_hourly (
    reading_id  text,
    observed_at text,        -- UTC
    prcp_mm     text,
    batch_id    integer
);

-- Batch 1: 2 March (New York date)
INSERT INTO raw.rain_hourly VALUES
 ('H-0201', '2026-03-02T13:00:00Z', '0.0', 1),
 ('H-0202', '2026-03-02T16:00:00Z', '1.2', 1),
 ('H-0203', '2026-03-02T19:00:00Z', '9.9', 1),
 ('H-0204', '2026-03-02T22:00:00Z', '0.4', 1);

-- Batch 2: 3 March
INSERT INTO raw.rain_hourly VALUES
 ('H-0301', '2026-03-03T13:00:00Z', '2.0', 2),
 ('H-0302', '2026-03-03T17:00:00Z', '0.5', 2),
 ('H-0303', '2026-03-03T21:00:00Z', '0.0', 2);
