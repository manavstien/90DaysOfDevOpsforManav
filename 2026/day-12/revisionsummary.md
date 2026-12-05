# Day 12 – Breather & Revision (Days 01–11)

## Objective

Revise the Linux fundamentals learned during Days 01–11, practise important commands, verify previous work, and identify areas for improvement.

---

## 1. Mindset & Learning Plan

- Continue building practical Linux and DevOps skills.
- Focus on understanding commands rather than memorising them.
- Gradually move towards solving real-world problems independently.
- Practise consistently and document daily progress.

**Personal reflection:** I want to become more confident in applying Linux commands without depending on step-by-step instructions.

## 2. Processes & Services Revision

### Process inspection

Command used:

```bash
ps -eo pid,ppid,comm,%cpu,%mem --sort=-%cpu | head
```

Observations:

- `PID` identifies a process.
- `PPID` identifies its parent process.
- `%CPU` shows CPU utilisation.
- `%MEM` shows memory utilisation.
- `--sort=-%cpu` sorts processes by CPU usage in descending order.
- `head` displays the first 10 lines by default.

### Understanding systemd

Verified the main systemd process:

```bash
ps -p 1 -o pid,ppid,comm,args
```

Output:

```text
PID  PPID  COMMAND
1    0     systemd
```

Verified the user-level systemd process:

```bash
ps -p 8919 -o pid,ppid,comm,args
```

Output:

```text
PID   PPID  COMMAND
8919  1     systemd --user
```

**Key learning:** The main systemd process has PID 1. A user-level systemd instance is a separate process with its own PID.

### Nginx service health

Command used:

```bash
sudo systemctl status nginx --no-pager
```

Observations:

- Service state: `active (running)`
- Service startup: `enabled`
- Main PID: 4245
- Nginx had one master process and two worker processes.

**Key learning:**
- `active (running)` means the service is currently running.
- `enabled` means the service is configured to start automatically during boot.

Useful troubleshooting commands:

```bash
sudo systemctl status nginx
ps aux | grep nginx
sudo journalctl -u nginx -n 20 --no-pager
```

## 3. File Skills Revision

### A. Appending content

Command:

```bash
echo "Day 12 revision practice" >> notes.txt
```

Verified using:

```bash
tail -n 3 notes.txt
```

**Learning:** `>>` appends content without overwriting existing data. In contrast, `>` overwrites the file's contents.

### B. Copying files

Command:

```bash
cp notes.txt notes-backup.txt
```

Verified using:

```bash
ls -l notes.txt notes-backup.txt
```

Observations:

- Both files had the same size: 177 bytes.
- Both had owner `ubuntu` and group `ubuntu`.
- Both had permissions `640`.

**Learning:** `cp` creates a copy of the source file.

### C. Changing permissions

Command:

```bash
chmod 750 script.sh
```

Verified using:

```bash
ls -l script.sh
```

Output:

```text
-rwxr-x--- 1 ubuntu ubuntu 33 script.sh
```

Permission breakdown:

| Permission | Value | Meaning |
|---|---:|---|
| Owner | 7 | Read, write, execute |
| Group | 5 | Read, execute |
| Others | 0 | No permissions |

**Learning:** Numeric permissions are calculated using read = 4, write = 2, and execute = 1.

Always apply the minimum permissions required by the task.

## 4. User & Group Sanity Check

Verified previously created users:

```bash
id tokyo
id berlin
id nairobi
id professor
```

Observed group memberships:

- tokyo: developers, project-team
- berlin: developers, admins
- nairobi: project-team
- professor: admins

### Ownership verification

Commands:

```bash
ls -l bank-heist/
ls -l team-notes.txt
ls -l project-config.yaml
```

Verified ownership:

| File | Owner | Group |
|---|---|---|
| access-codes.txt | tokyo | vault-team |
| blueprints.pdf | berlin | tech-team |
| escape-plan.txt | nairobi | vault-team |
| team-notes.txt | ubuntu | heist-team |
| project-config.yaml | professor | heist-team |

**Result:** Previously created users, groups, and ownership assignments were preserved.

## 5. Five Useful Commands for Troubleshooting

| Command | Purpose |
|---|---|
| `top` | Monitor processes and resource usage |
| `ps aux` | Inspect running processes |
| `df -h` | Check disk space |
| `free -h` | Check memory usage |
| `systemctl status nginx` | Inspect service status |

Additional useful command:

```bash
sudo journalctl -u nginx -n 50 --no-pager
```

Displays the last 50 log entries for Nginx.

## 6. Mini Self-Assessment

### Q1. Which three commands save me the most time?

1. `touch` – Create new files.
2. `top` – Monitor running processes in real time.
3. `nano` – Edit files, including daily GitHub documentation.

### Q2. How would I check whether a service is healthy?

My troubleshooting approach:

1. Check the service state using `systemctl status`.
2. Inspect its processes using `ps`.
3. Check recent service logs using `journalctl`.

Example:

```bash
sudo systemctl status nginx
ps aux | grep nginx
sudo journalctl -u nginx -n 20 --no-pager
```

### Q3. How do I safely change ownership and permissions?

- Use `chown` to change file ownership.
- Use `chgrp` to change a file's group ownership.
- Use `chmod` to change permissions.

Example:

```bash
sudo chown ubuntu:developers project.txt
chmod 640 project.txt
```

Permission breakdown for `640`:

- Owner: read and write.
- Group: read only.
- Others: no permissions.

Always verify the resulting ownership and permissions using `ls -l`.

### Q4. What will I focus on improving over the next three days?

I want to start working on small real-world applications and scenarios.

Instead of receiving exact commands, I would prefer:
- A problem statement describing what needs to be achieved.
- Minimal hints when necessary.
- Time to think through the solution independently.
- Review and explanation after attempting the task.

The objective is to improve problem-solving skills and become comfortable choosing the right Linux commands independently.

## 7. Key Takeaways

- Practised process inspection and service monitoring.
- Understood the difference between system-level and user-level systemd.
- Refreshed file creation, appending, copying, and permissions.
- Verified Linux users, groups, and file ownership.
- Identified the commands I currently use most confidently.
- Recognised the need to improve independent troubleshooting.

## 8. Conclusion

Day 12 was dedicated to revising the fundamentals learned during the first eleven days of the DevOps journey.

Rather than learning new concepts, I revisited previous exercises, executed commands again, verified their outputs, and identified areas that need further practice.

**Next focus:** Move from guided exercises towards independent, scenario-based Linux troubleshooting and practical DevOps tasks.
