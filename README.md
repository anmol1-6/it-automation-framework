# IT DevOps Automation Framework

A collection of automation scripts to monitor and maintain IT systems automatically.

## Scripts

### 1. Log Monitor (Bash)
Scans log files and alerts on any ERROR entries.
```bash
./scripts/log_monitor.sh
```

### 2. File Cleanup (Bash)
Automatically deletes files older than 7 days from a target directory.
```bash
./scripts/file_cleanup.sh
```

### 3. Process Monitor (Bash)
Checks if a critical process is running and alerts if it is not.
```bash
./scripts/process_monitor.sh
```

### 4. API Health Checker (Python)
Pings external APIs and reports their status.
```bash
python3 scripts/api_health_check.py
```

## CI/CD
GitHub Actions automatically runs all checks on every push.

## Requirements
- Bash
- Python 3.12
- requests library: pip install requests
