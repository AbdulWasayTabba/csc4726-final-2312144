# CSC 4726 Final Project: Mini Office Server

Name: Abdul Wasay Tabba  
Reg no: 2312144  
Section: BSCS, Section C  
My N: 144

## setup.sh

I run it like this:

    sudo ./setup.sh 144

It sets up the whole office in one go. First it makes two groups, sales144 and hr144.
Then it adds ali144 and sara144 to sales, and omar144 and zara144 to HR. Each team gets
its own folder in /srv, and only that team (and root) can open it, so omar cannot look
inside the sales folder. It also makes /srv/backups, which only root can open. If I run
it again nothing breaks, because it checks whether a group or user is already there.

## backup.sh

    sudo ./backup.sh sales144

This one takes a team name and packs that team's folder into a .tar.gz file in
/srv/backups. The date is in the file name, so I can tell which day each backup is from.
If I forget the team name, or type a folder that is not there, it tells me and stops.

## Cron

These two lines are in root's crontab (I also saved them in crontab.txt):

    30 2 * * * /home/abdulwasaytabba/csc4726-final-2312144/backup.sh sales144
    30 2 * * * /home/abdulwasaytabba/csc4726-final-2312144/backup.sh hr144

30 is the minute and 2 is the hour. The three stars mean every day, every month and any
day of the week. So both folders get backed up every night at 2:30 am.

## On a real office server

Right now the backups sit on the same machine as the files, so if the disk dies I lose
both. In a real office I would follow the 3-2-1 rule: keep 3 copies, on 2 different
kinds of storage, with 1 of them somewhere outside the office. I would also delete very
old backups so the disk does not fill up, and try a restore now and then to make sure
the backups actually work.
