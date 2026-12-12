# Day 18 – Shell Scripting: Functions & Intermediate Concepts

## Objective

Learn to write cleaner, reusable and safer Bash scripts using:

- Functions
- Function arguments and command output
- Strict mode: `set -euo pipefail`
- Local and global variables
- System monitoring commands

---

## Task 1 – Basic Functions

### File: `functions.sh`

```bash
#!/bin/bash

greet() {
    echo "Hello, $1!"
}

add() {
    echo "Sum: $(($1 + $2))"
}

greet "$1"
add "$2" "$3"
```

### Execution

```bash
chmod +x functions.sh

./functions.sh Manav 10 20
./functions.sh Rahul 50 70
```

### Output

```text
Hello, Manav!
Sum: 30

Hello, Rahul!
Sum: 120
```

### Concepts learned

- Functions are reusable blocks of code.
- `$1` and `$2` inside a function refer to its first and second arguments.
- Arguments can be passed when calling a function.
- Script arguments and function arguments have separate scopes.

---

## Task 2 – Functions with Command Output

### File: `disk_check.sh`

```bash
#!/bin/bash

check_disk() {
    df -h /
}

check_memory() {
    free -h
}

echo "===== Disk Usage ====="
disk_result=$(check_disk)
echo "$disk_result"

echo
echo "===== Memory Usage ====="
memory_result=$(check_memory)
echo "$memory_result"
```

### Execution

```bash
chmod +x disk_check.sh
./disk_check.sh
```

### Actual output

```text
===== Disk Usage =====
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme1n1p2  468G  100G  344G  23% /

===== Memory Usage =====
               total        used        free      shared  buff/cache   available
Mem:           7.0Gi       4.1Gi       418Mi       525Mi       3.3Gi       3.0Gi
```

### Concepts learned

- `df -h /` displays disk usage for the root filesystem.
- `free -h` displays RAM and swap information.
- `$(function_name)` captures the standard output of a function.
- Captured output can be stored in variables and reused.

**Important distinction:** Bash's `return` keyword is generally used to return an exit status (0–255). For returning text output, command substitution is commonly used.

---

## Task 3 – Strict Mode

Strict mode helps make shell scripts more reliable by detecting common errors.

### File: `strict_demo.sh`

The three flags were tested separately to understand their behaviour.

### A. `set -u` – Undefined variables

```bash
#!/bin/bash

set -u

echo "Starting strict mode demonstration"

echo "Value of undefined variable: $UNDEFINED_VAR"

echo "This line should not execute"
```

**Observed output:**

```text
Starting strict mode demonstration
./strict_demo.sh: line 7: UNDEFINED_VAR: unbound variable
```

The script stopped because `UNDEFINED_VAR` had not been defined.

Without `set -u`, an undefined variable normally expands to an empty string.

### B. `set -e` – Exit on unhandled command failure

```bash
#!/bin/bash

set -e

echo "Starting set -e demonstration"

ls /this_is_a_test

echo "This line should not execute"
```

**Observed output:**

```text
Starting set -e demonstration
ls: cannot access '/this_is_a_test': No such file or directory
```

The script terminated when `ls` failed. The final `echo` did not execute.

The exit status was:

```text
2
```

### C. `set -o pipefail` – Pipeline error handling

First, the pipeline was tested without `pipefail`:

```bash
#!/bin/bash

set -e

echo "Testing without pipefail"

ls /this_is_a_test | echo "phase 2"

echo "This line may execute"
```

**Observed output:**

```text
Testing without pipefail
phase 2
ls: cannot access '/this_is_a_test': No such file or directory
This line may execute
```

The pipeline returned success because its last command, `echo`, succeeded. Therefore, `set -e` did not terminate the script.

Next, strict mode was enabled:

```bash
#!/bin/bash

set -euo pipefail

echo "Testing without pipefail"

ls /this_is_a_test | echo "phase 2"

echo "This line may execute"
```

**Observed output:**

```text
Testing without pipefail
phase 2
ls: cannot access '/this_is_a_test': No such file or directory
```

Exit status:

```text
2
```

With `pipefail`, the pipeline returned a failure because `ls` failed. Then `set -e` terminated the script.

### Strict mode summary

| Flag | Purpose |
|---|---|
| `set -e` | Exits when an unhandled command fails, subject to Bash exceptions. |
| `set -u` | Treats references to unset variables as errors. |
| `set -o pipefail` | Makes a pipeline fail if any command in it fails. |

Combined:

```bash
set -euo pipefail
```

**Key takeaway:** Strict mode helps catch errors early, but explicit error handling is still important.

---

## Task 4 – Local Variables

### File: `local_demo.sh`

