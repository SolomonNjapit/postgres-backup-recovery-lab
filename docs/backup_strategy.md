# Backup Strategy

## Logical Backups
Logical backups (via `pg_dump`) export the database as a set of SQL statements or a portable archive format that recreates the schema and data. In this lab, `pg_dump -Fc` was used to produce a custom-format, compressed archive of the `bootcamp` database. Logical backups are portable across PostgreSQL versions and platforms, and allow selective restoration of individual tables or objects using `pg_restore`.

## Backup Verification
A backup is only useful if it can actually be restored. In this lab, verification was performed by:
1. Listing the archive's table of contents with `pg_restore --list` to confirm it was readable and well-formed.
2. Restoring the backup into a separate test database (`bootcamp_check`).
3. Comparing row counts between the original and restored databases to confirm no data was lost or corrupted.

This same restore-and-compare process should be repeated regularly in production, not just after the backup is first created, since an unverified backup provides false confidence.

## Backup Frequency Recommendations
- **Logical backups (pg_dump):** Daily, during low-traffic periods, retained for at least 7–14 days.
- **Base backups (pg_basebackup):** Weekly, to keep WAL replay chains for PITR from becoming excessively long.
- **WAL archiving:** Continuous (always on), since this is what enables recovery to any point in time between base backups.

Frequency should scale with how much data loss the business can tolerate (Recovery Point Objective, RPO). A system where losing even a few minutes of data is unacceptable needs continuous WAL archiving rather than relying on periodic dumps alone.

## Off-Site Backup Recommendations
Backups stored only on the same server as the live database are vulnerable to the same disk failure, ransomware, or accidental deletion that could affect the primary data. Recommended practices:
- Copy backups to a separate physical location or cloud object storage (e.g. AWS S3, Google Cloud Storage) on a schedule.
- Encrypt backups at rest, especially when stored off-site.
- Test off-site restores periodically, not just on-site ones, since network or access issues during a real disaster could otherwise go unnoticed until it's too late.
