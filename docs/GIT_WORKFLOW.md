# Git Workflow Documentation

## Overview

This document explains the Git workflow used in this DevOps project, including branching strategies, commit conventions, and collaboration practices.

## What is Git

Git is a distributed version control system that tracks changes in source code during software development. It allows multiple developers to work on the same project simultaneously without conflicts.

Key features of Git:
- Distributed architecture (every clone is a full repository)
- Branching and merging capabilities
- Commit history tracking
- Collaboration support through remote repositories

## Branching Strategy

This project uses a three-tier branching model:

### 1. Main Branch
- The production branch containing stable, release-ready code
- Only merge from dev branch after thorough testing
- Protected branch requiring pull requests

### 2. Dev Branch
- Integration branch for development work
- Features are merged here before going to main
- Continuous integration runs on this branch

### 3. Feature Branches
- Individual branches for specific features or bug fixes
- Named with prefix: `feature/description` or `bugfix/description`
- Created from dev, merged back to dev

## Workflow Steps

### Starting Development

1. Ensure dev branch is up to date:
   ```bash
   git checkout dev
   git pull origin dev
   ```

2. Create a new feature branch:
   ```bash
   git checkout -b feature/authentication
   ```

### Making Changes

1. Stage your changes:
   ```bash
   git add filename.py
   # or
   git add .
   ```

2. Commit with descriptive message:
   ```bash
   git commit -m "Add user authentication module"
   ```

3. Commit message format:
   - Use present tense ("Add feature" not "Added feature")
   - First line is a summary (50 characters max)
   - Add detailed description if needed after blank line

### Pushing Changes

```bash
git push origin feature/authentication
```

### Creating Pull Requests

1. Push your feature branch to GitHub
2. Open GitHub and navigate to repository
3. Click "Compare & pull request"
4. Set base branch to `dev`
5. Add title and description
6. Request review from team members
7. Merge after approval

## Merge vs Rebase

### Merge
- Combines two branches by creating a merge commit
- Preserves complete history
- Good for: integrating completed features, preserving context

```bash
git checkout dev
git merge feature/authentication
```

### Rebase
- Moves or combines a sequence of commits to a new base commit
- Creates linear history
- Good for: cleaning up local commits before pushing, avoiding merge commits

```bash
git checkout feature/authentication
git rebase dev
```

When to use each:
- Use merge for: Feature branches to dev, dev to main
- Use rebase for: Cleaning up local commits, updating feature branch with latest dev

## Pull Requests

A pull request is a request to merge code from one branch into another. It enables code review and discussion before merging.

Benefits:
- Code review by team members
- Discussion and feedback
- Automated testing integration
- Protected branch enforcement

Process:
1. Create feature branch
2. Make commits
3. Push to remote
4. Open PR on GitHub
5. Address review comments
6. Merge after approval

## Resolving Merge Conflicts

Merge conflicts occur when two branches modify the same file in conflicting ways.

Steps to resolve:

1. When conflict occurs during merge:
   ```bash
   git status  # Shows conflicting files
   ```

2. Open conflicting files and look for conflict markers:
   ```
   <<<<<<< HEAD
   # Your changes
   =======
   # Incoming changes
   >>>>>>> feature-branch
   ```

3. Edit the file to resolve the conflict
4. Remove conflict markers
5. Stage the resolved file:
   ```bash
   git add resolved-file.txt
   ```

6. Complete the merge:
   ```bash
   git commit -m "Resolve merge conflict in file.txt"
   ```

## Git Tags

Tags mark specific points in history as important, typically used for releases.

Types:
- Lightweight: Simple pointer to commit
- Annotated: Full object with metadata (tagger, date, message)

Commands:
```bash
# Create annotated tag
git tag -a v1.0 -m "Version 1.0 release"

# Create lightweight tag
git tag v1.0

# Push tags to remote
git push origin v1.0

# Push all tags
git push origin --tags

# List tags
git tag

# Delete tag
git tag -d v1.0
```

## Git Stash

Stash temporarily saves changes without committing them.

Use cases:
- Switching branches without committing
- Saving work in progress
- Pulling changes with uncommitted work

Commands:
```bash
# Stash current changes
git stash

# Stash with message
git stash push -m "Work on authentication"

# List stashes
git stash list

# Apply most recent stash
git stash apply

# Apply specific stash
git stash apply stash@{1}

# Pop (apply and remove) stash
git stash pop

# Drop specific stash
git stash drop stash@{0}

# Clear all stashes
git stash clear
```

## .gitignore Usage

.gitignore specifies files and directories Git should ignore.

Common patterns for DevOps:
- Environment files (.env)
- Log files (*.log)
- Dependencies (node_modules/, __pycache__/)
- Build artifacts (dist/, build/)
- Secrets (*.pem, *.key)
- IDE files (.vscode/, .idea/)

Syntax:
```
# Ignore all .log files
*.log

# Ignore directory
node_modules/

# But not this specific file
!important.log

# Ignore all .txt in docs/
docs/*.txt

# Ignore everything in temp/
temp/*
```

## Best Practices

1. **Commit often**: Make small, logical commits
2. **Write good messages**: Clear, descriptive commit messages
3. **Use branches**: Never work directly on main or dev
4. **Pull before push**: Always pull latest changes before pushing
5. **Review code**: Use pull requests for all merges
6. **Tag releases**: Mark release versions with tags
7. **Keep .gitignore updated**: Add patterns as project grows
8. **Clean up branches**: Delete merged feature branches

## Interview Questions Reference

### Q1: What is Git
Git is a distributed version control system that tracks code changes, enables collaboration, and maintains complete project history.

### Q2: Difference between merge and rebase
Merge creates a merge commit combining branches. Rebase moves commits to a new base creating linear history. Merge preserves history, rebase creates cleaner history.

### Q3: What is a pull request
A pull request is a mechanism to propose code changes and request review before merging. It enables code review, discussion, and automated testing.

### Q4: How to resolve merge conflicts
Identify conflicting files with git status, open files and resolve conflicts by editing, remove conflict markers, stage resolved files, and complete merge with commit.

### Q5: What are Git tags
Tags are references to specific commits, typically used for releases. They can be lightweight (simple pointer) or annotated (with metadata).

### Q6: What is Git workflow
Git workflow is the branching strategy and collaboration process used by a team. Common workflows include Feature Branch, Gitflow, and Trunk-based development.

### Q7: Explain git stash
Git stash temporarily saves uncommitted changes, allowing you to switch branches or pull updates without committing incomplete work.

### Q8: What is the use of .gitignore
.gitignore tells Git which files to ignore. Used for dependencies, build artifacts, environment files, and secrets that should not be committed.
