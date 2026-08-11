#!/bin/bash
# Create backup directory
mkdir -p ~/backups

# Perform a PostgreSQL custom-format backup
sudo -u postgres pg_dump -Fc -f ~/backups/bootcamp.dump bootcamp

# List the contents of the backup
sudo -u postgres pg_restore --list ~/backups/bootcamp.dump | head
