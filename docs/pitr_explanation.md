# Point-in-Time Recovery (PITR) Explanation

## What PITR Is
Point-in-Time Recovery is the process of restoring a PostgreSQL database to its exact state at a specific moment in the past, rather than only to the moment of the last full backup. It works by combining a base backup with the WAL archive: the base backup provides a starting snapshot, and the WAL segments are replayed forward until the target time is reached.

## When Organizations Use PITR
- **Accidental data loss:** A user or application error deletes or overwrites important data (as simulated in this lab with `DELETE FROM students;`).
- **Malicious activity:** Data is deliberately corrupted or destroyed, and administrators need to recover to a point before the incident.
- **Bad deployments:** A migration or schema change causes data corruption, and rolling back application code alone isn't enough to fix already-corrupted data.
- **Compliance and auditing:** Some regulations require the ability to reconstruct historical database states.

## Advantages Compared to Restoring Only From Backups
Restoring from a backup alone only ever returns the database to the exact moment that backup was taken — any data created or changed after that point is lost, even if the backup was taken just hours before the incident. PITR removes this limitation:
- It allows recovery to any point between backups, not just the backup time itself.
- It minimizes data loss because only the changes made *after* the target time (e.g. the erroneous transaction) are lost, not everything since the last backup.
- It reduces how frequently full backups are strictly necessary, since WAL archiving fills the gaps between them.

In this lab, PITR allowed the `students` table to be restored to its state immediately before an accidental `DELETE`, recovering all 3 rows with zero loss of data that existed before the incident.
