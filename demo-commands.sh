#!/bin/bash

# Git Workshop Demo Commands
# Save these as quick reference during live demonstration

# Part 1: Repository Initialization
echo "=== Part 1: Git Init ==="
git init
tree .git /F  # Windows
# ls -la .git  # Alternative for other systems

# Part 2: First File and Commit
echo "=== Part 2: First Commit ==="
echo "Hello Git Workshop!" > hello.txt
git add hello.txt
git commit -m "Initial commit: Add hello.txt"

# Inspect objects
echo "=== Inspecting Objects ==="
find .git/objects -type f
# On Windows: Get-ChildItem .git\objects -Recurse

# Get commit hash and examine
COMMIT_HASH=$(git rev-parse HEAD)
echo "Commit hash: $COMMIT_HASH"
git cat-file -t $COMMIT_HASH
git cat-file -p $COMMIT_HASH

# Part 3: Branch Operations
echo "=== Part 3: Branches ==="
git checkout -b feature-branch
echo "Feature content" >> hello.txt
git add hello.txt
git commit -m "Add feature content"

# Part 4: Merge Demonstration
echo "=== Part 4: Merge ==="
git checkout main
echo "Main content" >> hello.txt
git add hello.txt
git commit -m "Add main content"
git merge feature-branch  # This will create a conflict

# Part 5: Object Exploration
echo "=== Part 5: Object Types ==="
for obj in $(find .git/objects -name "*" -type f | cut -c 14- | tr -d /); do
    echo "Object: $obj Type: $(git cat-file -t $obj)"
done