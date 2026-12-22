# Day 26 – GitHub CLI: Manage GitHub from Your Terminal

## 1. Introduction

GitHub CLI (`gh`) is a command-line tool that allows developers to interact with GitHub directly from the terminal without constantly switching to the browser.

It supports repository management, issues, pull requests, GitHub Actions, releases, Gists, API access, and more.

## 2. Installation and Authentication

Installed GitHub CLI on Ubuntu using Snap:

```bash
sudo snap install gh --classic
```

Verified installation:

```bash
gh version
```

Authenticated with GitHub:

```bash
gh auth login
gh auth status
```

Verified the authenticated GitHub username:

```bash
gh api user --jq .login
```

**Key learning:** GitHub CLI supports browser-based authentication and token-based authentication. Authentication allows the CLI to perform actions according to the granted permissions.

## 3. Repository Management

Created a public practice repository:

`manavstien/day26-gh-cli-practice`

Useful commands:

```bash
gh repo create
gh repo clone OWNER/REPOSITORY
gh repo view
gh repo list
gh repo view --web
```

Repository information can also be retrieved in JSON format:

```bash
gh repo view --json name,description,isPrivate,url
```

## 4. Issue Management

Created, listed, and closed an issue using GitHub CLI.

```bash
gh issue create
gh issue list
gh issue view ISSUE_NUMBER
gh issue close ISSUE_NUMBER
gh issue list --state all
```

**Key learning:** Issues help teams track bugs, tasks, feature requests, and discussions.

## 5. Pull Request Management

Created a feature branch, added a notes file, committed the changes, pushed the branch, and created a pull request.

Useful commands:

```bash
gh pr create
gh pr list
gh pr view PR_NUMBER
gh pr diff PR_NUMBER
gh pr checks PR_NUMBER
gh pr merge PR_NUMBER --merge
```

Other merge strategies:

```bash
gh pr merge PR_NUMBER --squash
gh pr merge PR_NUMBER --rebase
```

**Key learning:** Pull requests allow code changes to be reviewed and discussed before merging into the main branch.

## 6. GitHub Actions and Workflow Monitoring

Explored workflows and execution history in the public Kubernetes repository.

```bash
gh workflow list --repo kubernetes/kubernetes
gh run list --repo kubernetes/kubernetes
gh run view RUN_ID --repo kubernetes/kubernetes
gh run view RUN_ID --repo kubernetes/kubernetes --json status,conclusion,jobs
```

Additional commands:

```bash
gh run watch RUN_ID
gh run view RUN_ID --log
gh workflow run WORKFLOW_NAME
```

**Key learning:** GitHub CLI can be used to monitor automation, inspect workflow runs, review job results, and trigger workflows.

## 7. GitHub API Access

GitHub CLI provides access to the GitHub REST API.

```bash
gh api user
gh api repos/OWNER/REPOSITORY
gh api user --jq .login
```

The `--jq` option helps extract specific values from JSON responses.

## 8. Gists and Releases

Gists are useful for sharing code snippets and small files.

```bash
gh gist list
gh gist create FILE_NAME --public
```

Release management:

```bash
gh release list --repo OWNER/REPOSITORY
gh release view --repo OWNER/REPOSITORY
```

**Key learning:** Releases provide versioned distributions of software, while Gists provide a convenient way to share snippets.

## 9. Aliases and Repository Search

Created a custom shortcut for listing pull requests:

```bash
gh alias set prs 'pr list'
gh prs
gh alias list
```

Searched repositories:

```bash
gh search repos "devops" --limit 10
gh search repos "devops" --language shell --limit 10
```

**Key learning:** Aliases reduce repetitive typing, and repository search helps discover projects and learning resources.

## 10. Practical Observations

- GitHub CLI can manage most common GitHub activities without opening a browser.
- Issues and pull requests share a numbering sequence within a repository.
- A merged pull request no longer appears in the default open PR list.
- GitHub Actions run results can be inspected directly from the terminal.
- The GitHub API provides access to structured repository and account information.
- Public Gists should never contain credentials, tokens, or confidential information.

## 11. Day 26 Summary

Successfully installed and authenticated GitHub CLI, created and cloned a repository, managed an issue, created and merged a pull request, explored GitHub Actions, inspected releases, accessed the GitHub API, created a custom alias, and searched repositories.

**Day 26 completed – GitHub CLI fundamentals and practical usage.**
