# Git Object Inspector Utility
# PowerShell script to help explore Git objects during the workshop

param(
  [string]$ObjectHash,
  [switch]$ListAll,
  [switch]$ShowStats
)

function Show-GitObject {
  param([string]$Hash)
    
  if (-not $Hash) {
    Write-Host "Please provide an object hash" -ForegroundColor Red
    return
  }
    
  $type = git cat-file -t $Hash 2>$null
  if (-not $type) {
    Write-Host "Invalid object hash: $Hash" -ForegroundColor Red
    return
  }
    
  Write-Host "=== Git Object Analysis ===" -ForegroundColor Green
  Write-Host "Hash: $Hash" -ForegroundColor Yellow
  Write-Host "Type: $type" -ForegroundColor Cyan
  Write-Host "Size: $(git cat-file -s $Hash) bytes" -ForegroundColor Magenta
  Write-Host ""
  Write-Host "Content:" -ForegroundColor White
  git cat-file -p $Hash
  Write-Host ""
}

function Show-AllObjects {
  Write-Host "=== All Git Objects in Repository ===" -ForegroundColor Green
    
  $objects = @()
  Get-ChildItem .git\objects\*\* -File | ForEach-Object {
    $folder = $_.Directory.Name
    $file = $_.Name
    $hash = "$folder$file"
    $type = git cat-file -t $hash 2>$null
    if ($type) {
      $size = git cat-file -s $hash
      $objects += [PSCustomObject]@{
        Hash = $hash
        Type = $type
        Size = $size
      }
    }
  }
    
  $objects | Sort-Object Type, Hash | Format-Table -AutoSize
    
  if ($ShowStats) {
    Write-Host "`n=== Object Statistics ===" -ForegroundColor Green
    $stats = $objects | Group-Object Type | Select-Object Name, Count, @{Name = "TotalSize"; Expression = { ($_.Group | Measure-Object Size -Sum).Sum } }
    $stats | Format-Table -AutoSize
  }
}

function Show-CommitGraph {
  Write-Host "=== Commit Graph ===" -ForegroundColor Green
  git log --oneline --graph --all --decorate
}

function Show-References {
  Write-Host "=== Git References ===" -ForegroundColor Green
  Write-Host "HEAD: $(Get-Content .git\HEAD)" -ForegroundColor Yellow
    
  Write-Host "`nBranches:" -ForegroundColor Cyan
  Get-ChildItem .git\refs\heads -ErrorAction SilentlyContinue | ForEach-Object {
    $branch = $_.Name
    $hash = Get-Content $_.FullName
    Write-Host "  $branch -> $hash"
  }
    
  Write-Host "`nTags:" -ForegroundColor Cyan
  Get-ChildItem .git\refs\tags -ErrorAction SilentlyContinue | ForEach-Object {
    $tag = $_.Name
    $hash = Get-Content $_.FullName
    Write-Host "  $tag -> $hash"
  }
}

# Main execution
if ($ListAll) {
  Show-AllObjects
}
elseif ($ObjectHash) {
  Show-GitObject -Hash $ObjectHash
}
else {
  Write-Host "Git Object Inspector" -ForegroundColor Green
  Write-Host "Usage:" -ForegroundColor White
  Write-Host "  .\git-inspector.ps1 -ObjectHash <hash>  # Examine specific object"
  Write-Host "  .\git-inspector.ps1 -ListAll            # List all objects"
  Write-Host "  .\git-inspector.ps1 -ListAll -ShowStats # List all objects with statistics"
  Write-Host ""
    
  if (Test-Path .git) {
    Show-References
    Write-Host ""
    Show-CommitGraph
    Write-Host ""
    Write-Host "Recent objects:" -ForegroundColor Cyan
    Show-AllObjects | Select-Object -First 5
  }
  else {
    Write-Host "Not in a Git repository" -ForegroundColor Red
  }
}