```bash
#!/bin/bash

LOCAL_VAR="Global value"

my_function() {
    local LOCAL_VAR="I am local"
    GLOBAL_VAR="I am global"

    echo "Inside function:"
    echo "$LOCAL_VAR"
    echo "$GLOBAL_VAR"
}

my_function

echo
echo "Outside function LOCAL_VAR: $LOCAL_VAR"
echo "$GLOBAL_VAR"
echo "$LOCAL_VAR"
```

### Execution

```bash
chmod +x local_demo.sh
./local_demo.sh
```

### Actual output

```text
Inside function:
I am local
I am global

Outside function LOCAL_VAR: Global value
I am global
Global value
```

### Concepts learned

- `local` restricts a variable to the function in which it is declared.
- A variable without `local` is generally accessible outside the function too.
- A local variable can temporarily shadow a global variable with the same name.
- The original global value remains unchanged after the function finishes.

---

## Task 5 – System Info Reporter

### File: `system_info.sh`

This script combines functions, strict mode and Linux system-monitoring commands.

```bash
#!/bin/bash

set -euo pipefail

show_hostname() {
    echo "Hostname: $(hostname)"
    echo "Operating System:"
    cat /etc/os-release | grep PRETTY_NAME
}

show_uptime() {
    echo "System Uptime:"
    uptime -p
}

show_disk() {
    echo "Top 5 Largest Filesystems:"
    df -hP | {
        read -r header
        echo "$header"
        sort -k2 -hr | head -n 5
    }
}

show_memory() {
    echo "Memory Usage:"
    free -h
}

show_cpu() {
    echo "Top 5 CPU Consuming Processes:"
    ps -eo pid,ppid,comm,%cpu,%mem --sort=-%cpu | head -n 6
}

main() {
    echo "========== SYSTEM INFORMATION =========="

    echo
    echo "========== HOSTNAME AND OS =========="
    show_hostname

    echo
    echo "========== UPTIME =========="
    show_uptime

    echo
    echo "========== DISK USAGE =========="
    show_disk

    echo
    echo "========== MEMORY USAGE =========="
    show_memory

    echo
    echo "========== TOP CPU PROCESSES =========="
    show_cpu
}

main
```

### Execution

```bash
chmod +x system_info.sh
./system_info.sh
```

### Actual system information observed

| Metric | Result |
|---|---|
| Hostname | `jatt-da-pc` |
| Operating System | Ubuntu 26.04 LTS |
| Uptime | Approximately 1 hour |
| Root filesystem size | 468 GB |
| Root filesystem used | 100 GB |
| Root filesystem utilisation | 23% |
| Total RAM | 7.0 GiB |
| Used RAM | Approximately 4.2 GiB |
| Available RAM | Approximately 2.8 GiB |

The CPU section displayed the five highest CPU-consuming processes, including processes belonging to `brave` and `gnome-shell`.

### Important commands used

| Command | Purpose |
|---|---|
| `hostname` | Displays system hostname. |
| `cat /etc/os-release` | Displays operating system details. |
| `uptime -p` | Displays uptime in a readable format. |
| `df -hP` | Displays filesystem disk usage. |
| `sort -k2 -hr` | Sorts filesystem entries by total size, largest first. |
| `free -h` | Displays memory usage. |
| `ps -eo` | Displays selected process information. |
| `--sort=-%cpu` | Sorts processes by CPU usage, descending. |
| `head -n 6` | Displays the header and five process entries. |

### Disk sorting: an important distinction

Two different disk-monitoring approaches were explored:

**Sort by utilisation percentage:**

```bash
df -h | sort -k5 -hr | head -n 5
```

This identifies filesystems with the highest percentage of used space.

**Sort by total capacity:**

```bash
df -hP | {
    read -r header
    echo "$header"
    sort -k2 -hr | head -n 5
}
```

This identifies filesystems with the largest total capacity.

`df` reports filesystem information, not individual files or directories. For finding large directories or files, `du` is more appropriate.

---

## Three Key Learnings from Day 18

1. **Functions improve reusability:** Instead of repeating commands, I can organise scripts into smaller functions that perform specific tasks.

2. **Strict mode improves reliability:** `set -euo pipefail` helps detect command failures, undefined variables and pipeline errors.

3. **Variable scope matters:** Using `local` prevents temporary function variables from unintentionally affecting variables outside the function.

## Day 18 Summary

Today I progressed from basic shell scripting to writing more structured and reusable scripts. I practised function arguments, command substitution, variable scope and strict mode, and combined these concepts to build a system information reporter.

The focus was not just writing commands, but understanding how Bash executes them and how to make scripts safer and easier to maintain.
