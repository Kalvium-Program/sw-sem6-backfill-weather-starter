-- NOAA re-issues the COMPLETE 2 March slice. Reading H-0203 (9.9 mm) was a stuck gauge
-- and is removed. H-0202 is corrected from 1.2 to 1.4 mm.
INSERT INTO raw.rain_hourly VALUES
 ('H-0201', '2026-03-02T13:00:00Z', '0.0', 4),
 ('H-0202', '2026-03-02T16:00:00Z', '1.4', 4),
 ('H-0204', '2026-03-02T22:00:00Z', '0.4', 4);
