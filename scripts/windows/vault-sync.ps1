# Vault Sync: commits, pulls and pushes the vault so GitHub always holds it.
#
# Runs every 15 minutes as the Windows scheduled task "Vault Sync" (register-vault-sync.ps1),
# launched through run-hidden.vbs so no console window flashes.
#
# Why commit AND pull AND push: a pull-only sync leaves notes written on this laptop
# uncommitted, and a dirty tree then blocks the pull, so phone notes stop arriving too.
#
# PowerShell 5.1 safe: no &&, no ||, no ternary, no ??.

$repo = (git -C $PSScriptRoot rev-parse --show-toplevel).Trim()
$agentDir = Join-Path $repo "agent"
if (-not (Test-Path $agentDir)) { New-Item -ItemType Directory -Path $agentDir | Out-Null }
$log   = Join-Path $agentDir "vault-sync.log"
$last  = Join-Path $agentDir "vault-sync.last"
$stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$alert = Join-Path ([Environment]::GetFolderPath("Desktop")) "VAULT SYNC FAILED.txt"

function Write-Log($msg) {
    $now = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $log -Value "$now  $msg"
}

# A silent failure is the worst outcome: the vault looks fine and quietly stops syncing.
# So a failure drops a file on the Desktop that can't be missed; a clean run removes it.
function Fail($reason) {
    Write-Log $reason
    Set-Content -Path $alert -Value @(
        "Vault Sync failed at $stamp",
        "",
        $reason,
        "",
        "This computer and GitHub are NOT in sync.",
        "Open a Claude Code session in the vault and say: the vault sync failed, here is the log.",
        "Log: $log",
        "",
        "This file deletes itself the next time a sync succeeds."
    )
}
function Clear-Alert { if (Test-Path $alert) { Remove-Item $alert -Force } }

# --- 0. One run per slot, and a log that can't grow forever ---------------------------
if (Test-Path $last) {
    $age = (Get-Date) - (Get-Item $last).LastWriteTime
    if ($age.TotalMinutes -lt 10) { exit 0 }
}
Set-Content -Path $last -Value $stamp
if ((Test-Path $log) -and ((Get-Item $log).Length -gt 200KB)) { Move-Item $log "$log.old" -Force }

# --- 1. Commit anything written locally ------------------------------------------------
$dirty = git -C $repo status --porcelain
if ($dirty) {
    $count = ($dirty | Measure-Object -Line).Lines
    git -C $repo add -A
    git -C $repo commit -q -m "vault: $stamp (auto)"
    if ($LASTEXITCODE -ne 0) { Fail "FAILED - could not commit $count local change(s)."; exit 1 }
    Write-Log "committed $count local change(s)"
}

# --- 2. Bring down anything written elsewhere -------------------------------------------
$before = git -C $repo rev-parse HEAD
$pullOut = git -C $repo pull --rebase origin main 2>&1 | Out-String
if ($LASTEXITCODE -ne 0) {
    $why = ($pullOut -replace "\s+", " ").Trim()
    if ($why.Length -gt 400) { $why = $why.Substring(0, 400) }
    Write-Log "git said: $why"
    # Name the conflicted files before aborting; after the abort the evidence is gone.
    $conflicts = git -C $repo diff --name-only --diff-filter=U
    git -C $repo rebase --abort 2>&1 | Out-Null
    $stuck = git -C $repo rev-list --count origin/main..HEAD
    if ($conflicts) {
        Fail "UNSYNCED - the pull conflicted and was aborted. $stuck local commit(s) stuck. Conflicted: $($conflicts -join ', ')"
    } else {
        Fail "UNSYNCED - the pull failed and was aborted. $stuck local commit(s) stuck. See 'git said' in the log."
    }
    exit 1
}
$after = git -C $repo rev-parse HEAD
if ($before -ne $after) { Write-Log "PULLED $before -> $after" }

# --- 3. Send local work up ---------------------------------------------------------------
$ahead = git -C $repo rev-list --count origin/main..HEAD
if ($ahead -gt 0) {
    $pushOut = git -C $repo push origin main 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0) {
        Write-Log ("git said: " + (($pushOut -replace "\s+", " ").Trim()))
        Fail "FAILED - push rejected. $ahead commit(s) are on this computer only."
        exit 1
    }
    Write-Log "PUSHED $ahead commit(s)"
}

Clear-Alert
if (-not $dirty -and $before -eq $after -and $ahead -eq 0) { Write-Log "no change" }
$left = git -C $repo rev-list --count origin/main..HEAD
if ($left -gt 0) { Write-Log "WARNING - $left local commit(s) still not on origin/main" }
