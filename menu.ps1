# Interactive menu. Start it by double-clicking Start-Here.bat.
$regDir = Join-Path $PSScriptRoot '1. Registry Edits'
$hostsScript = Join-Path $PSScriptRoot '2. Hosts Blocker\hosts-blocker.ps1'
$policyKey = 'HKLM\Software\Policies\Microsoft\Edge'

function Confirm-Step([string[]]$Lines, [string]$Word = 'y') {
    Write-Host ''
    $Lines | ForEach-Object { Write-Host "  $_" }
    Write-Host ''
    $answer = Read-Host "  Type $Word to continue, or press Enter to go back"
    return $answer.Trim() -eq $Word
}

function Backup-Policies {
    reg.exe query $policyKey *> $null
    if ($LASTEXITCODE -ne 0) { return $true }   # nothing there yet
    $dir = Join-Path $PSScriptRoot 'backups'
    New-Item -ItemType Directory -Force $dir | Out-Null
    $file = Join-Path $dir ('edge-policies_{0}.reg' -f (Get-Date -Format 'yyyyMMdd_HHmmss_fff'))
    reg.exe export $policyKey $file /y | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Host '  Could not back up your current settings.' -ForegroundColor Red; return $false }
    Write-Host "  Your current Edge settings were saved to: $file"
    return $true
}

function Add-Settings([string]$Name) {
    if (-not (Backup-Policies)) { return }
    reg.exe import (Join-Path $regDir $Name)
    if ($LASTEXITCODE -eq 0) {
        Write-Host '  Done. Close all Edge windows and open Edge again.' -ForegroundColor Green
    }
    else { Write-Host '  That did not work. Nothing may have changed.' -ForegroundColor Red }
}

function Set-Hosts([string]$Action) {
    try { & $hostsScript -Action $Action }
    catch { Write-Host "  That did not work: $($_.Exception.Message)" -ForegroundColor Red }
}

while ($true) {
    Write-Host ''
    Write-Host '  ================ EDGE DEBLOAT ================' -ForegroundColor Cyan
    Write-Host '   1. Clean up Edge (start here)'
    Write-Host '  1b. Stronger lock: block account login in every profile'
    Write-Host '  2a. Add ad blocker (uBlock Origin Lite)'
    Write-Host '  2b. Add SponsorBlock (skips sponsor parts in YouTube)'
    Write-Host '  2c. Add Bitwarden (password manager)'
    Write-Host '   3. Turn sign-in, sync and Drive back on'
    Write-Host '   4. Block Microsoft ad and tracking addresses (whole PC)'
    Write-Host '   5. Unblock those addresses'
    Write-Host '   6. UNDO everything'
    Write-Host '   7. Turn off security protections (not recommended)' -ForegroundColor Yellow
    Write-Host '   8. Open the guide'
    Write-Host '   0. Exit'
    Write-Host ''
    $choice = Read-Host '  Type a choice (like 1 or 2a) and press Enter'
    if ($null -eq $choice) { break }
    switch ($choice.Trim()) {
        '1' { if (Confirm-Step 'Turns off Edge sign-in, sync, shopping, news and spell checking.',
                'Back up your Edge profile first (see the guide): it may be deleted.',
                'Edge will say "Managed by your organization".') { Add-Settings 'Edge_Debloat.reg' } }
        '1b' { if (Confirm-Step 'Refuses every Microsoft account login in Edge, signs out profiles that are signed in,','and stops new profiles being added. Use after option 1. Undo with option 3 or 6.') { Add-Settings 'Optional_Strict_SignIn_Block.reg' } }
        '2a' { if (Confirm-Step 'Installs the ad blocker. You cannot remove it in Edge until you undo.') { Add-Settings 'Add_AdBlocker.reg' } }
        '2b' { if (Confirm-Step 'Installs SponsorBlock. You cannot remove it in Edge until you undo.') { Add-Settings 'Add_SponsorBlock.reg' } }
        '2c' { if (Confirm-Step 'Installs Bitwarden. You cannot remove it in Edge until you undo.') { Add-Settings 'Add_Bitwarden.reg' } }
        '3' { if (Confirm-Step 'Turns sign-in, sync and Drive back on. Use after option 1.') { Add-Settings 'Restore_SignIn_Sync_Drive.reg' } }
        '4' { if (Confirm-Step 'Affects every program on this PC. A backup of the hosts file is made.') { Set-Hosts Install } }
        '5' { Set-Hosts Remove }
        '6' { if (Confirm-Step 'Removes the settings and blocked addresses added by this kit.') {
                Add-Settings 'Undo_Edge_Debloat.reg'
                Set-Hosts Remove
            } }
        '7' { if (Confirm-Step 'RISK: turns off scam, download and leaked-password protection,',
                'and Edge stops saving passwords. Export your passwords first.' 'YES') { Add-Settings 'Optional_Disable_Security.reg' } }
        '8' { Start-Process explorer.exe -ArgumentList ('"{0}"' -f (Join-Path $PSScriptRoot 'guide.html')) }
        '0' { exit 0 }
        default { Write-Host '  Please type one of the choices shown.' }
    }
}
