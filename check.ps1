# Scans the published Orrery installers, and each part of them, with Microsoft Defender.
param([string]$what)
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
$x = "$w\x.bin"
if ($what -eq 'p142') { gh release download v1.4.2 -R r64dl/orrery -p Orrery-Setup.exe -O $x }
elseif ($what -eq 'p130') { curl.exe -sSL -o $x "$base/v1.3.0/Orrery-Setup.exe" }
else { curl.exe -sSL -o $x "$base/v1.4.1/Orrery-Setup.exe" }
if ($what -eq 'new141') { [IO.File]::AppendAllText($x, "same file, new fingerprint $(Get-Random)") }
if ($what -eq 'plain141') {
  7z x -y "-o$w\a" $x | Out-Null
  @"
Unicode true
SetCompressor /SOLID lzma
Name Orrery
OutFile "$w\y.bin"
RequestExecutionLevel user
InstallDir "`$LOCALAPPDATA\Programs\Orrery"
Page directory
Page instfiles
Section
SetOutPath "`$INSTDIR"
File /r /x `$PLUGINSDIR /x "Remove Orrery.exe" "$w\a\*"
SectionEnd
"@ | Set-Content "$w\y.nsi"
  & "${env:ProgramFiles(x86)}\NSIS\makensis.exe" /V1 "$w\y.nsi"; $x = "$w\y.bin"
}
"RESULT | $what | $((Get-Item $x).Length) | $((Get-FileHash $x).Hash.Substring(0, 12))"
$d = "$env:USERPROFILE\Downloads"; New-Item -ItemType Directory $d -Force | Out-Null
$f = "$d\Orrery-Setup.exe"
Copy-Item $x $f
if ($what -ne 'p141-nomark') { Set-Content $f -Stream Zone.Identifier -Value "[ZoneTransfer]`r`nZoneId=3`r`nHostUrl=$base/Orrery-Setup.exe" }
Start-Sleep 30
foreach ($n in 1, 2) { if (Test-Path $f) { Scan "$what scan $n" $f; Start-Sleep 15 } }
$i = $null; if (Test-Path $f) { try { $i = Start-Process $f '/S' -PassThru; $null = $i.WaitForExit(150000) } catch { "RESULT | blocked on opening | $($_.Exception.Message)" } }
Start-Sleep 20
"RESULT | installed | $(Test-Path "$env:LOCALAPPDATA\Programs\Orrery\Orrery.exe") | file still there | $(Test-Path $f)"
Get-MpThreatDetection | ForEach-Object { "RESULT | found | $($_.ThreatID) | $($_.Resources -join '; ')" }
Get-MpThreat | ForEach-Object { "RESULT | name | $($_.ThreatName)" }
exit 0
