# Day 07 – Linux File System Hierarchy & Scenario-Based Practice

## Part 1: Linux File System Hierarchy

The Linux filesystem starts at `/` (root). All files, directories, devices and mounted filesystems are organised under this single hierarchy.

### 1. Core Directories

| Directory | Purpose | What I observed | I would use this when... |
|---|---|---|---|
| `/` | Starting point of the entire Linux filesystem. | `bin`, `boot`, `dev`, `etc`, `home`, `proc`, `root`, `tmp`, `usr`, `var` | Exploring the overall filesystem structure. |
| `/home` | Contains home directories for regular users. | My user directory: `manav` | Accessing my personal files and projects. |
| `/root` | Home directory of the root administrator. | Access was denied without elevated privileges. | Accessing files belonging to the root user when authorised. |
| `/etc` | Stores system-wide configuration files. | `NetworkManager`, `OpenCL`, `PackageKit`, `adduser.conf`, `alsa` | Investigating or modifying system configurations. |
| `/var/log` | Contains system and application log files. | `syslog`, `auth.log`, `boot.log`, `dmesg`, `journal` | Troubleshooting system and application issues. |
| `/tmp` | Stores temporary files used by applications and processes. | `hsperfdata_root`, `jetty` temporary directory, systemd private directories | Investigating temporary application files and runtime data. |

### 2. Additional Directories

| Directory | Purpose | What I observed | I would use this when... |
|---|---|---|---|
| `/bin` | Contains essential command binaries. On my system, it is a symlink to `/usr/bin`. | `/bin -> usr/bin` | Running essential Linux commands. |
| `/usr/bin` | Contains many user-level executable programs. | Directory containing command binaries. | Finding installed commands and utilities. |
| `/opt` | Intended for optional or third-party software. | Empty on my system. | Installing or locating optional application software. |

### 3. Commands Practised

**Find the largest entries under `/var/log`:**

```bash
du -sh /var/log/* 2>/dev/null | sort -h | tail -5
```

- `du -sh`: Displays the size of each entry in human-readable format.
- `2>/dev/null`: Hides error messages.
- `sort -h`: Sorts sizes correctly using human-readable units.
- `tail -5`: Displays the five largest entries after sorting.

**Read the system hostname:**

```bash
cat /etc/hostname
```

Output:

```text
jatt-da-pc
```

**Inspect my home directory, including hidden files:**

```bash
ls -la ~
```

The `-a` option displays hidden files, while `-l` displays detailed information.

---

## Part 2: Scenario-Based Practice

### Scenario 1: Service Not Starting

**Problem:** A service named `myapp` fails to start after a server reboot.

**Troubleshooting commands:**

```bash
systemctl status myapp
```

Checks whether the service is active, inactive or failed.

```bash
sudo journalctl -u myapp -n 50 --no-pager
```

Displays the latest 50 log entries for the service to help identify errors.

```bash
systemctl is-enabled myapp
```

Checks whether the service is configured to start automatically during boot.

```bash
systemctl list-units --type=service --all
```

Lists service units, including inactive ones.

**What I learned:** Check service status first, inspect its logs for the failure reason, and verify its startup configuration.

### Scenario 2: High CPU Usage

**Problem:** An application server becomes slow and I need to identify the process consuming high CPU.

**Commands practised:**

```bash
top
```

Displays live system and process information. Processes can be sorted by CPU usage.

```bash
ps aux --sort=-%cpu | head -10
```

Displays the ten highest CPU entries from the process snapshot.

```bash
ps -p 5315 -o pid,ppid,%cpu,%mem,rss,stat,etime,comm
```

Displays detailed information about a specific process.

**Important observation:**

During my exercise, PID `8630` appeared at the top with 100% CPU usage. However, it was the `ps` command itself.

When I queried that PID again, the output contained only column headings because the short-lived `ps` process had already terminated.

PID `5315`, belonging to Brave, was still running and returned process information.

**What I learned:**
- `ps` provides a snapshot of running processes.
- `top` continuously refreshes process information.
- A PID belongs to a particular process instance and does not represent a permanent application.
- A short-lived command can appear in process output without being a persistent CPU bottleneck.

### Scenario 3: Finding Service Logs

**Problem:** A developer asks where to find logs for a systemd-managed service.

I used my Jenkins Snap service:

```text
snap.jenkins.jenkins.service
```

**Check service status:**

```bash
systemctl status snap.jenkins.jenkins.service --no-pager
```

My output showed:

```text
Active: active (running)
Main PID: 1831 (launch)
Memory: 670.7M
```

The service was running. Its process group also contained a Java process running Jenkins.

**Read the last 30 log entries:**

```bash
sudo journalctl -u snap.jenkins.jenkins.service -n 30 --no-pager
```

The logs contained messages such as:

```text
Completed initialization
Jenkins is fully up and running
```

**Follow logs in real time:**

```bash
sudo journalctl -u snap.jenkins.jenkins.service -f
```

The `-f` option follows new log entries as they arrive. Press `Ctrl + C` to stop.

**Filter logs by time:**

```bash
sudo journalctl -u snap.jenkins.jenkins.service --since "1 hour ago"
```

This returned `No entries` because the startup logs were older than the requested one-hour window.

I also tried:

```bash
sudo journalctl -u snap.jenkins.jenkins.service --since "2 hours ago"
```

**What I learned:**

- `journalctl` reads logs stored in the systemd journal.
- `-u` filters logs by service.
- `-n` limits the number of displayed entries.
- `-f` monitors logs continuously.
- `--since` filters entries by time.

### Scenario 4: File Permissions Issue

**Problem:** A script named `backup.sh` returns `Permission denied` when executed.

**Step 1: Create a test script**

```bash
mkdir -p ~/devops-lab/day07
cd ~/devops-lab/day07

echo '#!/bin/bash' > backup.sh
echo 'echo "Backup started"' >> backup.sh
```

**Step 2: Check its permissions**

```bash
ls -l backup.sh
```

Initial permissions:

```text
-rw-rw-r--
```

There was no execute (`x`) permission.

**Step 3: Try executing it**

```bash
./backup.sh
```

Output:

```text
bash: ./backup.sh: Permission denied
```

**Step 4: Add execute permission**

```bash
chmod +x backup.sh
```

**Step 5: Verify and execute again**

```bash
ls -l backup.sh
./backup.sh
```

Updated permissions:

```text
-rwxrwxr-x
```

Output:

```text
Backup started
```

**What I learned:**

- `r` means read, `w` means write and `x` means execute.
- `chmod +x` adds execute permission.
- `chmod u+x` adds execute permission only for the owner.
- `chmod 777` grants read, write and execute permissions to everyone and should not be used unnecessarily.

---

## Key Takeaways

1. Linux uses a hierarchical filesystem starting from `/`.
2. `/etc` contains configuration files, while `/var/log` is important for troubleshooting.
3. `systemctl` helps inspect service status, while `journalctl` helps investigate service logs.
4. `top` and `ps` help identify resource-intensive processes.
5. File permissions determine who can read, write or execute a file.
6. Troubleshooting should follow a logical sequence: inspect, identify the cause, apply a fix and verify the result.

**Day 07 completed – Linux File System Hierarchy & Scenario-Based Practice.**
