# Replication Analysis

## Why Replication Is Important
Streaming replication keeps a continuously updated copy of the database on a separate server (a standby). If the primary server fails — due to hardware failure, corruption, or an outage — the standby can be promoted to take over with minimal downtime. Replication also allows read-heavy workloads (reports, analytics) to be offloaded to a standby, reducing load on the primary.

## Difference Between Backups and Replication
| | Backups | Replication |
|---|---|---|
| Purpose | Point-in-time snapshots for recovery | Continuous, near-real-time copy for availability |
| Recovery speed | Slower — requires restore + WAL replay | Fast — standby can be promoted almost immediately |
| Protects against | Data loss, corruption, accidental deletes | Server/hardware failure, downtime |
| Storage | Static files (dumps, base backups, WAL archives) | A live, running database instance |

Backups and replication are complementary, not interchangeable. Replication does not protect against accidental `DELETE` or `DROP` statements, since those changes are replicated to the standby too — that's what backups and PITR are for. Backups, on the other hand, can't provide the near-instant failover that replication offers.

## Benefits of Streaming Replication
- **High availability:** A standby can be promoted to primary quickly if the primary fails, minimizing downtime.
- **Read scaling:** Standbys can serve read-only queries, spreading load across multiple servers.
- **Disaster recovery:** A standby in a different physical location protects against site-level failures (power outage, fire, etc.).
- **Zero/minimal data loss:** With synchronous replication, transactions aren't considered committed until confirmed on the standby, preventing data loss on failover (at the cost of some write latency).

## Scenarios Where Replication Improves Availability
- An e-commerce platform experiencing a hardware failure on its primary database server during peak shopping hours — a standby can be promoted within seconds to keep the site online.
- A reporting dashboard that runs expensive analytical queries — routing those queries to a standby prevents them from slowing down the primary, which handles live transactions.
- A multi-region application serving users globally — regional standbys can reduce read latency for users far from the primary's location.
- Planned maintenance on the primary (e.g. OS patching) — traffic can be temporarily shifted to a standby to avoid downtime.
