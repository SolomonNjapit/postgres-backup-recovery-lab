# PostgreSQL Backup, Recovery & Replication Lab

## Project Overview
This repository documents a hands-on PostgreSQL disaster-recovery and high-availability exercise, performed against a bootcamp database running in WSL2/Ubuntu. It covers logical backups, WAL archiving, Point-in-Time Recovery (PITR), and streaming replication.

## Objectives
- Create and verify a logical backup using pg_dump / pg_restore
- Configure WAL archiving and take a physical base backup with pg_basebackup
- Simulate a real data-loss incident and recover from it using PITR
- Configure a streaming replication standby server
- Monitor replication health and lag

## Repository Structure
postgres-backup-recovery-lab/
- backups/ - Logical backup, restore, and verification
- wal_archiving/ - WAL config and base backup setup
- recovery/ - Disaster simulation and PITR steps/verification
- replication/ - Replication role, standby setup, and monitoring
- docs/ - Written explanations and reflection
- README.md

## Backup Workflow
1. backups/backup_commands.sh creates a pg_dump -Fc custom-format backup of bootcamp and lists its contents.
2. backups/restore_commands.sh restores that backup into a fresh test database (bootcamp_check).
3. backups/backup_verification.md documents the process and confirms row counts matched exactly between the original and restored databases.

## Recovery Workflow (PITR)
1. wal_archiving/ enables WAL archiving on the primary and takes a full base backup with pg_basebackup.
2. recovery/disaster_simulation.sql captures a timestamp and then deletes all rows from students, simulating an accidental data-loss incident.
3. recovery/recovery_steps.md documents stopping PostgreSQL, restoring the base backup, configuring restore_command and recovery_target_time, and restarting the server to replay WAL up to the captured timestamp.
4. recovery/recovery_verification.md confirms the students table was restored from 0 rows back to its original 3 rows.

## Replication Workflow
1. replication/replication_setup.sql creates a dedicated replicator role with the REPLICATION privilege.
2. replication/pg_hba.conf.sample grants that role permission to connect for replication.
3. replication/standby_setup.sh uses pg_basebackup -R to build a standby data directory, automatically generating standby.signal and primary_conninfo.
4. replication/replication_monitoring.sql queries pg_stat_replication to check standby connection state and lag. In this lab run, the standby base backup and configuration completed successfully, but starting its PostgreSQL process locally in WSL2 hit a data-directory path conflict that was documented rather than fully resolved. See docs/reflection.md for details.

## Documentation
- docs/backup_strategy.md - backup types, verification, and frequency recommendations
- docs/pitr_explanation.md - what PITR is and why it matters
- docs/replication_analysis.md - backups vs. replication, and availability benefits
- docs/reflection.md - lessons learned from the lab
