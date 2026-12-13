# Day 19 – Shell Scripting Project: Log Rotation, Backup & Crontab

## Objective

Build a Linux maintenance automation workflow using Bash scripting. The project covers:

1. Log rotation and compression.
2. Automated server backups.
3. Scheduling tasks using cron.
4. Combining maintenance tasks into one script.
5. Logging execution output and errors.

All practical exercises were performed locally on Ubuntu Linux.

---

## Task 1 – Log Rotation Script

**File:** `log_rotate.sh`

### Objective
Create a script that:
- Compresses `.log` files older than 7 days.
- Deletes compressed `.gz` files older than 30 days.
- Reports the number of files compressed and deleted.

### Important commands and concepts

- `find`: Searches for files matching specific conditions.
- `-type f`: Selects regular files.
- `-name`: Matches filenames.
- `-mtime +7`: Finds files older than the specified number of whole 24-hour periods, subject to find's age rounding.
- `-print0`: Separates filenames using null characters, making it safer for filenames containing spaces.
- `gzip`: Compresses log files.
- `rm`: Removes files.
- `IFS= read -r -d ''`: Reads null-delimited filenames safely.
- `((compressed += 1))`: Increments a counter.
- `set -euo pipefail`: Enables stricter error handling.

### Testing performed

**Test 1 – No argument**

```bash
./log_rotate.sh
```

Output:
```text
Usage: ./log_rotate.sh <log_directory>
```

**Test 2 – Nonexistent directory**

```bash
./log_rotate.sh tmp/temp
```

Output:
```text
Error: Directory does not exist: tmp/temp
```

**Test 3 – Compress old logs**

Created:
- `old-app.log` – 10 days old.
- `recent-app.log` – 3 days old.

After execution:
```text
Log rotation completed.
Files compressed: 1
Files deleted: 0
```

The old log was compressed into `old-app.log.gz`, while the recent log remained untouched.

**Test 4 – Delete old compressed logs**

Created:
- `old-archive.log.gz` – 40 days old.
- `recent-archive.log.gz` – 10 days old.

After execution:
```text
Log rotation completed.
Files compressed: 0
Files deleted: 1
```

The old archive was deleted, while the recent archive remained.

---

## Task 2 – Server Backup Script

**File:** `backup.sh`

### Objective

Create a backup script that:
- Accepts a source directory and destination directory.
- Creates the destination if it does not exist.
- Generates a timestamped archive.
- Compresses the source using tar and gzip.
- Verifies the archive.
- Displays its size.
- Removes backups older than 14 days.

### Important commands and concepts

**Create a destination directory:**
```bash
mkdir -p "$BACKUP_DIR"
```

**Generate a timestamp:**
```bash
TIMESTAMP=$(date +%Y-%m-%d_%H%M%S)
```

**Create a compressed archive:**
```bash
tar -czf "$ARCHIVE" -C "$SOURCE_DIR" .
```

- `-c`: Create an archive.
- `-z`: Compress using gzip.
- `-f`: Specify the archive filename.
- `-C`: Change to the source directory before archiving.

**Verify the archive:**
```bash
tar -tzf "$ARCHIVE" > /dev/null
```

**Display archive size:**
```bash
du -h "$ARCHIVE"
```

**Clean up old backups:**
```bash
find "$BACKUP_DIR" -type f -name "backup-*.tar.gz" -mtime +14 -print -delete
```

### Testing performed

Tested invalid arguments and nonexistent source directories.

Created a sample application directory:

```text
/tmp/myapp/
├── config/
│   └── app.conf
├── index.html
└── logs/
    └── app.log
```

Generated timestamped backups, including:

```text
backup-2026-12-13_225930.tar.gz
backup-2026-12-13_230154.tar.gz
backup-2026-12-13_230431.tar.gz
backup-2026-12-13_234559.tar.gz
```

Verification output:
```text
Backup archive created successfully.
Backup verification successful.
Archive size: 4.0K
```

The archive contained the expected application files and directories.

Also created a 20-day-old test backup. The cleanup command successfully deleted it while preserving recent backups.

---

## Task 3 – Cron Scheduling

### Understanding cron

- **Cron:** A background service (daemon) that executes scheduled jobs.
- **Crontab:** A user's configuration file containing scheduled jobs.

Checked the current user's scheduled jobs:

```bash
crontab -l
```

Initially, no crontab existed.

Checked the cron service:

```bash
systemctl status cron
```

The service was enabled and active (running).

### Cron syntax

