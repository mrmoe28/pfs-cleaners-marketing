# Setup Windows Task Scheduler for 30-minute auto-sync
# Run this script ONCE as Administrator to create the scheduled task

$taskName = "PFS-Marketing-AutoSync"
$scriptPath = "C:\Users\Dell\Desktop\pfs-cleaners-marketing\automations\scripts\auto-sync.ps1"

# Remove existing task if it exists
Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue

# Create the action (run PowerShell script)
$action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`""

# Create trigger: every 30 minutes, indefinitely
$trigger = New-ScheduledTaskTrigger `
    -Once `
    -At (Get-Date) `
    -RepetitionInterval (New-TimeSpan -Minutes 30) `
    -RepetitionDuration (New-TimeSpan -Days 365)

# Create settings
$settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -RunOnlyIfNetworkAvailable

# Register the task
Register-ScheduledTask `
    -TaskName $taskName `
    -Action $action `
    -Trigger $trigger `
    -Settings $settings `
    -Description "Auto-syncs PFS Cleaners marketing repo to GitHub every 30 minutes" `
    -RunLevel Highest

Write-Host "Scheduled task '$taskName' created successfully!"
Write-Host "The repo will sync to GitHub every 30 minutes."
Write-Host ""
Write-Host "To verify: Open Task Scheduler and look for '$taskName'"
Write-Host "To remove: Unregister-ScheduledTask -TaskName '$taskName'"
