# Day 23 – Git Branching & Working with GitHub

## 1. What is Git Branching?

A branch is an independent line of development in Git. It allows developers to work on new features or bug fixes without directly changing the main branch.

**Why do we use branches?**
- To develop features independently.
- To fix bugs without disturbing the main code.
- To allow multiple developers to work simultaneously.
- To test changes before merging them into the main branch.

### Important concepts

- **main:** The primary branch of a repository.
- **HEAD:** A pointer that indicates the currently checked-out commit or branch.
- **feature branch:** A separate branch used to develop a feature or make changes.

## 2. Git Branch Commands

| Command | Purpose |
|---|---|
| `git branch` | Lists local branches. |
| `git branch feature-1` | Creates a new branch. |
| `git switch feature-1` | Switches to an existing branch. |
| `git switch -c feature-2` | Creates and switches to a new branch. |
| `git checkout feature-1` | Switches branches using the older command. |
| `git checkout -b feature-2` | Creates and switches using the older command. |
| `git branch -d feature-2` | Safely deletes a merged branch. |

### git switch vs git checkout

- `git switch` is designed specifically for switching branches.
- `git checkout` is an older command that can switch branches and also perform other operations.
- For everyday branch switching, `git switch` is generally clearer.

## 3. Practical Branching Exercise

Created a separate repository named `devops-git-practice`.

Performed the following activities:

1. Checked the existing branches.
2. Created `feature-1`.
3. Switched to `feature-1`.
4. Created and switched to `feature-2` in one operation.
5. Added Git branching commands to `git-commands.md`.
6. Committed the changes on `feature-1`.
7. Verified that the new commit existed on `feature-1` but not on `main`.
8. Switched back to `main`.
9. Deleted `feature-2` safely.

**Important observation:** Branches can point to different commits while sharing earlier commit history. Changes committed on one branch do not automatically appear on another branch.

## 4. Git Fetch vs Git Pull

### Git Fetch

Fetch downloads new commits and remote-tracking information from a remote repository.

It does not automatically integrate those changes into the current branch.

### Git Pull

Pull downloads remote changes and integrates them into the current branch.

It generally performs a fetch followed by a merge, although Git can also be configured to rebase.

**Difference:**

- Fetch: Download and inspect changes.
- Pull: Download and integrate changes.

## 5. Git Clone

Cloning creates a local copy of an existing remote repository.

A clone generally includes:
- Project files.
- Commit history.
- Branch information.
- Remote repository configuration.

It is commonly used when joining an existing development project.

## 6. Git Fork

A fork creates a separate copy of another developer's repository under your own GitHub account.

It is commonly used in open-source development.

A developer can:
1. Fork the original repository.
2. Clone their fork locally.
3. Make changes independently.
4. Push changes to their fork.
5. Submit a Pull Request to the original repository.

## 7. Clone vs Fork

| Feature | Clone | Fork |
|---|---|---|
| Location | Local computer | GitHub account |
| Purpose | Create a local copy | Create an independent remote copy |
| Ownership | Does not change ownership | Fork belongs to your account |
| Common use | Working on an existing project | Contributing to another project |

## 8. Origin and Upstream

These are conventional names for remote repositories.

- **origin:** Usually the remote repository you cloned from, or your own fork.
- **upstream:** Commonly the original repository from which your fork was created.

### Keeping a fork synchronized

1. Fetch changes from the original repository (`upstream`).
2. Integrate those changes into your local branch.
3. Push the updated branch to your fork (`origin`).

## 9. What I Learned Today

- How Git branches isolate development work.
- The meaning of HEAD and how it relates to branches.
- How to create, switch and delete branches.
- How to verify that a commit exists on one branch but not another.
- The difference between Git Fetch and Git Pull.
- How cloning and forking work.
- The purpose of origin and upstream.
- Why branches are important in collaborative software development.

## 10. Pending Practical Exercises

- Connect the practice repository to GitHub and push both `main` and `feature-1` if not already done.
- Make a change directly on GitHub and pull it into the local repository.
- Practise cloning and forking a public repository.
- Synchronize a fork with its original repository.

**Day 23 theory and local branching exercises completed. Remaining remote GitHub exercises will be completed separately.**
