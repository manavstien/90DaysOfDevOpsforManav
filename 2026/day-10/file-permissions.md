# Day 10 – File Permissions & File Operations Challenge

## Files Created

| File | Purpose |
|---|---|
| `devops.txt` | Empty file created using `touch` |
| `notes.txt` | Text file created using `cat` |
| `script.sh` | Shell script created using `vim` |
| `project/` | Directory created using `mkdir` |

## File Reading Operations

- Used `cat notes.txt` to read file contents.
- Used `vim -R script.sh` to view a script in read-only mode.
- Used `head -n 5 /etc/passwd` to display the first five lines.
- Used `tail -n 5 /etc/passwd` to display the last five lines.

## Permission Changes

| File / Directory | Before | After |
|---|---|---|
| `script.sh` | 664 | 775 |
| `devops.txt` | 664 | 444 |
| `notes.txt` | 664 | 640 |
| `project/` | Newly created | 755 |

## Permission Testing

1. Attempted to append content to `devops.txt`. Received `Permission denied`.
2. Removed execute permission from `script.sh` and attempted to run it. Received `Permission denied`.
3. Restored execute permission using `chmod +x script.sh`.
4. Successfully executed the script and received `Hello DevOps`.

## Commands Used

```bash
touch devops.txt
cat > notes.txt
vim script.sh
cat notes.txt
vim -R script.sh
head -n 5 /etc/passwd
tail -n 5 /etc/passwd
ls -l
chmod +x script.sh
chmod -w devops.txt
chmod 640 notes.txt
mkdir project
chmod 755 project
ls -ld project
echo "Trying to write" >> devops.txt
chmod -x script.sh
./script.sh
```

## What I Learned

1. Linux permissions control who can read, write and execute files.
2. `chmod` can modify permissions using symbolic or numeric notation.
3. Directories require execute permission to be accessed and traversed.
4. Linux prevents unauthorized file operations through permission checks.
5. Executable shell scripts can be run directly using `./script.sh`.

## Final Verification

All file permissions were verified using `ls -l`, directory permissions using `ls -ld`, and the shell script executed successfully.
