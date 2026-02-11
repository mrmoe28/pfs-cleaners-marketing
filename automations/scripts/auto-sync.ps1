# PFS Cleaners Marketing - Auto-Sync to GitHub
# Runs every 30 minutes via Windows Task Scheduler
# PowerShell Script

$repoPath = "C:\Users\Dell\Desktop\pfs-cleaners-marketing"
$logFile = "$repoPath\automations\scripts\sync-log.txt"
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

function Write-Log {
    param([string]$message)
    $logEntry = "[$timestamp] $message"
    Add-Content -Path $logFile -Value $logEntry
    Write-Host $logEntry
}

try {
    # Navigate to repo
    Set-Location $repoPath

    # Check for changes
    $status = git status --porcelain

    if ($status) {
        Write-Log "Changes detected. Starting sync..."

        # Stage all changes
        git add -A

        # Create commit with timestamp
        $commitMsg = "Auto-sync: Campaign updates - $timestamp"
        git commit -m $commitMsg

        # Push to remote
        git push origin main

        Write-Log "SUCCESS: Changes pushed to GitHub."
    }
    else {
        Write-Log "No changes detected. Skipping sync."
    }
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
}
