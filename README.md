# Git Internals Workshop

Welcome to the Git Internals Workshop! This repository contains everything you need to conduct a comprehensive 30-minute demonstration of Git's internal workings.

## Workshop Overview

This workshop is designed for developers with basic Git knowledge who want to understand how Git works under the hood. The session shows the `.git` folder structure, object types, and internal mechanisms through hands-on demonstrations.

## Prerequisites

- **Audience**: Developers familiar with basic Git commands (`git add`, `git commit`, `git push`, etc.)
- **Setup**: VS Code and PowerShell/Terminal side by side
- **Time**: 30 minutes (can be extended to 60 minutes with additional exercises)
- **Git Version**: Any modern Git version (2.20+)

## Workshop Structure

### Part 1: Git Init and Repository Structure (5 minutes)

- Initialize a new repository
- Explore the `.git` folder structure
- Understand core Git files (`HEAD`, `config`, `objects/`, `refs/`)

### Part 2: Creating and Tracking Files (8 minutes)

- Create first file and examine Git's response
- Stage files and understand the index
- Make first commit and explore commit objects
- Deep dive into blob, tree, and commit objects using `git cat-file`

### Part 3: Branches and References (7 minutes)

- Create branches and understand branch pointers
- Examine how HEAD and refs work
- Show the lightweight nature of branches

### Part 4: Merges and Advanced Operations (8 minutes)

- Create merge conflicts intentionally
- Examine merge commit objects
- Compare merge vs. rebase (if time allows)
- Show how Git maintains history

### Part 5: Object Deep Dive (2 minutes)

- Explore all object types in the repository
- Demonstrate hash calculation
- Show content-addressable storage concept

## Files in This Repository

### Core Workshop Materials

- **`workshop-script.md`** - Complete step-by-step script for the instructor
- **`README.md`** - This file, with workshop overview and setup instructions

### Demo Scripts and Utilities

- **`demo-commands.ps1`** - PowerShell commands ready to copy/paste during demo
- **`demo-commands.sh`** - Bash equivalent for Linux/Mac environments
- **`git-inspector.ps1`** - Utility script to explore Git objects interactively
- **`sample-code.py`** - Sample file to be created and modified during demo

### Configuration

- **`.github/copilot-instructions.md`** - GitHub Copilot workspace configuration

## Quick Start Guide

1. **Open VS Code** in an empty folder
2. **Open PowerShell** terminal alongside VS Code
3. **Follow the script** in `workshop-script.md`
4. **Use demo commands** from `demo-commands.ps1` for quick reference

## Live Demonstration Tips

### Before You Begin

- Ensure VS Code shows hidden files (`.git` folder visibility)
- Have PowerShell configured with appropriate permissions
- Test commands in advance to ensure smooth flow
- Consider using a larger font size for screen sharing

### During the Workshop

- **Go Slow**: Give attendees time to process concepts
- **Be Interactive**: Ask questions about what they think will happen
- **Show, Don't Tell**: Let them see Git's responses in real-time
- **Use Analogies**: Compare Git objects to file system concepts
- **Handle Questions**: Be prepared for "why does Git do X?" questions

### Key Commands to Emphasize

```powershell
# Object inspection (most important commands)
git cat-file -t <hash>    # Show object type
git cat-file -p <hash>    # Show object content
git cat-file -s <hash>    # Show object size

# Repository exploration
tree .git /F              # Show .git structure (Windows)
Get-Content .git\HEAD     # Show current branch reference
git rev-parse HEAD        # Get current commit hash
git log --oneline --graph --all  # Visual history

# Hash utilities
git hash-object --stdin   # Hash content like Git does
```

## Extended Workshop (60 minutes)

If you have additional time, consider adding:

### Advanced Topics (30 more minutes)

- **Git Hooks**: Show `.git/hooks` and create a simple pre-commit hook
- **Reflog**: Demonstrate how Git tracks reference changes
- **Pack Files**: Show how Git optimizes storage with `git gc`
- **Remote Tracking**: Add a remote and show remote references
- **Cherry-picking**: Show how commits can be applied to different branches
- **Interactive Rebase**: Demonstrate history rewriting

### Hands-on Exercises

- Have attendees explore their own repositories with `git cat-file`
- Create scenarios where they predict object creation
- Challenge them to find specific objects in `.git/objects`

## Troubleshooting Common Issues

### Windows-Specific Issues

- **Hidden files**: Enable "Show hidden files" in VS Code
- **PowerShell execution**: May need `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
- **Line endings**: Use `git config core.autocrlf false` for consistent demos

### Cross-Platform Notes

- Replace `tree .git /F` with `find .git -type f` on Linux/Mac
- Replace `Get-Content` with `cat` on Linux/Mac
- PowerShell Core works on all platforms

### Git Configuration

```powershell
# Minimal required config for demo
git config user.name "Workshop Demo"
git config user.email "demo@workshop.com"
git config core.autocrlf false  # Consistent line endings
```

## Learning Outcomes

After this workshop, attendees will understand:

1. **Git's Storage Model**: How Git stores data as objects in a content-addressable system
2. **Object Types**: The relationship between blobs, trees, commits, and tags
3. **Branch Mechanics**: Why branches are lightweight and how references work
4. **Merge vs. Rebase**: The internal differences and when to use each
5. **Hash-Based Integrity**: How Git ensures data integrity through SHA-1 hashes
6. **Performance Insights**: Why Git operations are fast (local objects, efficient structure)

## Additional Resources

### Further Reading

- [Pro Git Book - Git Internals](https://git-scm.com/book/en/v2/Git-Internals-Plumbing-and-Porcelain)
- [Git Documentation - git-cat-file](https://git-scm.com/docs/git-cat-file)
- [GitHub Blog - Git's Object Store](https://github.blog/2020-12-17-commits-are-snapshots-not-diffs/)

### Advanced Tools

- **`gitk`** - Graphical commit browser
- **`git show-branch`** - Text-based branch visualization  
- **`git fsck`** - File system check for Git objects
- **`git count-objects`** - Repository statistics

## Feedback and Improvements

This workshop is designed to be adapted. Consider:

- Recording attendee questions for future improvements
- Adjusting timing based on audience engagement
- Adding company-specific examples
- Creating follow-up advanced sessions

## Workshop Variations

### For Beginner Teams (Focus on Basics)

- Spend more time on basic concepts
- Skip advanced merge/rebase topics
- Focus on "why Git is different from other VCS"

### For Advanced Teams (Deep Technical)

- Add pack file exploration
- Show Git protocol internals
- Discuss Git's distributed architecture
- Explore performance optimizations

### For Large Teams (Interactive Format)

- Break into smaller groups for exercises
- Have multiple instructors
- Create hands-on challenges
- Use breakout rooms for Q&A

---

## License and Usage

This workshop material is provided for educational purposes. Feel free to adapt and modify for your team's needs.

**Created for Git internals education - Happy Git learning! 🚀**
