# Day 24 – Advanced Git: Merge, Rebase, Stash & Cherry-pick

## 1. Git Merge

Git merge combines changes from one branch into the currently checked-out branch.

### Fast-forward merge
- Happens when the target branch has not moved ahead independently.
- Git simply moves the current branch pointer forward.
- No additional merge commit is created.
- The individual commits from the feature branch remain visible.

### Three-way merge (merge commit)
- Happens when both branches have independent commits.
- Git combines their histories by creating a new merge commit.
- The merge commit has two parent commits.
- It preserves the development history of both branches.

### Merge conflict
A merge conflict occurs when Git cannot automatically reconcile changes, such as two branches modifying the same line differently.

Steps to resolve:
1. Open the conflicted file.
2. Review the conflicting changes.
3. Manually select or combine the required content.
4. Remove conflict markers.
5. Stage the resolved file.
6. Commit the resolution to complete the merge.

Useful commands:
```bash
git merge branch-name
git status
git add filename
git commit
```

## 2. Git Rebase

Rebase moves or replays commits from one branch onto another base commit.

### How it works
- Git identifies the commits unique to the current branch.
- It replays those commits on top of the specified base branch.
- This creates a more linear commit history.
- Replayed commits receive new commit hashes.

Example:
```bash
git switch feature-branch
git rebase main
```

### Why use rebase?
- Maintains a cleaner, linear history.
- Avoids unnecessary merge commits.
- Makes project history easier to read.

### Important caution
Avoid rebasing commits that have already been shared with others. Rebase rewrites commit history and can cause problems for collaborators.

## 3. Squash Merge vs Regular Merge

### Squash merge
Combines all changes from a feature branch into one combined change, which can then be committed as a single commit.

```bash
git switch main
git merge --squash feature-branch
git commit -m "Add complete feature"
```

In our practical:
- Created five commits on `feature-profile`.
- Squashed them into one commit on `main`.
- The original feature branch still retained its individual commits.

### Regular merge
Brings the feature branch changes and history into the target branch.

```bash
git merge feature-branch
```

A regular merge may be fast-forward or create a merge commit, depending on the branch histories.

### Key difference
- Squash merge: combines multiple feature commits into one new commit on the target branch.
- Regular merge: preserves the individual commits; it may also create a merge commit.

## 4. Git Stash

Git stash temporarily saves uncommitted changes so that the working directory can be cleaned without creating a commit.

Useful commands:

```bash
git stash push -m "message"
git stash list
git stash pop
git stash apply
git stash drop
git stash clear
git stash -u
```

### Important differences

| Command | Behaviour |
|---|---|
| `git stash pop` | Applies the latest stash and removes it if successful. |
| `git stash apply` | Applies the stash but keeps it saved. |
| `git stash list` | Lists saved stashes. |
| `git stash drop` | Removes a selected stash. |
| `git stash clear` | Removes all stash entries. |
| `git stash -u` | Includes untracked files in the stash. |

### When to use stash?
When working on a feature and needing to switch branches temporarily without committing unfinished changes.

## 5. Git Cherry-pick

Cherry-pick applies the changes introduced by a specific commit from another branch to the current branch.

Example:
```bash
git cherry-pick commit-hash
```

### Practical example
Created three commits on `feature-hotfix`:
1. Fix login validation
2. Fix session timeout
3. Fix error handling

Only the second commit was cherry-picked into `main`.

Original commit:
`e5fa145`

New cherry-picked commit:
`a311bb1`

### Why did the commit hash change?
Cherry-pick creates a new commit on the current branch. Since its parent is different, its commit hash is also different.

### When to use cherry-pick?
- Applying a specific bug fix without merging an entire feature branch.
- Moving a particular change between branches.
- Backporting a fix to an older release branch.

## 6. Commands Practised

```bash
# Merge
git merge branch-name
git merge --squash branch-name

# Rebase
git rebase main

# Stash
git stash push -m "message"
git stash list
git stash pop
git stash apply

# Cherry-pick
git cherry-pick commit-hash

# Inspect history
git log --oneline
git log --oneline --graph --all
git status
```

## 7. Key Learnings

- Merge combines branch histories.
- Fast-forward merge moves a branch pointer without creating a merge commit.
- A merge commit joins two independently developed histories.
- Merge conflicts require manual resolution.
- Rebase replays commits and rewrites their identities.
- Squash merge combines multiple feature commits into one.
- Stash temporarily stores unfinished work.
- Cherry-pick applies a selected commit without merging the entire branch.
- Avoid rebasing shared commits unless the team has coordinated the history rewrite.

**Day 24 Status: Completed**
