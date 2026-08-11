-- Disaster Simulation
-- Captures the timestamp immediately before deletion for use as the PITR recovery target.

SELECT now();
-- Timestamp captured: 2026-08-10 15:10:35.390428+03

DELETE FROM students;
-- Result: DELETE 3 (3 records deleted)

-- Verification after deletion
SELECT count(*) FROM students;
-- Result: 0
