# Point-in-Time Recovery (PITR) Steps

## 1. Stop PostgreSQL
```bash
sudo systemctl stop postgresql
```

## 2. Restore the Base Backup
The live data directory was moved aside for safety, and a fresh directory was populated from the base backup taken in Part B.

```bash
sudo mv /var/lib/postgresql/16/main /var/lib/postgresql/16/main_original
sudo mkdir /var/lib/postgresql/16/main
sudo chown postgres:postgres /var/lib/postgresql/16/main
sudo chmod 700 /var/lib/postgresql/16/main
sudo tar -xzf ~/backups/base/base.tar.gz -C /var/lib/postgresql/16/main
sudo mkdir -p /var/lib/postgresql/16/main/pg_wal
sudo tar -xzf ~/backups/base/pg_wal.tar.gz -C /var/lib/postgresql/16/main/pg_wal
sudo chown -R postgres:postgres /var/lib/postgresql/16/main
```

## 3. Configure Restore Command and Recovery Target Time
Created `recovery.signal` to trigger recovery mode, and appended recovery settings to `postgresql.auto.conf`:

```bash
sudo -u postgres touch /var/lib/postgresql/16/main/recovery.signal
```

restore_command = 'cp /home/solomon/backups/wal/%f %p'
recovery_target_time = '2026-08-10 15:10:35.390428+03'


This timestamp was captured in Part C, immediately before the `DELETE FROM students;` statement was executed — recovering to this point restores all data as it existed right before the disaster.

## 4. Restart PostgreSQL
```bash
sudo systemctl start postgresql
```

PostgreSQL log confirmed the recovery process:

starting point-in-time recovery to 2026-08-10 15:10:35.390428+03
starting backup recovery with redo LSN 0/4000028, checkpoint LSN 0/4000060, on timeline ID 1
completed backup recovery with redo LSN 0/4000028 and end LSN 0/4000100
consistent recovery state reached at 0/4000100
recovery stopping before commit of transaction 803, time 2026-08-10 15:11:46.691832+03
pausing at the end of recovery


## 5. Promote Out of Recovery
Since the target was reached with `recovery_target_action` defaulting to pause, the server needed to be explicitly resumed:

```sql
SELECT pg_wal_replay_resume();
```

Confirmed promotion:
```sql
SELECT pg_is_in_recovery();
-- f
```

## 6. Verify Data Recovery
```sql
SELECT count(*) FROM students;
-- 3
```

The `students` table, which had 0 rows immediately after the simulated disaster, was successfully restored to its pre-disaster state of 3 rows.
