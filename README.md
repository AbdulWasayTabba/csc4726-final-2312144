# CSC 4726 Final Project: Mini Office Server

- Name: Abdul Wasay Tabba
- Registration number: 2312144
- Section: BSCS, Section C
- My N: 144

## setup.sh

This script builds the office. It makes the groups `sales144` and `hr144`, the users
`ali144`, `sara144`, `omar144` and `zara144`, and the folders `/srv/sales144`,
`/srv/hr144` and `/srv/backups`. Each team folder is `2770`, so only root and the team
can get in, and new files take the team's group. It is safe to run twice.

    sudo ./setup.sh 144

## backup.sh

This script makes a compressed backup of one team folder and saves it in
`/srv/backups` with today's date in the name. It stops with a message if no team is
given or the folder does not exist.

    sudo ./backup.sh sales144

## Cron lines

These are in root's crontab, and a copy is in `crontab.txt`:

    30 2 * * * /home/abdulwasaytabba/csc4726-final-2312144/backup.sh sales144
    30 2 * * * /home/abdulwasaytabba/csc4726-final-2312144/backup.sh hr144

`30 2 * * *` means minute 30 of hour 2, on every day of every month. So both teams are
backed up every night at 2:30 am.

## What I would do differently on a real office server

- Follow the 3-2-1 rule: 3 copies of the data, on 2 different kinds of storage, with
  1 copy off-site, such as cloud storage or a server in another building.
- Keep the backups on a separate disk, because `/srv/backups` is lost if this disk fails.
- Delete backups older than a set number of days so the disk does not fill up.
- Test a restore regularly and send an alert if a nightly backup fails.
