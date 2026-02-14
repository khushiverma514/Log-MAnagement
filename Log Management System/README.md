# Bash Script for Automated Log Rotation

## Features
- Compress logs older than 7 days
- Delete archives older than 30 days
- Disk usage alert if above 80%
- Cron automation example included

## Usage

chmod +x log_rotate.sh
./log_rotate.sh

## Cron Setup

crontab -e
Add the line from cron_example.txt

## Structure

logs/
archive/
log_rotate.sh
config.conf
cron_example.txt
README.md
