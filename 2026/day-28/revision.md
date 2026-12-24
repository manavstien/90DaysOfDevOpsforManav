# Day 28 – Revision Day (Days 1–27)

## Objective

Review the concepts learned during the first 27 days of the 90 Days of DevOps challenge, identify weaker areas, reinforce understanding, and assess overall progress.

## 1. Self-Assessment

### Linux
- Linux fundamentals and architecture: Confident
- Processes and services: Confident
- File permissions and ownership: Confident
- LVM: Refreshed theoretical understanding; practical experience still needs improvement.

### Shell Scripting
- Variables, conditions and loops: Confident
- Functions and arguments: Confident
- Text processing and automation: Confident
- Error handling: Revisited through practical scenarios.

### Git and GitHub
- Basic Git workflow: Confident
- Branching and merging: Confident
- Stash and cherry-pick: Confident
- Reset and revert: Confident
- Rebase and squash merge: Revisited.
- GitHub CLI: Confident

## 2. Weak Topics Revisited

### A. Logical Volume Management (LVM)

LVM provides flexible storage management by combining physical storage devices into storage pools and allocating logical volumes from those pools.

Its three main building blocks are:

1. **Physical Volumes (PV):** Physical disks or partitions prepared for LVM.
2. **Volume Groups (VG):** Combine one or more physical volumes into a storage pool.
3. **Logical Volumes (LV):** Virtual storage volumes allocated from a volume group.

Logical volumes can be formatted with a filesystem and mounted at directories.

**Key takeaway:** LVM makes storage allocation and expansion more flexible.

Practical LVM experience will continue to develop through hands-on work.

### B. Bash Error Handling

Revisited strict mode:

```bash
set -euo pipefail
```

- `-e`: Exit when a command fails, subject to Bash-specific exceptions.
- `-u`: Treat unset variables as errors.
- `-o pipefail`: Detect failures in pipelines.

Also revisited Bash traps:

- `trap ERR`: Handles command failures that trigger the ERR trap.
- `trap EXIT`: Runs cleanup actions when the shell exits.

Example:

```bash
cleanup() {
    echo "Cleaning temporary files..."
    rm -rf "$TEMP_DIR"
}

trap cleanup EXIT
```

A backup script should also check available disk space before starting, report meaningful errors, and clean up temporary files if it exits unexpectedly.

### C. Git History Management

**Rebase vs Merge**

- Merge combines branch histories and can create a merge commit.
- Rebase replays commits on top of a new base, producing a linear history.
- Avoid rebasing shared branches because it rewrites commit history.

**Squash Merge vs Regular Merge**

- Regular merge preserves individual commits.
- Squash merge combines multiple commits into one commit.

Squash merging is useful when a feature branch contains many small development commits and the team wants a cleaner main branch history.

## 3. Quick-Fire Revision

Completed 10 questions covering:

1. Linux file permissions (`chmod 755`).
2. Difference between processes and services.
3. Identifying applications listening on a port using `lsof` and `ss`.
4. Bash strict mode.
5. Git reset vs revert.
6. Git branching strategies.
7. Git stash and stash pop.
8. Cron scheduling.
9. Git fetch vs pull.
10. LVM architecture.

**Result:** All 10 questions attempted successfully, with a few command and terminology refinements.

## 4. Teach-It-Back: What Is DevOps?

DevOps provides a systematic approach to managing the software development lifecycle.

When building an application, developers continuously introduce features, fix bugs, and make changes. DevOps brings practices and tools together to manage these changes, automate repetitive tasks, deploy applications, and maintain reliable infrastructure.

Some important components include:

- **Version Control:** GitHub and Bitbucket track code changes and support collaboration.
- **Automation:** Bash scripts and cron jobs automate repetitive and scheduled tasks.
- **Cloud Computing:** AWS provides infrastructure for deploying and hosting applications, including computing and storage resources.
- **Containerisation:** Docker packages applications with
