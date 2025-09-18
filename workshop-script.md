# Git Internals Workshop Script

## 30-Minute Live Demonstration Guide

### Overview

This script is designed for a live demonstration showing Git's internal workings to developers with basic Git knowledge. The session will be conducted with VS Code and a terminal side by side.

---

## Part 1: Git Init and .git Folder Structure (5 minutes)

### 1.1 Initialize Repository

```powershell
# Start in an empty folder
git init
```

**Explanation**: "Git creates a `.git` folder that contains all the repository data. Let's explore what's inside."

### 1.2 Explore Initial .git Structure

```powershell
# Show the .git folder structure
tree .git /F
# Or use: Get-ChildItem .git -Recurse
```

**Key Points to Highlight**:

- `HEAD` file - points to current branch
- `config` file - repository configuration
- `objects/` folder - where Git stores all data
- `refs/` folder - stores branch and tag references
- `hooks/` folder - Git hooks for automation

### 1.3 Examine Initial Files

```powershell
# Show HEAD content
Get-Content .git\HEAD

# Show config content
Get-Content .git\config
```

**Explanation**: "HEAD tells us which branch we're on. Config stores repository settings."

---

## Part 2: Creating and Tracking Files (8 minutes)

### 2.1 Create First File

```powershell
# Create a simple file
"Hello Git Workshop!" > hello.txt

# Check status
git status
```

**Explanation**: "Git sees the file but isn't tracking it yet. It's in the 'working directory'."

### 2.2 Stage the File

```powershell
# Add to staging area
git add hello.txt

# Check status again
git status
```

**Explanation**: "Now the file is in the 'staging area' (index). Let's see what Git did internally."

### 2.3 Examine Git Objects After Staging

```powershell
# List objects directory
Get-ChildItem .git\objects -Recurse

# The file content is now stored as a blob object
# Find the object hash and examine it
$hash = (Get-ChildItem .git\objects\*\* | Select-Object -First 1).Name
$folder = (Get-ChildItem .git\objects\* | Select-Object -First 1).Name
git cat-file -t "$folder$hash"
git cat-file -p "$folder$hash"
```

**Key Concepts**:

- Blob object contains file content
- Hash is SHA-1 of content
- Objects are compressed and stored in `.git/objects`

### 2.4 First Commit

```powershell
# Configure user (if not already done)
git config user.name "Workshop Demo"
git config user.email "demo@workshop.com"

# Make the commit
git commit -m "Initial commit: Add hello.txt"

# Check status
git status
```

### 2.5 Examine Commit Objects

```powershell
# List all objects now
Get-ChildItem .git\objects -Recurse

# Find the commit object (different from blob)
git log --oneline
$commitHash = git rev-parse HEAD

# Examine the commit object
git cat-file -t $commitHash
git cat-file -p $commitHash
```

**Explanation**: "A commit object contains:

- Tree hash (snapshot of files)
- Author and committer info
- Commit message
- Parent commit(s) - none for first commit"

### 2.6 Examine Tree Object

```powershell
# Get tree hash from commit and examine it
$treeHash = git cat-file -p HEAD | Select-String "tree" | ForEach-Object { $_.ToString().Split()[1] }
git cat-file -t $treeHash
git cat-file -p $treeHash
```

**Explanation**: "Tree objects represent directory structure. They contain:

- File permissions
- Object type (blob for files)
- Hash of the content
- Filename"

---

## Part 3: Branches and References (7 minutes)

### 3.1 Create a Branch

```powershell
# Create and switch to new branch
git checkout -b feature-branch

# Examine what happened
Get-Content .git\HEAD
Get-Content .git\refs\heads\main
Get-Content .git\refs\heads\feature-branch
```

**Explanation**: "Branches are just pointers to commits. HEAD points to the current branch."

### 3.2 Make Changes on Branch

```powershell
# Modify the file
"Hello Git Workshop!`nFeature branch addition!" > hello.txt

# Add and commit
git add hello.txt
git commit -m "Add feature branch content"

