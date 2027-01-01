#!/bin/bash
# setup.sh - creates the two teams, their users and their folders
# Run as: sudo ./setup.sh <N>

if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi
N=$1

# groups
for group in sales$N hr$N; do
    if getent group $group > /dev/null; then
        echo "Group $group already exists"
    else
        groupadd $group
    fi
done

# sales users
for user in ali$N sara$N; do
    if id $user > /dev/null 2>&1; then
        echo "User $user already exists"
    else
        useradd -m $user
    fi
    usermod -aG sales$N $user
done

# hr users
for user in omar$N zara$N; do
    if id $user > /dev/null 2>&1; then
        echo "User $user already exists"
    else
        useradd -m $user
    fi
    usermod -aG hr$N $user
done

# team folders: owner root, team has full access, others none,
# the 2 (setgid) makes new files take the team's group
for group in sales$N hr$N; do
    mkdir -p /srv/$group
    chown root:$group /srv/$group
    chmod 2770 /srv/$group
done

# backup folder: only root
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
