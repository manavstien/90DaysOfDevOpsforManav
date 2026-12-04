# Day 11 – Linux File Ownership

## Objective

Understand Linux file ownership and learn how to manage file and directory ownership using:

- `chown`
- `chgrp`
- `groupadd`
- Recursive ownership with `chown -R`

---

## 1. Understanding Linux File Ownership

Every Linux file and directory has an associated:

1. **Owner (User):** The user who owns the file.
2. **Group:** The group associated with the file.
3. **Permissions:** Defines what the owner, group members, and others can do.

To inspect ownership:

```bash
ls -l
```

Example:

```text
-rw-rw-r-- 1 ubuntu ubuntu 0 Dec 4 16:48 team-notes.txt
```

Here:

- `ubuntu` (first occurrence) is the file owner.
- `ubuntu` (second occurrence) is the associated group.
- `rw-rw-r--` represents file permissions.

---

## 2. Changing File Ownership Using `chown`

The `chown` command changes the owner of a file or directory.

### Syntax

```bash
sudo chown username filename
```

### Practical exercise

Created a file:

```bash
touch devops-file.txt
```

Initially, its ownership was:

```text
-rw-rw-r-- 1 ubuntu ubuntu 0 Dec 4 16:45 devops-file.txt
```

Changed its owner to `tokyo`:

```bash
sudo chown tokyo devops-file.txt
```

Changed the owner again to `berlin`:

```bash
sudo chown berlin devops-file.txt
```

Final ownership:

```text
-rw-rw-r-- 1 berlin ubuntu 0 Dec 4 16:45 devops-file.txt
```

**Observation:** Only the owner changed. The group remained `ubuntu`.

---

## 3. Changing Group Ownership Using `chgrp`

The `chgrp` command changes the group associated with a file or directory.

### Syntax

```bash
sudo chgrp groupname filename
```

### Practical exercise

Created a file:

```bash
touch team-notes.txt
```

Created a new group:

```bash
sudo groupadd heist-team
```

Changed the file's group:

```bash
sudo chgrp heist-team team-notes.txt
```

Verified the result:

```bash
ls -l team-notes.txt
```

Output:

```text
-rw-rw-r-- 1 ubuntu heist-team 0 Dec 4 16:48 team-notes.txt
```

**Observation:**

- Owner remained `ubuntu`.
- Group changed from `ubuntu` to `heist-team`.

---

## 4. Changing Owner and Group Together

We can change both owner and group using a single `chown` command.

### Syntax

```bash
sudo chown username:groupname filename
```

### Practical exercise

Created a file:

```bash
touch project-config.yaml
```

Changed its owner and group:

```bash
sudo chown professor:heist-team project-config.yaml
```

Created a directory and changed its ownership:

```bash
mkdir app-logs
sudo chown berlin:heist-team app-logs
```

Verified:

```bash
ls -l project-config.yaml
ls -ld app-logs
```

Output:

```text
-rw-rw-r-- 1 professor heist-team 0 Dec 4 16:50 project-config.yaml
drwxrwxr-x 2 berlin heist-team 4096 Dec 4 16:50 app-logs
```

**Observation:**

- `project-config.yaml` belongs to `professor:heist-team`.
- `app-logs` belongs to `berlin:heist-team`.

**Important:** `ls -ld` displays the directory's own details rather than listing its contents.

---

## 5. Recursive Ownership Using `chown -R`

The `-R` option means **Recursive**.

It applies ownership changes to the specified directory and everything inside it, including nested directories and files.

### Syntax

```bash
sudo chown -R username:groupname directory/
```

### Practical exercise

Created a nested directory structure:

```bash
mkdir -p heist-project/vault
mkdir -p heist-project/plans

touch heist-project/vault/gold.txt
touch heist-project/plans/strategy.conf
```

Created a group:

```bash
sudo groupadd planners
```

Changed ownership recursively:

```bash
sudo chown -R professor:planners heist-project/
```

Verified:

```bash
ls -lR heist-project/
```

Output:

```text
heist-project/:
drwxrwxr-x 2 professor planners 4096 plans
drwxrwxr-x 2 professor planners 4096 vault

heist-project/plans:
-rw-rw-r-- 1 professor planners 0 strategy.conf

heist-project/vault:
-rw-rw-r-- 1 professor planners 0 gold.txt
```

**Observation:** The ownership of the main directory, nested directories, and files changed to `professor:planners`.

**Real-world application:** This is useful when managing application directories containing many files. Instead of changing ownership individually, we can apply it recursively.

**Caution:** Always verify the target path before using `chown -R`. An incorrect recursive ownership change can affect important system files and services.

---

## 6. Final Ownership Challenge

The final exercise tested whether we could assign different users and groups to multiple files.

### Step 1: Create groups

```bash
sudo groupadd vault-team
sudo groupadd tech-team
```

### Step 2: Create the project directory and files

```bash
mkdir bank-heist

touch bank-heist/access-codes.txt
touch bank-heist/blueprints.pdf
touch bank-heist/escape-plan.txt
```

### Step 3: Assign ownership

```bash
sudo chown tokyo:vault-team bank-heist/access-codes.txt

sudo chown berlin:tech-team bank-heist/blueprints.pdf

sudo chown nairobi:vault-team bank-heist/escape-plan.txt
```

### Step 4: Verify ownership

```bash
ls -l bank-heist/
```

Output:

```text
total 0
-rw-rw-r-- 1 tokyo   vault-team 0 Dec 4 16:55 access-codes.txt
-rw-rw-r-- 1 berlin  tech-team  0 Dec 4 16:55 blueprints.pdf
-rw-rw-r-- 1 nairobi vault-team 0 Dec 4 16:55 escape-plan.txt
```

**Result:** All three files had the correct owner and group.

---

## 7. Important Commands Cheat Sheet

| Command | Purpose |
|---|---|
| `ls -l` | View file permissions and ownership |
| `ls -ld directory` | View directory's own details |
| `sudo chown user file` | Change file owner |
| `sudo groupadd group` | Create a new group |
| `sudo chgrp group file` | Change file group |
| `sudo chown user:group file` | Change owner and group |
| `sudo chown -R user:group directory/` | Recursively change ownership |
| `ls -lR directory/` | Recursively list directory contents and details |

---

## 8. Key Learnings

1. Every Linux file and directory has an owner and an associated group.
2. `chown` is used to change ownership.
3. `chgrp` is used to change group ownership.
4. `chown user:group` changes both owner and group in one command.
5. `chown -R` recursively changes ownership throughout a directory structure.
6. `ls -l` helps inspect file ownership, permissions, and other metadata.
7. `ls -ld` displays the metadata of a directory itself.

### Difference Between `chmod`, `chown`, and `chgrp`

| Command | What it changes |
|---|---|
| `chmod` | Permissions |
| `chown` | Owner |
| `chgrp` | Group |

---

## 9. Conclusion

Day 11 provided practical experience with Linux file and directory ownership management.

I worked with multiple Linux users and groups, changed ownership of individual files and directories, and applied recursive ownership changes to nested directory structures.

These concepts are important for Linux administration, server management, application deployment, and DevOps workflows.
