# Day 17 – Shell Scripting: Loops, Arguments & Error Handling

## 1. For Loops

A `for` loop executes a block of commands repeatedly for each item in a list.

### `for_loop.sh`

```bash
#!/bin/bash

FRUITS="Apple Banana Mango Orange Grapes"

for fruit in $FRUITS
do
    echo "$fruit"
done
```

**Output:**
```text
Apple
Banana
Mango
Orange
Grapes
```

### `count.sh`

A numeric loop can use `seq` to generate a sequence of numbers.

```bash
#!/bin/bash

for i in $(seq 1 10)
do
    echo "$i"
done
```

**Output:**
```text
1
2
3
4
5
6
7
8
9
10
```

## 2. While Loops

A `while` loop continues executing as long as its condition evaluates to true.

### `countdown.sh`

```bash
#!/bin/bash

read -p "please enter a number" num

while [ "$num" -ge 0 ]
do
    echo "$num"
    num=$((num - 1))
done

echo "done"
```

**Tested with input `7`:**

```text
please enter a number7
7
6
5
4
3
2
1
0
done
```

### Important concepts

- `-ge` means greater than or equal to.
- `-gt` means greater than.
- Spaces are required around the condition inside `[ ]`.
- `$((num - 1))` performs arithmetic expansion.
- `$(...)` executes a command and captures its output; `$((...))` performs arithmetic.

## 3. Command-Line Arguments

Shell scripts can receive arguments directly when they are executed.

| Variable | Meaning |
|---|---|
| `$0` | Name/path of the script |
| `$1` | First argument |
| `$2` | Second argument |
| `$#` | Total number of arguments |
| `$@` | All arguments |

### `greet.sh`

```bash
#!/bin/bash

if [ $# -eq 0 ]
then
    echo "you gave no arguements"
else
    echo "hello $1"
fi
```

**Tested commands:**

```bash
./greet.sh
./greet.sh manav
```

**Observed output:**

```text
you gave no arguements
hello manav
```

### `args_demo.sh`

```bash
#!/bin/bash

echo "$0"

echo "you gave a total of $# args"

for arg in "$@"
do
    echo "$arg"
done

echo "done"
```

**Test 1 – No arguments:**

```bash
./args_demo.sh
```

```text
./args_demo.sh
you gave a total of 0 args
done
```

**Test 2 – Five arguments:**

```bash
./args_demo.sh a b c d e
```

```text
./args_demo.sh
you gave a total of 5 args
a
b
c
d
e
done
```

## 4. Package Installation Script

Created `package_installer.sh` to check whether packages are installed and install missing packages.

Packages used:
- nginx
- curl
- wget

### Package status check

```bash
dpkg -s nginx
dpkg -s curl
dpkg -s wget
```

The initial checks showed:
- `curl` was installed.
- `wget` was installed.
- `nginx` was not installed.

### Package installation logic

```bash
#!/bin/bash

PACKAGES="nginx curl wget"

for package in $PACKAGES
do
    if dpkg -s "$package" > /dev/null 2>&1; then
        echo "$package is already installed. Skipping."
    else
        echo "Installing $package..."
        if apt-get install -y "$package"; then
            echo "$package installed successfully."
        else
            echo "Failed to install $package."
        fi
    fi
done

echo "Package installation process completed."
```

### Understanding the important command

```bash
dpkg -s "$package" > /dev/null 2>&1
```

- `dpkg -s` checks the package's installation status.
- `> /dev/null` discards standard output.
- `2>&1` redirects standard error to the same destination as standard output.
- The command's exit status is still available to the `if` statement.
- Exit code `0` indicates success; a non-zero code indicates failure.

**Important:** The script's root-check condition still needs a final correction and verification.

## 5. Error Handling

Error handling helps prevent scripts from continuing when important commands fail.

### `safe_script.sh`

```bash
#!/bin/bash

set -e

echo "Starting safe script..."

mkdir /tmp/devops-test || echo "Directory already exists or could not be created"

cd /tmp/devops-test || {
    echo "Failed to enter directory"
    exit 1
}

touch test.txt || {
    echo "Failed to create file"
    exit 1
}

echo "All steps completed successfully."
```

### Understanding `set -e`

`set -e` tells Bash to exit when an unhandled command fails, subject to Bash's rules and exceptions.

### Understanding `||`

The `||` operator executes the command on its right when the command on its left fails.

Example:

```bash
mkdir /tmp/devops-test || echo "Directory already exists or could not be created"
```

If the directory already exists, `mkdir` fails and the message is printed. The script continues.

### Actual test results

**First execution:**

```text
Starting safe script...
All steps completed successfully.
```

**Second execution:**

```text
Starting safe script...
mkdir: /tmp/devops-test: File exists
Directory already exists or could not be created
All steps completed successfully.
```

This demonstrated that the `||` handler allowed the script to continue despite the `mkdir` failure.

### Deliberately introduced failure

Added this command:

```bash
cd /this-directory-does-not-exist
```

**Observed output:**

```text
Starting safe script...
mkdir: /tmp/devops-test: File exists
Directory already exists or could not be created
./safe_script.sh: line 18: cd: /this-directory-does-not-exist: No such file or directory
1
```

The final success message was not printed. Because the `cd` command failed without an error handler, `set -e` terminated the script.

The `1` was the exit status displayed by:

```bash
echo $?
```

## 6. Key Learnings

1. `for` loops are useful for iterating over lists and sequences.
2. `while` loops execute repeatedly while a condition remains true.
3. Shell scripts can accept dynamic inputs through command-line arguments.
4. `$1`, `$#`, `$@`, and `$0` provide access to script arguments and metadata.
5. `dpkg -s` can check Debian package installation status.
6. Output redirection can suppress unnecessary command output while preserving exit status.
7. `set -e` helps stop scripts after unhandled failures.
8. `||` provides a way to handle command failures.
9. Checking exit codes is important when troubleshooting shell scripts.

**Day 17 focus:** Loops, command-line arguments, package management, and basic error handling.
