# Scans the published Orrery installers, and each part of them, with Microsoft Defender.
$ErrorActionPreference = 'Continue'
$mp = (Get-ChildItem "$env:ProgramData\Microsoft\Windows Defender\Platform\*\MpCmdRun.exe" -ea 0 | Sort-Object FullName | Select-Object -Last 1).FullName
if (-not $mp) { $mp = "$env:ProgramFiles\Windows Defender\MpCmdRun.exe" }
$p = Get-MpPreference
foreach ($x in $p.ExclusionPath) { Remove-MpPreference -ExclusionPath $x -ea 0 }
Set-MpPreference -MAPSReporting Advanced -SubmitSamplesConsent SendSafeSamples -CloudBlockLevel Default -DisableArchiveScanning $false -ea Continue
& $mp -SignatureUpdate | Select-Object -Last 2
& $mp -ValidateMapsConnection | Select-Object -Last 2
Get-MpComputerStatus | Format-List AMServiceEnabled, RealTimeProtectionEnabled, AMEngineVersion, AntivirusSignatureVersion, AntivirusSignatureLastUpdated
function Scan($name, $path) {
  $o = & $mp -Scan -ScanType 3 -File $path -DisableRemediation 2>&1 | Out-String
  $t = ([regex]::Matches($o, 'Threat\s+:\s*(\S+)') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique) -join ', '
  if (-not $t) { $t = if ($o -match 'found no threats') { 'clean' } else { "unclear (exit $LASTEXITCODE) " + $o.Trim() } }
  "RESULT | $name | $t"
}
$w = "$env:RUNNER_TEMP\w"; New-Item -ItemType Directory $w | Out-Null
$base = 'https://github.com/r64dl/orrery/releases/download'
curl.exe -sSL -o "$w\s141.exe" "$base/v1.4.1/Orrery-Setup.exe"
curl.exe -sSL -o "$w\s130.exe" "$base/v1.3.0/Orrery-Setup.exe"
curl.exe -sSL -o "$w\z130.zip" "$base/v1.3.0/Orrery-Windows.zip"
(Get-FileHash "$w\s141.exe").Hash
Scan 'installer 1.4.1' "$w\s141.exe"
Scan 'installer 1.3.0' "$w\s130.exe"
Scan 'plain zip 1.3.0' "$w\z130.zip"
7z x -y "-o$w\in" "$w\s141.exe" | Out-Null
Scan 'unpacked 1.4.1, all' "$w\in"
foreach ($f in 'Orrery.exe', 'Remove Orrery.exe', 'resources\app.asar', '$PLUGINSDIR') { Scan "part: $f" "$w\in\$f" }
# The way a browser download is checked: marked as from the internet, with live protection on.
Set-MpPreference -DisableRealtimeMonitoring $false -DisableIOAVProtection $false -DisableBlockAtFirstSeen $false -ea Continue
Start-Sleep 15
Get-MpComputerStatus | Format-List RealTimeProtectionEnabled, IoavProtectionEnabled
$d = "$env:USERPROFILE\Downloads"; New-Item -ItemType Directory $d -Force | Out-Null
Copy-Item "$w\s141.exe" "$d\Orrery-Setup.exe"
Set-Content "$d\Orrery-Setup.exe" -Stream Zone.Identifier -Value "[ZoneTransfer]`r`nZoneId=3`r`nHostUrl=$base/v1.4.1/Orrery-Setup.exe" -ea Continue
Start-Sleep 60
"RESULT | live check, still there | $(Test-Path "$d\Orrery-Setup.exe")"
Get-MpThreatDetection | Format-List ThreatID, Resources, ProcessName, InitialDetectionTime
Get-MpThreat | Format-List ThreatName, SeverityID, Resources
