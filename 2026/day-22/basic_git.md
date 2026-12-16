# Day 22 – Introduction to Git: Your First Repository

## 1. What is the difference between `git add` and `git commit`?

`git add` moves changes from the working directory into the staging area. It prepares the selected changes for a commit.

`git commit` saves the staged changes as a snapshot in the local Git repository, creating a permanent entry in the project's history.

Example:

```bash
git add git-commands.md
git commit -m "Update Git commands reference"
```

## 2. What does the staging area do? Why doesn't Git just commit directly?

The staging area acts as an intermediate space between the working directory and the repository.

It allows us to select exactly which changes should be included in the next commit.

Git uses this approach so that we can:
- Commit only selected files or changes.
- Review changes before saving them.
- Organise related changes into meaningful commits.
- Keep commits focused and easier to understand.

## 3. What information does `git log` show you?

`git log` displays the commit history of a repository.

It provides information such as:
- Commit hash – unique identifier of a commit.
- Author – person who created the commit.
- Date – when the commit was created.
- Commit message – description of the changes.

The command `git log --oneline` displays a compact version of the history.

## 4. What is the `.git/` folder and what happens if you delete it?

The `.git/` directory stores the internal information Git needs to manage a repository.

It contains:
- Commit history and Git objects.
- Branch and tag references.
- Repository configuration.
- Staging and other repository metadata.

If we delete `.git/`, the project files remain, but Git loses its repository history and tracking information. The directory will no longer function as a Git repository.

## 5. What is the difference between a working directory, staging area, and repository?

**Working Directory:**

This is where we create, edit, and delete project files. Changes made here are not automatically included in a commit.

**Staging Area:**

This is where we select and prepare changes for the next commit using `git add`.

**Repository:**

This is where Git stores committed snapshots and the project's history.

The basic workflow is:

```text
Working Directory
       |
    git add
       |
Staging Area
       |
   git commit
       |
Local Repository
```

## Day 22 – Key Takeaways

- Git is a distributed version control system.
- `git init` creates a new local repository.
- `git status` helps track the current state of files.
- `git add` stages changes.
- `git commit` saves staged changes.
- `git log` displays commit history.
- The `.git/` directory stores repository metadata.
- Meaningful commit messages make project history easier to understand.
