param(
    [ValidateSet('Install', 'Remove')][string]$Action = 'Install',
    [string]$HostsPath = "$env:SystemRoot\System32\drivers\etc\hosts"
)
$ErrorActionPreference = 'Stop'
$begin = '## Added by categorized_microsoft_hosts installer'
$end = '## End categorized_microsoft_hosts'

# Everything in the hosts file except blocks added by this tool.
$kept = [System.Collections.Generic.List[string]]::new()
$inBlock = $false
$found = $false
foreach ($line in @(Get-Content -LiteralPath $HostsPath)) {
    if ($line -eq $begin) {
        $inBlock = $true
        $found = $true
        # drop the blank line written before the block
        if ($kept.Count -and $kept[$kept.Count - 1] -eq '') { $kept.RemoveAt($kept.Count - 1) }
        continue
    }
    if ($inBlock) {
        if ($line -eq $end) { $inBlock = $false; continue }
        if ($line -match '^\s*0\.0\.0\.0\s+\S+') { continue }
        $inBlock = $false
    }
    $kept.Add($line)
}

$entries = @()
if ($Action -eq 'Install') {
    $source = Join-Path $PSScriptRoot 'categorized_microsoft_hosts.txt'
    $entries = @(Get-Content -LiteralPath $source | Where-Object { $_ -match '^\s*0\.0\.0\.0\s+\S+' })
    if (-not $entries) { Write-Host 'No entries are enabled in categorized_microsoft_hosts.txt. Nothing changed.'; exit 0 }
}
elseif (-not $found) { Write-Host 'No installed block found. Nothing changed.'; exit 0 }

$backup = '{0}.backup_{1}' -f $HostsPath, (Get-Date -Format 'yyyyMMdd_HHmmss')
Copy-Item -LiteralPath $HostsPath -Destination $backup

$new = @($kept)
if ($entries) { $new += @('', $begin) + $entries + @($end) }
Set-Content -LiteralPath $HostsPath -Value $new -Encoding Default

Write-Host "Backup: $backup"
if ($Action -eq 'Install') { Write-Host "Installed $($entries.Count) entries." }
else { Write-Host 'Removed the installed entries.' }
if (-not $PSBoundParameters.ContainsKey('HostsPath')) { ipconfig /flushdns | Out-Null }
