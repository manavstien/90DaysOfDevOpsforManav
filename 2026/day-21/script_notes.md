# Day 21 – Shell Scripting Cheat Sheet

## 1. Bash Basics

### Shebang
The shebang tells Linux which interpreter should execute the script.

```bash
#!/bin/bash
```

### Running scripts
```bash
bash script.sh
chmod +x script.sh
./script.sh
```

### Comments
```bash
# This is a comment
```

### Variables
```bash
NAME="Manav"
ROLE="DevOps Engineer"

echo "$NAME"
echo "I am a $ROLE"
```

- No spaces around `=` when assigning variables.
- Double quotes allow variable expansion.
- Single quotes preserve literal text.

### User input
```bash
read -p "Enter your name: " NAME
echo "Hello, $NAME"
```

### Command-line arguments
```bash
$0    # Script name
$1    # First argument
$2    # Second argument
$#    # Number of arguments
$@    # All arguments
$?    # Exit status of previous command
```

Example:
```bash
./deploy.sh staging production
```
Here, `$#` is `2`.

---

## 2. Operators and Conditionals

### String operators

| Operator | Meaning |
|---|---|
| `=` | Strings are equal |
| `!=` | Strings are different |
| `-z` | String is empty |
| `-n` | String is non-empty |

### Numeric operators

| Operator | Meaning |
|---|---|
| `-eq` | Equal |
| `-ne` | Not equal |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal |
| `-le` | Less than or equal |

### File-test operators

| Operator | Meaning |
|---|---|
| `-e` | Path exists |
| `-f` | Regular file exists |
| `-d` | Directory exists |
| `-r` | Read permission |
| `-w` | Write permission |
| `-x` | Execute permission |
| `-s` | File exists and has size greater than zero |

Remember: `-n` checks a string; `-s` checks a filesystem path.

### If / Else
```bash
if [ "$AGE" -ge 18 ]; then
    echo "Adult"
else
    echo "Minor"
fi
```

### Logical operators
```bash
&&    # AND
||    # OR
!     # NOT
```

### Case statement
```bash
case "$CHOICE" in
    start)
        echo "Starting service"
        ;;
    stop)
        echo "Stopping service"
        ;;
    *)
        echo "Invalid choice"
        ;;
esac
```

---

## 3. Loops

### For loop
```bash
for i in 1 2 3 4 5; do
    echo "$i"
done
```

### C-style for loop
```bash
for ((i=1; i<=5; i++)); do
    echo "$i"
done
```

### While loop
```bash
COUNT=1

while [ "$COUNT" -le 5 ]; do
    echo "$COUNT"
    ((COUNT++))
done
```

### Until loop
```bash
COUNT=1

until [ "$COUNT" -gt 5 ]; do
    echo "$COUNT"
    ((COUNT++))
done
```

### Loop control
```bash
break       # Exit the loop
continue    # Skip the current iteration
```

### Reading files line by line
```bash
while IFS= read -r line; do
    echo "$line"
done < input.txt
```

---

## 4. Functions

### Defining and calling a function
```bash
greet() {
    echo "Hello, Manav!"
}

greet
```

### Function arguments
```bash
greet() {
    echo "Hello, $1"
}

greet "Manav"
```

### Returning an exit status
```bash
check_service() {
    systemctl is-active --quiet nginx
    return $?
}

check_service
echo $?
```

A function's `return` sets its exit status. It is not used to return arbitrary text.

### Returning text through standard output
```bash
get_server() {
    echo "server-01"
}

HOST=$(get_server)
echo "$HOST"
```

### Local variables
```bash
show_status() {
    local STATUS="running"
    echo "$STATUS"
}
```

A variable declared with `local` is limited to the function's scope.

---

## 5. Text Processing Commands

| Command | Purpose | Example |
|---|---|---|
| `grep` | Search text | `grep "error" app.log` |
| `awk` | Process columns and records | `awk '{print $1}' file.txt` |
| `sed` | Edit or replace text | `sed 's/old/new/g' file.txt` |
| `cut` | Extract fields | `cut -d',' -f1 file.csv` |
| `sort` | Sort lines | `sort file.txt` |
| `uniq` | Remove/count adjacent duplicates | `uniq -c file.txt` |
| `tr` | Translate or delete characters | `tr 'a-z' 'A-Z'` |
| `wc` | Count lines, words, characters | `wc -l file.txt` |
| `head` | Display beginning | `head -n 5 file.txt` |
| `tail` | Display end | `tail -n 5 file.txt` |

