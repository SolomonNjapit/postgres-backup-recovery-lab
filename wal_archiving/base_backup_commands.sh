#!/bin/bash
# Create WAL archive directory
mkdir -p ~/backups/wal

# Restart PostgreSQL to apply WAL config changes
sudo systemctl restart postgresql

# Take a base backup (tar format, compressed, includes WAL streaming)
sudo -u postgres pg_basebackup -D ~/backups/base -Ft -z -Xs -P
