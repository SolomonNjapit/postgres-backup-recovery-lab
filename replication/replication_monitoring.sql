-- Monitor replication health and lag from the primary server
SELECT application_name,
       state,
       pg_wal_lsn_diff(sent_lsn, replay_lsn) AS lag_bytes
FROM pg_stat_replication;

-- Observed result at time of check:
-- application_name | state | lag_bytes
-- -------------------+-------+-----------
-- (0 rows)
--
-- No standby was actively connected at the time of this query. The standby
-- base backup (Part E) completed successfully via pg_basebackup -R, and
-- standby.signal plus primary_conninfo were correctly generated. However,
-- starting the standby's postgres process in this local WSL2 environment
-- hit a data_directory path conflict inherited from the primary's copied
-- postgresql.conf, which was not resolved within the scope of this lab run.
