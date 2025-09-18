# Git Workshop PowerShell Commands
# Windows PowerShell specific commands for the workshop

# Part 1: Repository Setup
Write-Host "=== Initializing Git Repository ===" -ForegroundColor Green
git init
tree .git /F

# Part 2: File Operations
Write-Host "=== Creating and Tracking Files ===" -ForegroundColor Green
"Hello Git Workshop!" | Out-File -Encoding UTF8 hello.txt
git status
git add hello.txt
git status

# Configure Git user
git config user.name "Workshop Demo"
git config user.email "demo@workshop.com"
git commit -m "Initial commit: Add hello.txt"

# Part 3: Object Inspection
Write-Host "=== Examining Git Objects ===" -ForegroundColor Green
Get-ChildItem .git\objects -Recurse -File
$commitHash = git rev-parse HEAD
Write-Host "Current commit: $commitHash" -ForegroundColor Yellow
git cat-file -t $commitHash
git cat-file -p $commitHash

# Get tree hash and examine
$treeInfo = git cat-file -p $commitHash | Select-String "tree"
$treeHash = ($treeInfo -split " ")[1]
Write-Host "Tree hash: $treeHash" -ForegroundColor Yellow
git cat-file -p $treeHash

# Part 4: Branch Operations
Write-Host "=== Working with Branches ===" -ForegroundColor Green
git checkout -b feature-branch
"Hello Git Workshop!`nFeature addition!" | Out-File -Encoding UTF8 hello.txt
git add hello.txt
git commit -m "Add feature content"

# Show references
Write-Host "Branch references:" -ForegroundColor Yellow
Get-Content .git\refs\heads\main
Get-Content .git\refs\heads\feature-branch

# Part 5: Merge Scenario
Write-Host "=== Merge Demonstration ===" -ForegroundColor Green
git checkout main
"Hello Git Workshop!`nMain branch addition!" | Out-File -Encoding UTF8 hello.txt
git add hello.txt
git commit -m "Add main content"

Write-Host "About to merge - this will create a conflict!" -ForegroundColor Red
git log --oneline --graph --all
git merge feature-branch

# Part 6: Object Analysis
Write-Host "=== Analyzing All Objects ===" -ForegroundColor Green
Get-ChildItem .git\objects\*\* | ForEach-Object {
  $folder = $_.Directory.Name
  $file = $_.Name
  $hash = "$folder$file"
  $type = git cat-file -t $hash
  Write-Host "$type : $hash" -ForegroundColor Cyan
}

# Hash demonstration
Write-Host "=== Hash Calculation Demo ===" -ForegroundColor Green
$content = "Hello Git Workshop!"
$blobContent = "blob $($content.Length)`0$content"
$bytes = [System.Text.Encoding]::UTF8.GetBytes($blobContent)
$sha1 = [System.Security.Cryptography.SHA1]::Create()
$hash = [System.BitConverter]::ToString($sha1.ComputeHash($bytes)).Replace("-", "").ToLower()
Write-Host "Calculated SHA1: $hash" -ForegroundColor Yellow
Write-Host "Git's hash: $($content | git hash-object --stdin)" -ForegroundColor Yellow