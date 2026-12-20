# Day 25 – Git Reset vs Revert & Branching Strategies

## 1. Git Reset

Git reset moves the current branch pointer to an earlier commit. Depending on the reset mode, it also changes the staging area and working directory.

### Three reset modes

#### A. git reset --soft

- Moves HEAD to the specified earlier commit.
- Keeps changes from the removed commit staged.
- Does not modify the working directory.

Command:
```bash
git reset --soft HEAD~1
```

Practical observation:
After resetting from Commit C to Commit B, `git status` showed `reset-practice.txt` under "Changes to be committed".

Use cases:
- Undoing a commit while keeping changes staged.
- Recreating a commit with a different message.
- Combining changes into a new commit.

#### B. git reset --mixed

- Moves HEAD to the specified earlier commit.
- Resets the staging area.
- Keeps changes in the working directory as unstaged modifications.
- This is the default reset mode.

Command:
```bash
git reset --mixed HEAD~1
```

Practical observation:
After resetting from Commit C to Commit B, Git showed `reset-practice.txt` as modified but not staged.

Use cases:
- Undoing a commit while retaining changes for selective staging.
- Reorganising which changes go into a commit.

#### C. git reset --hard

- Moves HEAD backwards.
- Resets the staging area.
- Resets the working directory to match the target commit.
- Discards tracked changes that are overwritten by the reset.

Command:
```bash
git reset --hard HEAD~1
```

Practical observation:
After the hard reset, HEAD pointed to Commit B, Commit C was no longer in the branch history, and the working tree was clean.

Use cases:
- Discarding unwanted local changes.
- Returning a local practice branch to an earlier commit.

**Important:** Hard reset is destructive. Do not use it carelessly, especially when working with shared or important branches.

### Reset comparison

| Behaviour | Soft | Mixed | Hard |
|---|---|---|---|
| Moves HEAD | Yes | Yes | Yes |
| Resets staging area | No | Yes | Yes |
| Resets working directory | No | No | Yes |
| Changes remain staged | Yes | No | No |
| Changes remain in working directory | Yes | Yes | No, if overwritten |

### Should reset be used on pushed commits?

Generally, avoid resetting commits that have already been pushed to a shared branch.

Reset rewrites the branch history and can cause problems for other developers who have already based their work on those commits.

For shared branches, `git revert` is generally safer.

---

## 2. Git Revert

Git revert creates a new commit that reverses the changes introduced by an earlier commit.

Unlike reset, it does not remove the original commit from history.

Command:
```bash
git revert commit-hash
```

### Practical exercise

Created three commits:

| Commit | Description |
|---|---|
| X | Initial feature |
| Y | Add validation |
| Z | Add error handling |

Original history:

```text
Z - Add error handling
Y - Add validation
X - Initial feature
```

First, attempting to revert Y produced a merge conflict because Z had subsequently modified the same file.

Then Z was reverted successfully.

Revert Z created:
`996d3bf Revert "Commit Z - Add error handling"`

After that, Y was reverted successfully.

Revert Y created:
`98de0d2 Revert "Commit Y - Add validation"`

Final history:

```text
98de0d2 Revert "Commit Y - Add validation"
996d3bf Revert "Commit Z - Add error handling"
ac5f3be Commit Z - Add error handling
48676cd Commit Y - Add validation
f2fd278 Commit X - Initial feature
```

Final file content:

```text
Commit X - Initial feature
```

### Important observations

- Original commits Y and Z remained in Git history.
- Git created new commits to reverse their changes.
- Reverting an older commit can produce conflicts when later commits depend on or modify the same content.
- Reverting the later commit first allowed the earlier commit to be reverted cleanly in this exercise.
- A revert conflict must be resolved before continuing the revert operation.

Useful conflict-resolution commands:

```bash
git status
git add filename
git revert --continue
git revert --abort
git revert --skip
```

### Why is revert safer for shared branches?

Revert preserves the existing commit history and adds a new commit to undo unwanted changes.

Other developers do not need to rewrite their local history to accommodate the reversal.

Use:
- `git reset` mainly for correcting local, unpublished history.
- `git revert` for undoing changes in shared or published history.

---

## 3. Reset vs Revert Comparison

| Criteria | git reset | git revert |
|---|---|---|
| What it does | Moves the branch pointer backwards | Creates a new commit reversing earlier changes |
| Removes original commit from current branch history? | Yes, when moving before it | No |
| Creates a new commit? | No | Yes |
| Safe for shared/pushed branches? | Generally avoid | Generally preferred |
| Working directory | Depends on reset mode | Applies inverse changes |
| Typical use | Correcting local mistakes | Undoing shared or published changes |

---

## 4. Git Branching Strategies

A branching strategy defines how developers create, manage, review and merge branches during software development.

It helps teams coordinate development, releases and production fixes.

### A. GitFlow

GitFlow is a structured branching strategy that uses multiple branch types.

#### Main branches

- `main`: Production-ready code.
- `develop`: Integration branch for upcoming development.

#### Supporting branches

- `feature/*`: Individual feature development.
- `release/*`: Release preparation and stabilisation.
- `hotfix/*`: Urgent production fixes.

#### How it works

1. Developers create feature branches from `develop`.
2. Completed features are merged into `develop`.
3. A release branch is created when the upcoming release is ready for testing.
4. Once stable, the release is merged into `main` and back into `develop`.
5. Production fixes are created from `main` using hotfix branches.

