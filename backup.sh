#!/bin/sh
# Daily ZealCom backup: database dump + uploaded files. Keeps 14 days.
set -e
cd /home/ubuntu/zealcom
mkdir -p backups
d=$(date +%F)
docker compose exec -T postgres pg_dump -U zealcom zealcom | gzip > backups/db-$d.sql.gz
tar -czf backups/data-$d.tar.gz -C volumes data config
find backups -type f -mtime +14 -delete