# Show branch divergence
git log --oneline --graph --all
```

### 3.3 Examine Branch Objects

```powershell
# Compare branch references
Get-Content .git\refs\heads\main
Get-Content .git\refs\heads\feature-branch

# Show commit differences
git cat-file -p main
git cat-file -p feature-branch
```

**Key Points**:

- Branches are lightweight (just 41 bytes)
- Each commit points to its parent
- Git tracks history through parent references

---

## Part 4: Merges and Internals (8 minutes)

### 4.1 Create Merge Scenario

```powershell
# Switch to main and add different content
git checkout main
"Hello Git Workshop!`nMain branch addition!" > hello.txt
git add hello.txt
git commit -m "Add main branch content"

# Show the divergent history
git log --oneline --graph --all
```

### 4.2 Perform Merge

```powershell
# Merge feature branch into main
git merge feature-branch
# This will create a merge conflict - perfect for demonstration!

# Show conflict in file
Get-Content hello.txt

# Resolve conflict manually in VS Code
# Then complete merge
git add hello.txt
git commit -m "Merge feature-branch into main"
```

### 4.3 Examine Merge Commit

```powershell
# Look at merge commit structure
$mergeHash = git rev-parse HEAD
git cat-file -p $mergeHash

# Show it has TWO parent commits
git log --oneline --graph --all
```

**Explanation**: "Merge commits have multiple parents. This is how Git maintains history of both branches."

### 4.4 Compare with Rebase (if time allows)

```powershell
# Create another branch for rebase demo
git checkout -b rebase-demo HEAD~3
"Rebase demo content" > rebase.txt
git add rebase.txt
git commit -m "Add rebase demo file"

# Switch back to main and rebase
git checkout main
git rebase rebase-demo

# Show linear history
git log --oneline --graph
```

---

## Part 5: Advanced Git Objects (2 minutes)

### 5.1 Explore All Object Types

```powershell
# Count different object types
Get-ChildItem .git\objects\*\* | ForEach-Object { 
    $hash = $_.Directory.Name + $_.Name
    $type = git cat-file -t $hash
    Write-Output "$type : $hash"
} | Group-Object | Select-Object Name, Count
```

### 5.2 Hash Demonstration

```powershell
# Show how Git generates hashes
$content = "Hello Git Workshop!"
$blob = "blob " + $content.Length + "`0" + $content
$hash = (Get-FileHash -InputStream ([System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes($blob))) -Algorithm SHA1).Hash.ToLower()
Write-Output "Calculated hash: $hash"

# Compare with Git's hash
"$content" | git hash-object --stdin
```

**Explanation**: "Git hashes include object type and length, ensuring content integrity."

---

## Quick Reference Commands for Live Demo

### Essential Commands

```powershell
# File system exploration
tree .git /F
Get-ChildItem .git -Recurse

# Git object inspection
git cat-file -t <hash>    # Show object type
git cat-file -p <hash>    # Show object content
git cat-file -s <hash>    # Show object size

# Reference inspection
Get-Content .git\HEAD
Get-Content .git\refs\heads\<branch-name>

# Hash utilities
git rev-parse <reference>
git hash-object --stdin
```

### Troubleshooting Tips

- If `.git` folder isn't visible in VS Code, enable "Show Hidden Files"
- Use `git log --oneline --graph --all` for visual history
- If commands fail, ensure you're in the repository root
- Keep PowerShell and VS Code side by side for best effect

---

## Workshop Wrap-up Points

1. **Git is a Content-Addressable File System**: Everything is stored by hash
2. **Three Object Types**: Blobs (files), Trees (directories), Commits (snapshots)
3. **Branches are Cheap**: Just pointers to commits
4. **History is Immutable**: Changing history creates new objects
5. **Everything is Local**: Most operations work on local objects

## Next Steps for Attendees

- Practice with `git cat-file` on their own repositories
- Explore `.git/objects` in their projects
- Understand why Git operations are so fast (local objects)
- Learn more about Git hooks and configuration
