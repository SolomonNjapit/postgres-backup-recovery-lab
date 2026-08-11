# WAL Archiving Setup

## What WAL Is
Write-Ahead Logging (WAL) is PostgreSQL's mechanism for durability. Before any change is applied to the actual database files, it is first written to a WAL log. This ensures that if the server crashes mid-write, PostgreSQL can replay the WAL on restart and recover to a consistent state without losing committed transactions.

## Why WAL Archiving Is Needed
By default, PostgreSQL recycles WAL segments once they're no longer needed for crash recovery. WAL archiving copies each completed WAL segment to a separate location before it's recycled, preserving a continuous history of every change made to the database. Without archiving, you can only restore to the exact moment of your last full backup — with archiving, you retain the ability to replay changes made after that backup.

## How PITR Depends on WAL Archives
Point-in-Time Recovery (PITR) works by restoring a base backup and then replaying the archived WAL segments up to a specific target time. The base backup provides the starting snapshot, and the WAL archive provides the sequence of changes needed to move forward from that snapshot to any moment in time, up to and including just before a disaster (e.g. an accidental DELETE).

## What pg_basebackup Accomplishes
`pg_basebackup` takes a full, consistent physical copy of the running database cluster, including the current state of all tablespaces, plus the WAL segments generated during the backup itself. This becomes the foundation for PITR: it's the "starting point" that WAL replay is applied on top of.

## Configuration Applied
Added to `/etc/postgresql/16/main/postgresql.conf`:

wal_level = replica
archive_mode = on
archive_command = 'cp %p /home/solomon/backups/wal/%f'


## Evidence
- Confirmed live settings after restart:
  - `wal_level = replica`
  - `archive_mode = on`
- Base backup completed successfully: `46646/46646 kB (100%), 1/1 tablespace`
- Backup contents verified in `~/backups/base`:
  - `backup_manifest` (272,927 bytes)
  - `base.tar.gz` (6,308,628 bytes)
  - `pg_wal.tar.gz` (17,077 bytes)
