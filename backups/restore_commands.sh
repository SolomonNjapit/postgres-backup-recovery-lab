#!/bin/bash
# Create a test database
sudo -u postgres createdb bootcamp_check

# Restore the backup into it
sudo -u postgres pg_restore -d bootcamp_check ~/backups/bootcamp.dump