### Important options

**grep**
- `-i`: Ignore case
- `-r`: Search recursively
- `-n`: Show line numbers
- `-c`: Count matching lines
- `-v`: Invert matching
- `-E`: Extended regular expressions

**awk**
- `$0`: Entire line
- `$1`: First field
- `$NF`: Last field
- `NF`: Number of fields
- `-F`: Field separator

**sed**
- `s/old/new/`: Replace first occurrence per line
- `g`: Replace all occurrences per line
- `-i`: Edit file in place
- `-i.bak`: Edit while keeping a backup

**sort and uniq**
```bash
sort file.txt | uniq -c
```
Sort first because `uniq` only combines adjacent identical lines.

**tail**
```bash
tail -f application.log
```
Continuously displays newly appended log lines.

---

## 6. Useful Bash Patterns

### Find old log files
```bash
find /var/log/myapp -type f -name "*.log" -mtime +7
```

Inspect the results before adding `-delete`.

### Count log lines
```bash
wc -l *.log
```

### Replace text
```bash
sed -i.bak 's/old/new/g' config.txt
```

### Check service status
```bash
if systemctl is-active --quiet nginx; then
    echo "Nginx is running"
else
    echo "Nginx is not running"
fi
```

### Check disk usage
```bash
df -h
```

### Process CSV data
```bash
awk -F',' '{print $1, $2}' data.csv
```

### Process JSON
```bash
jq '.name' data.json
```

### Monitor logs
```bash
tail -f application.log | grep --line-buffered "ERROR"
```

---

## 7. Error Handling and Debugging

### Check exit status
```bash
echo $?
```

- `0`: Success
- Non-zero: Failure or another status

### Strict mode
```bash
set -euo pipefail
```

| Setting | Purpose |
|---|---|
| `set -e` | Exit on many unhandled command failures |
| `set -u` | Treat unset variables as errors |
| `set -o pipefail` | Pipeline fails if a command in it fails |

These settings have exceptions and edge cases, so understand their behaviour before relying on them in production scripts.

### Debugging
```bash
set -x
```
Prints commands as Bash executes them.

```bash
set +x
```
Disables execution tracing.

### Trap and cleanup
```bash
cleanup() {
    echo "Cleaning up temporary files"
}

trap cleanup EXIT
```

The cleanup function is scheduled to run when the shell running the script exits.

---

## 8. Quick Reference and Best Practices

| Requirement | Command or syntax |
|---|---|
| Script interpreter | `#!/bin/bash` |
| First argument | `$1` |
| Argument count | `$#` |
| All arguments | `$@` |
| Previous exit status | `$?` |
| Empty string | `-z` |
| Non-empty string | `-n` |
| Regular file | `-f` |
| Directory | `-d` |
| Non-empty file | `-s` |
| Loop exit | `break` |
| Skip iteration | `continue` |
| Capture command output | `$(command)` |
| Function-local variable | `local VAR` |
| Search text | `grep` |
| Process columns | `awk` |
| Replace text | `sed` |
| Count lines | `wc -l` |
| Live log monitoring | `tail -f` |
| Pipeline error handling | `set -o pipefail` |
| Cleanup on exit | `trap ... EXIT` |

### Best Practices
1. Always use a suitable shebang.
2. Quote variables, especially when they may contain spaces.
3. Validate user input and script arguments.
4. Check that files and directories exist before using them.
5. Use meaningful variable and function names.
6. Use functions to avoid repeating code.
7. Handle errors and check exit statuses.
8. Use strict mode thoughtfully.
9. Test scripts with temporary files and directories before production use.
10. Avoid destructive operations without checking their targets first.

**Day 21 takeaway:** Bash scripting combines variables, conditions, loops, functions, text-processing utilities and error handling to automate repetitive Linux administration tasks.
