#!/bin/bash
# Initialize a standby server via pg_basebackup with replication configured automatically (-R)
sudo -u postgres pg_basebackup -h 127.0.0.1 -U replicator -D ~/standby -R -P

# The -R flag automatically:
# - Creates a standby.signal file, marking this data directory as a standby
# - Writes primary_conninfo into postgresql.auto.conf, containing the
#   connection details (host, port, user, password) needed to reach the primary
# This means the standby is pre-configured to start streaming replication
# from the primary as soon as it is started, without manual recovery.conf setup.
