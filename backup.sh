#!/bin/bash
# backup.sh - makes a dated compressed backup of one team folder
# Run as: sudo ./backup.sh <team>

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi
team=$1

if [ ! -d /srv/$team ]; then
    echo "/srv/$team does not exist"
    exit 1
fi

file=/srv/backups/${team}_$(date +%F).tar.gz

if tar -czf $file /srv/$team; then
    echo "Backup saved to $file"
else
    echo "Backup of /srv/$team failed"
    exit 1
fi