#### Simplified flow

```text
main
  |
  +-------------------------- Production releases
  |
develop
  |
  +---- feature/login
  |
  +---- feature/payment
  |
  +---- release/v1.0
  |
  +---- hotfix branches start from main
```

#### Advantages
- Clear separation between production and development.
- Dedicated release and hotfix workflows.
- Useful for scheduled releases and version management.

#### Disadvantages
- More complicated branch management.
- More merging overhead.
- Can slow down delivery for teams shipping continuously.

#### Where it is useful
Projects with scheduled releases, formal testing cycles and multiple supported versions.

---

### B. GitHub Flow

GitHub Flow is a simple branching strategy built around one primary branch and short-lived feature branches.

#### How it works

1. `main` contains stable, deployable code.
2. Developers create feature branches from `main`.
3. Changes are committed and pushed.
4. A Pull Request is opened.
5. The code is reviewed and tested.
6. The branch is merged into `main`.
7. The application can be deployed.

#### Simplified flow

```text
main: A----------D----------F
      \         /           \
feature: B---C               E
```

#### Advantages
- Simple to understand.
- Fewer branches to maintain.
- Pull Requests encourage code review.
- Supports frequent releases and CI/CD.

#### Disadvantages
- Requires reliable automated testing.
- Main must be protected against unstable changes.
- Large unfinished features may require feature flags.

#### Where it is useful
Web applications, SaaS products and teams releasing updates frequently.

---

### C. Trunk-Based Development

Trunk-Based Development focuses on integrating small changes into one shared development branch, generally called `main` or `trunk`.

Developers may commit directly to the trunk or use very short-lived feature branches.

#### How it works

1. Developers work on small changes.
2. Changes are integrated into the trunk frequently.
3. Automated tests validate the changes.
4. Incomplete functionality can be controlled using feature flags.
5. The team maintains an integrated codebase.

#### Simplified flow

```text
                  short-lived branch
                  /               \
main/trunk: A----B-----------------C----D----E
```

#### Feature flags

Feature flags allow developers to merge code while keeping new functionality disabled until it is ready.

Example:

```java
if (featureFlags.isEnabled("newPayment")) {
    showNewPayment();
} else {
    showExistingPayment();
}
```

#### Advantages
- Frequent integration.
- Reduces long-running branch conflicts.
- Supports continuous integration and delivery.
- Encourages small, manageable changes.

#### Disadvantages
- Requires strong automated testing.
- Requires frequent integration and good code quality.
- Feature flags need proper management.
- Developers must keep changes small and compatible.

#### Where it is useful
Teams practising continuous integration and continuous delivery, especially those deploying frequently.

---

## 5. Branching Strategy Comparison

| Criteria | GitFlow | GitHub Flow | Trunk-Based |
|---|---|---|---|
| Complexity | High | Low | Moderate |
| Main branches | Multiple | One primary | One trunk |
| Feature branches | Longer-lived | Short-lived | Very short-lived or none |
| Release process | Structured | Frequent | Continuous |
| Code review | Common | Usually PR-based | Depends on team |
| Best suited for | Scheduled releases | Frequent releases | Continuous integration |

### Which strategy would I choose?

**For a startup shipping quickly: GitHub Flow**

It has a simple workflow, encourages Pull Requests and supports frequent releases.

**For a large team with scheduled releases: GitFlow**

Its dedicated release and hotfix branches provide more structure for managing releases and production fixes.

**For a mature engineering team practising continuous delivery: Trunk-Based Development**

It encourages frequent integration and small changes, reducing long-running branch divergence.

### Real-world open-source example: Kubernetes

Kubernetes uses a release-oriented workflow with release branches alongside its main development branch.

- Main development takes place on the main development branch.
- Release branches support specific versions.
- Pull Requests are used for code review and integration.
- Fixes can be backported to supported release branches.

This is not a pure GitFlow implementation; it combines ongoing development with structured release management.

Repository:
https://github.com/kubernetes/kubernetes

---

## 6. Git Commands Practised

### Reset

```bash
git reset --soft HEAD~1
git reset --mixed HEAD~1
git reset --hard HEAD~1
```

### Revert

```bash
git revert commit-hash
git revert --continue
git revert --abort
git revert --skip
```

### Reflog

```bash
git reflog
git reset --hard HEAD@{1}
```

Use reflog to inspect previous HEAD positions and recover from some accidental local history changes. Check the intended entry before attempting recovery.

### Branching strategies

```bash
git branch
git switch -c feature-name
git merge feature-name
git rebase main
```

---

## 7. Key Learnings

1. Git reset moves the branch pointer and can modify the staging area and working directory.
2. Soft reset keeps changes staged.
3. Mixed reset keeps changes unstaged in the working directory.
4. Hard reset discards affected tracked changes.
5. Git revert creates a new commit to reverse an earlier commit.
6. Revert preserves the original commit in history.
7. Reverting commits can cause conflicts when later changes depend on the target commit.
8. GitFlow provides a structured release workflow.
9. GitHub Flow uses short-lived feature branches and Pull Requests.
10. Trunk-Based Development promotes frequent integration into a shared trunk.
11. `git reflog` can help recover from accidental local history changes.

**Day 25 Status: Completed**