```text
minute hour day-of-month month day-of-week command
```

Examples:

**Daily at 2 AM:**
```bash
0 2 * * * command
```

**Every Sunday at 3 AM:**
```bash
0 3 * * 0 command
```

**Every five minutes:**
```bash
*/5 * * * * command
```

### Practical cron experiment

Created `cron_test.sh`:

```bash
#!/bin/bash
echo "Cron executed at: $(date)" >> /tmp/cron-test.log
```

Scheduled it to execute every minute:

```bash
* * * * * /home/manav/devops/90DaysOfDevOpsforManav/2026/day-19/cron_test.sh
```

Observed actual output:

```text
Cron executed at: Sun Dec 13 11:24:01 PM IST 2026
Cron executed at: Sun Dec 13 11:25:01 PM IST 2026
Cron executed at: Sun Dec 13 11:26:01 PM IST 2026
Cron executed at: Sun Dec 13 11:27:01 PM IST 2026
Cron executed at: Sun Dec 13 11:28:01 PM IST 2026
```

This confirmed that cron was executing the script automatically.

The temporary test job was subsequently removed.

---

## Task 4 – Scheduled Maintenance Script

**File:** `maintenance.sh`

### Objective

Combine log rotation and backup into a single maintenance script.

The script:
1. Starts maintenance.
2. Executes log rotation.
3. Executes the backup script.
4. Captures standard output and standard error.
5. Records the completion time.

### Important redirection concept

```bash
>> "$LOG_FILE" 2>&1
```

- `>>`: Appends standard output to a file.
- `2>`: Redirects standard error.
- `&1`: Sends standard error to the same destination as standard output.

The order matters: stdout is redirected first, then stderr is sent to that destination.

### Testing

For safe local testing, the log destination was:

```bash
LOG_FILE="/tmp/maintenance.log"
```

The maintenance script was executed successfully.

Actual output:

```text
==================================
Maintenance started at: Sun Dec 13 11:45:59 PM IST 2026
Running log rotation...
Starting log rotation for: /tmp/devops-logs
Log rotation completed.
Files compressed: 0
Files deleted: 0
Running backup...
Starting backup...
Backup archive created successfully.
Backup verification successful.
Archive name: backup-2026-12-13_234559.tar.gz
Archive size: 4.0K
Cleaning up backups older than 14 days...
Backup process completed.
Maintenance completed at: Sun Dec 13 11:45:59 PM IST 2026
```

Verified the backup directory:

```bash
ls -lh /tmp/myapp-backups/
```

The latest archive was present:

```text
-rw-rw-r-- 1 manav manav 286 Dec 13 23:45 backup-2026-12-13_234559.tar.gz
```

The `ls` output shows the file's actual size as 286 bytes. The `du -h` command reported 4.0K because it displays allocated disk space.

---

## Task 5 – Daily Maintenance Scheduling

Configured the maintenance script to run daily at 1 AM.

Cron entry:

```bash
0 1 * * * /home/manav/devops/90DaysOfDevOpsforManav/2026/day-19/maintenance.sh
```

Verified using:

```bash
crontab -l
```

Actual installed entry:

```text
0 1 * * * /home/manav/devops/90DaysOfDevOpsforManav/2026/day-19/maintenance.sh
```

This schedule is active and will execute according to the system's cron timezone.

---

## Important Learnings

1. How to automate log rotation using `find` and `gzip`.
2. How to create compressed backups using `tar`.
3. How to verify backup archives before relying on them.
4. How to remove old backup files automatically.
5. How cron and crontab work.
6. How to schedule scripts using cron expressions.
7. How stdout and stderr redirection works.
8. Why absolute paths are important in cron jobs.
9. How `set -euo pipefail` improves script error handling.
10. How to test maintenance automation safely using temporary directories.

## Production Improvements Still Needed

- The original requirement specified `/var/log/maintenance.log`. Testing currently uses `/tmp/maintenance.log`; the production path and its permissions still need to be configured.
- The current maintenance log timestamps the start and completion, not every individual output line.
- The cron schedule is installed. It should be monitored and tested after its next scheduled execution.
- Production backups should use a persistent backup destination rather than temporary storage.

## Conclusion

Day 19 provided practical experience in Linux system administration and Bash automation. I built and tested individual scripts for log rotation and backup, combined them into a maintenance workflow, and configured cron to execute that workflow automatically every day.

**The main takeaway:** Automation is not just about writing scripts. It is also about validating outputs, handling failures, verifying backups, and scheduling jobs reliably.
