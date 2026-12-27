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
curl.exe -sSL -o "$w\s141.bin" "$base/v1.4.1/Orrery-Setup.exe"
curl.exe -sSL -o "$w\s130.bin" "$base/v1.3.0/Orrery-Setup.exe"
curl.exe -sSL -o "$w\z130.zip" "$base/v1.3.0/Orrery-Windows.zip"
New-Item -ItemType Directory "$w\t" | Out-Null
function Try-File($name, $src) { $f = "$w\t\$name"; Copy-Item $src $f -ea 0; Start-Sleep 3; Scan $name $f; Start-Sleep 2 }
# Unpack both versions first, so the parts can be looked at one at a time.
7z x -y "-o$w\a141" "$w\s141.bin" | Out-Null
7z x -y "-o$w\a130" "$w\s130.bin" | Out-Null
foreach ($v in '141', '130') {
  foreach ($f in 'Orrery.exe', 'Remove Orrery.exe', 'resources\app.asar') { Try-File ("$v-" + ($f -replace '.*\\', '')) "$w\a$v\$f" }
  Scan "$v unpacked, everything" "$w\a$v"
}
# The same app in plainer wrappings.
$nsis = "${env:ProgramFiles(x86)}\NSIS\makensis.exe"
if (-not (Test-Path $nsis)) { choco install nsis -y --no-progress | Out-Null }
"RESULT | nsis | $(& $nsis /VERSION)"
function Wrap($name, $dir, $comp) {
  @"
Unicode true
SetCompressor $comp
Name Orrery
OutFile "$w\$name.bin"
RequestExecutionLevel user
InstallDir "`$LOCALAPPDATA\Programs\Orrery"
Page directory
Page instfiles
Section
SetOutPath "`$INSTDIR"
File /r /x `$PLUGINSDIR /x "Remove Orrery.exe" "$dir\*"
SectionEnd
"@ | Set-Content "$w\$name.nsi"
  & $nsis /V1 "$w\$name.nsi"
  Try-File "$name.exe" "$w\$name.bin"
}
Wrap 'plain-141-lzma' "$w\a141" '/SOLID lzma'
Wrap 'plain-141-zlib' "$w\a141" 'zlib'
Wrap 'plain-130-lzma' "$w\a130" '/SOLID lzma'
Copy-Item "$w\a141" "$w\e141" -Recurse; Remove-Item "$w\e141\resources\app.asar"
Wrap 'plain-141-without-our-app' "$w\e141" '/SOLID lzma'
7z a -tzip -mx5 "$w\z141.zip" "$w\a141\*" '-x!$PLUGINSDIR' '-x!Remove Orrery.exe' | Out-Null
Try-File 'plain-141.zip' "$w\z141.zip"
Try-File 'plain-130.zip' "$w\z130.zip"
Try-File 'published-130.exe' "$w\s130.bin"
Try-File 'published-141.exe' "$w\s141.bin"
'DETECTIONS'
Get-MpThreatDetection | ForEach-Object { "RESULT | found | $($_.ThreatID) | $($_.Resources -join '; ')" }
Get-MpThreat | ForEach-Object { "RESULT | name | $($_.ThreatName)" }
exit 0
