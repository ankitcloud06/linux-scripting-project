# linux-scripting-project
Linux system health monitoring using Bash scripting and Cron job

# 🖥️ Linux System Health Monitoring using Bash

## 📌 Project Overview

This project is a Linux System Health Monitoring tool developed using Bash scripting.

It automatically monitors CPU usage, RAM usage, and Disk usage. If any resource exceeds the defined threshold, it generates an alert message and stores the monitoring results in a log file.

The script is scheduled using Cron Job to execute automatically every Monday at 9:00 AM.

## 🎯 Project Objectives

- Monitor CPU utilization.
- Monitor RAM utilization.
- Monitor Disk utilization.
- Generate alerts when resource usage exceeds the threshold.
- Store system health reports in a log file.
- Automate monitoring using Cron Jobs.

## 🛠️ Technologies Used

- Linux (Ubuntu)
- Bash Shell Scripting
- Cron Job
- Linux Commands: `top`, `free`, `df`, `grep`, `awk`, `cut`, `tee`

## 📂 Project Structure

```text
linux-monitoring/
│
├── monitor.sh
│
└── logs/
    └── logs-collection.log
```

## ⚙️ Monitoring Thresholds

| Resource | Alert Threshold |
|---|---:|
| CPU Usage | Above 80% |
| RAM Usage | Above 80% |
| Disk Usage | Above 90% |

## 🚀 Installation and Execution

### Step 1: Clone the Repository

```bash
git clone <your-repository-url>
cd linux-monitoring
```

### Step 2: Create Log Directory

```bash
mkdir -p logs
```

### Step 3: Give Execute Permission

```bash
chmod +x monitor.sh
```

### Step 4: Run the Script

```bash
./monitor.sh
```

## ⏰ Cron Job Automation

The script is scheduled to execute automatically every Monday at 9:00 AM.

Open the Cron configuration:

```bash
crontab -e
```

Add this entry:

```bash
0 9 * * 1 /bin/bash /home/ubuntu/linux-monitoring/monitor.sh
```

Verify the Cron Job:

```bash
crontab -l
```

## 📊 Log Monitoring

All system health reports are stored in:

```text
logs/logs-collection.log
```

View logs:

```bash
cat logs/logs-collection.log
```

Search for alerts:

```bash
grep "ALERT" logs/logs-collection.log
```

View the latest logs:

```bash
tail -10 logs/logs-collection.log
```

## 📋 Sample Output

```text
2026-12-14 09:00:00 | CPU: 25% | RAM: 45% | DISK: 70% | OK: System is healthy.

2026-12-21 09:00:00 | CPU: 90% | RAM: 85% | DISK: 70% | ALERT: High resource usage detected!
```

## 💡 Key Learnings

- Linux system resource monitoring.
- Bash scripting and variables.
- Conditional statements (`if-else`).
- Text processing using `grep` and `awk`.
- Log file management.
- Cron Job scheduling and automation.

## 🔮 Future Enhancements

- Email notifications for critical alerts.
- AWS CloudWatch integration.
- Automatic log rotation.
- Monitoring multiple disk partitions.
- Real-time system monitoring.

## 👨‍💻 Author

**Ankit Goutam**

Linux | Bash Scripting | AWS | DevOps

---
