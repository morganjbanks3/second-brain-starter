# Registers the "Vault Sync" scheduled task: every 15 minutes, hidden, as the logged-in user.
#
# Run from an ORDINARY PowerShell, never "Run as administrator": an elevated registration gives
# the task an admin-only ACL and locks every later session out of fixing it.
#
# Not "run whether logged on or not": that mode can't reach the GitHub token Git Credential
# Manager stores, so the push would fail silently.
#
# Usage:  powershell -NoProfile -ExecutionPolicy Bypass -File scripts\windows\register-vault-sync.ps1

$here   = $PSScriptRoot
$vbs    = Join-Path $here "run-hidden.vbs"
$script = Join-Path $here "vault-sync.ps1"

$action = New-ScheduledTaskAction -Execute "wscript.exe" `
    -Argument "`"$vbs`" `"powershell.exe`" `"-NoProfile`" `"-ExecutionPolicy`" `"Bypass`" `"-File`" `"$script`""

$atLogon = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$atLogon.Repetition = (New-ScheduledTaskTrigger -Once -At (Get-Date) `
    -RepetitionInterval (New-TimeSpan -Minutes 15)).Repetition

$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -MultipleInstances IgnoreNew `
    -ExecutionTimeLimit (New-TimeSpan -Minutes 5) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries

Register-ScheduledTask -TaskName "Vault Sync" -Action $action -Trigger $atLogon `
    -Settings $settings -Description "Commit, pull and push the vault every 15 minutes." -Force | Out-Null

Start-ScheduledTask -TaskName "Vault Sync"
Start-Sleep -Seconds 8
$info = Get-ScheduledTaskInfo -TaskName "Vault Sync"
"Vault Sync registered. Last result: $($info.LastTaskResult) (0 means it worked)."
"Check the log: agent\vault-sync.log should have a new line."
