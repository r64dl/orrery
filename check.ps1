# Scans the published Orrery installers, and each part of them, with Microsoft Defender.
$ErrorActionPreference = 'Continue'
$mp = (Get-ChildItem "$env:ProgramData\Microsoft\Windows Defender\Platform\*\MpCmdRun.exe" -ea 0 | Sort-Object FullName | Select-Object -Last 1).FullName
if (-not $mp) { $mp = "$env:ProgramFiles\Windows Defender\MpCmdRun.exe" }
$p = Get-MpPreference
foreach ($x in $p.ExclusionPath) { Remove-MpPreference -ExclusionPath $x -ea 0 }
Set-MpPreference -MAPSReporting Advanced -SubmitSamplesConsent SendSafeSamples -CloudBlockLevel Default -DisableArchiveScanning $false -ea Continue
Set-MpPreference -DisableRealtimeMonitoring $false -DisableIOAVProtection $false -DisableBehaviorMonitoring $false -DisableBlockAtFirstSeen $false -DisableScriptScanning $false -ea Continue
Start-Sleep 20
& $mp -SignatureUpdate | Select-Object -Last 1
foreach ($n in 1..4) { $v = & $mp -ValidateMapsConnection | Out-String; if ($v -match 'successfully') { break }; Start-Sleep 15 }
"RESULT | cloud connection | $($v.Trim())"
foreach ($h in 'wdcp.microsoft.com', 'wdcpalt.microsoft.com') { "RESULT | reach $h | $((Test-NetConnection $h -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded)" }
Get-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\*' -ea 0 | Format-List
Get-MpPreference | Format-List MAPSReporting, SubmitSamplesConsent, CloudBlockLevel, DisableBlockAtFirstSeen, DisableRealtimeMonitoring, ExclusionPath
Get-MpComputerStatus | Format-List RealTimeProtectionEnabled, IoavProtectionEnabled, BehaviorMonitorEnabled, AntivirusSignatureVersion
function Scan($name, $path) {
  $o = & $mp -Scan -ScanType 3 -File $path -DisableRemediation 2>&1 | Out-String
  $t = ([regex]::Matches($o, 'Threat\s+:\s*(\S+)') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique) -join ', '
  if (-not $t) { $t = if ($o -match 'found no threats') { 'clean' } else { "unclear (exit $LASTEXITCODE) " + $o.Trim() } }
  "RESULT | $name | $t"
}
$w = "$env:RUNNER_TEMP\w"; New-Item -ItemType Directory $w | Out-Null
# Control: the harmless EICAR test text has to be caught, or a clean result means nothing.
$e = 'X5O!P%@AP[4\PZX54(P^)7CC)7}$' + 'EICAR-STANDARD-ANTIVIRUS' + '-TEST-FILE!$H+H*'
try { [IO.File]::WriteAllText("$w\control.txt", $e) } catch { "$_" }
Start-Sleep 15
"RESULT | control file removed by live protection | $(-not (Test-Path "$w\control.txt"))"
$base = 'https://github.com/r64dl/orrery/releases/download'
$d = "$env:USERPROFILE\Downloads"; New-Item -ItemType Directory $d -Force | Out-Null
foreach ($v in '1.4.1', '1.3.0') {
  $f = "$d\Orrery-Setup-$v.exe"
  curl.exe -sSL -o $f "$base/v$v/Orrery-Setup.exe"
  Set-Content $f -Stream Zone.Identifier -Value "[ZoneTransfer]`r`nZoneId=3`r`nHostUrl=$base/v$v/Orrery-Setup.exe" -ea Continue
  Start-Sleep 30
  "RESULT | live, $v still there after download | $(Test-Path $f)"
  Scan "installer $v" $f
}
Set-MpPreference -CloudBlockLevel High -ea Continue; Start-Sleep 5
Scan 'installer 1.4.1, strict cloud level' "$d\Orrery-Setup-1.4.1.exe"
$i = Start-Process "$d\Orrery-Setup-1.4.1.exe" '/S' -PassThru; if (-not $i.WaitForExit(180000)) { 'installer still running' }
$app = "$env:LOCALAPPDATA\Programs\Orrery\Orrery.exe"
"RESULT | installed | $(Test-Path $app)"
if (Test-Path $app) { $r = Start-Process $app -PassThru; Start-Sleep 60; "RESULT | app still running after a minute | $(-not $r.HasExited)"; "RESULT | app file still there | $(Test-Path $app)" }
'DETECTIONS'
Get-MpThreatDetection | ForEach-Object { "RESULT | found | $($_.ThreatID) | $($_.Resources -join '; ')" }
Get-MpThreat | ForEach-Object { "RESULT | name | $($_.ThreatName)" }
Get-WinEvent -LogName 'Microsoft-Windows-Windows Defender/Operational' -MaxEvents 60 -ea 0 | Where-Object Id -in 1006,1116,1117,2050,2051,5007 | Select-Object -First 12 | ForEach-Object { "EVENT $($_.Id) " + ($_.Message -replace '\s+', ' ').Substring(0, [Math]::Min(300, ($_.Message -replace '\s+', ' ').Length)) }
exit 0
