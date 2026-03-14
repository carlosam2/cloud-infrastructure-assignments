# Log Rotation and cron job

This directory contains a Bash script and Cron configuration to automate log management for the application located at `/var/log/application.log`.

## Prerequisites

- Script must be run with **sudo**

### Manual Execution
```bash
sudo ./log_rotation.sh
```

### Cron
To install the daily midnight rotation task:
```bash
crontab log_rotation.cron
```

## Retention Logic

- **Active**: `/var/log/application.log` is rotated daily.
- **Retain**: Compressed logs (`.gz`) are kept in `/var/log/` for **5 days**.
- **Archive**: Logs older than 5 days are moved to `/var/log/archive/`.

## Files

- `log_rotation.sh`: The main rotation script.
- `log_rotation.cron`: Cron configuration template.
