# Day 16 – Shell Scripting Basics

## 1. Introduction to Shell Scripting

Shell scripting allows us to combine multiple Linux commands into a single executable file.

Instead of executing commands individually, we can write them in a `.sh` file and execute them together.

### What is a Shebang?

A shebang specifies the interpreter used to execute a script.

```bash
#!/bin/bash
```

- `#!` identifies the interpreter directive.
- `/bin/bash` specifies the Bash interpreter.
- It helps ensure the script runs using the intended shell.

### What happens without a shebang?

I removed the first line from `hello.sh` and executed it using:

```bash
./hello.sh
```

The script still executed successfully because my interactive Bash shell used its fallback behaviour to interpret the file.

However, this behaviour is not guaranteed when scripts are launched by other programs or execution environments.

**Learning:** Always include a shebang to make the intended interpreter explicit.

---

## 2. Task 1 – First Shell Script

Created `hello.sh`.

```bash
#!/bin/bash

echo "hello , its devops for manav"
```

Made it executable:

```bash
chmod +x hello.sh
```

Executed:

```bash
./hello.sh
```

Output:

```text
hello , its devops for manav
```

### Understanding file permissions

```bash
ls -l hello.sh
```

Output:

```text
-rwxrwxr-x 1 manav manav 48 Dec 10 19:42 hello.sh
```

The file has read, write and execute permissions for the owner and group, and read and execute permissions for others.

### Why use `./hello.sh`?

Executing:

```bash
hello.sh
```

returned:

```text
hello.sh: command not found
```

The current directory is generally not included in the shell's PATH.

Using `./hello.sh` explicitly executes the file from the current directory.

---

## 3. Task 2 – Variables

Variables allow us to store and reuse values in scripts.

Example:

```bash
#!/bin/bash

NAME="MANAV"
ROLE="SOFTWARE_ENGINEER"

echo "hello , my name is $NAME and i am a $ROLE"
```

Output:

```text
hello , my name is MANAV and i am a SOFTWARE_ENGINEER
```

### Single quotes vs Double quotes

Example:

```bash
echo 'Hello, my name is $NAME'
echo "Hello, my name is $NAME"
```

Difference:

| Single quotes | Double quotes |
|---|---|
| Preserve text literally | Allow variable expansion |
| `$NAME` remains `$NAME` | `$NAME` becomes its value |

Single quotes prevent variable expansion, whereas double quotes allow it.

---

## 4. Task 3 – User Input with read

The `read` command accepts input from the user during script execution.

Created `greet.sh`.

Example:

```bash
#!/bin/bash

read -p "Enter your name: " NAME
read -p "Enter your favourite tool: " TOOL

echo "Hello $NAME, your favourite tool is $TOOL"
```

Actual test output:

```text
enter your name Manav
enter your weapon AK-47 ACOG
hello Manav, you choose AK-47 ACOG
```

Observations:

- `read` accepts input from the user.
- `-p` displays a prompt.
- Entered values are stored in variables.
- Variables can be reused in subsequent commands.

---

## 5. Task 4A – If-Else Conditions

Created `check_numbers.sh`.

```bash
#!/bin/bash

read -p "Enter a number: " NUMBER

if [ "$NUMBER" -gt 0 ]; then
    echo "The number is positive"
elif [ "$NUMBER" -lt 0 ]; then
    echo "The number is negative"
else
    echo "The number is zero"
fi
```

### Test results

| Input | Output |
|---:|---|
| 68 | The number is positive |
| 0 | The number is zero |
| -4376 | The number is negative |

### Numeric comparison operators

| Operator | Meaning |
|---|---|
| `-gt` | Greater than |
| `-lt` | Less than |
| `-eq` | Equal to |
| `-ge` | Greater than or equal to |
| `-le` | Less than or equal to |
| `-ne` | Not equal to |

### An error encountered

When I entered `=436`, the script returned:

```text
integer expected
The number is zero
```

This happened because the numeric comparison operators expect integer values.

The script did not validate the input before performing the comparison. Since both conditions failed, the `else` branch incorrectly classified the input as zero.

**Learning:** Input validation is important when accepting user-provided values.

---

## 6. Task 4B – File Existence Checker

Created `filecheck.sh`.

```bash
#!/bin/bash

read -p "Enter a filename: " FILENAME

if [ -f "$FILENAME" ]; then
    echo "File exists."
else
    echo "File does not exist."
fi
``
