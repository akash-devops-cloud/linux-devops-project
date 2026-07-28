# Linux DevOps Automation Project

A Bash-based automation toolkit for Linux server monitoring, backup management, log analysis, and scheduled operations.

## Overview

This project contains Linux automation scripts developed using Bash scripting.

The project automates common DevOps operational tasks like:

- Server health monitoring
- Backup automation
- Log monitoring
- Scheduled job execution using Cron
- Configuration management


## Project Structure

```text
linux-devops-project/

├── scripts/
│   ├── system_health.sh
│   ├── backup.sh
│   ├── cleanup.sh
│   └── log_monitor.sh
│
├── config/
│   └── config.conf
│
├── cron/
│   └── cron_jobs.txt
│
├── logs/
│   ├── backup.log
│   └── system_health.log
│
├── reports/
│   └── error_report.txt
│
├── backup-data/
│   ├── app.conf
│   ├── database.sql
│   └── users.txt
│
└── README.md
```


## Scripts Explanation

### system_health.sh

Purpose:

Monitors Linux server health.

Checks:

- CPU usage
- Memory usage
- Disk usage
- System uptime

Example:

```bash
bash scripts/system_health.sh
```


### backup.sh

Purpose:

Automates backup operations.

Functions:

- Creates backup archives
- Stores backup files
- Generates backup logs

Example:

```bash
bash scripts/backup.sh
```


### cleanup.sh

Purpose:

Manages backup storage.

Functions:

- Removes old backup files
- Helps maintain disk space


### log_monitor.sh

Purpose:

Analyzes application logs.

Functions:

- Scans application logs
- Detects ERROR, FAILED, and CRITICAL messages
- Generates error reports

Example:

```bash
bash scripts/log_monitor.sh
```


## Configuration Management

Configuration values are maintained separately from scripts.

Configuration file:

```
config/config.conf
```

Benefits:

- Avoids hardcoded values
- Improves script reusability
- Makes maintenance easier


## Cron Automation

Scheduled automation jobs:

| Task | Schedule |
|---|---|
| Backup execution | Daily at 2 AM |
| Cleanup execution | Daily at 3 AM |
| System health monitoring | Every hour |
| Log monitoring | Every 10 minutes |


Cron configuration:

```
cron/cron_jobs.txt
```


## Logs and Reports

The project generates operational logs and reports.

Logs:

```
logs/
```

Examples:

- backup.log
- system_health.log


Reports:

```
reports/
```

Example:

- error_report.txt


## Technologies Used

- Linux
- Bash Shell Scripting
- Git
- Cron
- Systemd
- File permissions
- Log management


## Git Workflow

The project follows Git-based version control.

Practices implemented:

- Feature branch development
- Pull requests
- Code commits
- Remote repository management


## Future Enhancements

Planned improvements:

- CI/CD pipeline integration
- Docker containerization
- Cloud deployment
- Monitoring dashboard integration


## Author

Akash DevOps Learning Project
