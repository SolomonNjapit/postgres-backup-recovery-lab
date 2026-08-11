# Backup Verification

## Backup File
- **File name:** `bootcamp.dump`
- **Location:** `~/backups/bootcamp.dump`
- **Format:** Custom (`-Fc`), compressed with gzip

## Backup Details
- Archive created at: 2026-08-10 14:54:12 EAT
- Database dumped: `bootcamp`
- TOC Entries: 39
- PostgreSQL version: 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

## Verification Process
1. Created the backup using `pg_dump -Fc -f ~/backups/bootcamp.dump bootcamp`
2. Listed the backup's table of contents using `pg_restore --list ~/backups/bootcamp.dump | head` to confirm the archive was valid and readable
3. Created a fresh test database: `createdb bootcamp_check`
4. Restored the backup into the test database: `pg_restore -d bootcamp_check ~/backups/bootcamp.dump`
5. Compared row counts between the original and restored databases using:
```sql
   SELECT count(*) FROM students;
```

## Successful Restore Confirmation
| Database        | students row count |
|------------------|--------------------|
| bootcamp         | 3                  |
| bootcamp_check   | 3                  |

Row counts matched exactly between the original and restored database, confirming the backup was valid and the restore process completed successfully with no data loss.
