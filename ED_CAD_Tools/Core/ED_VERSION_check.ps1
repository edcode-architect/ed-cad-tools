#  ED CAD Tools - new version check (2026-12-24)
#  License: ED CAD TOOLS License 1.0 - Copyright (c) 2026 ED CODE
#  Started by Core\ED_VERSION.lsp once a day, only when the user agreed (setup question or command ED_VERSION).
#  Reads only WHERE the official 'latest release' address points to (.../releases/tag/v0.1.9). Nothing is downloaded or installed.
#  Sends no user name, PC name, drawing, CAD or installed ED version. No User-Agent, no cookies.
#  Usage : powershell -NoProfile -ExecutionPolicy Bypass -File ED_VERSION_check.ps1 <result.txt>
#  Result (one line): OK 0.1.9  |  ERR NET <status>  |  ERR FORMAT     (an ERR never replaces an earlier OK)
param([Parameter(Mandatory=$true)][string]$Result,
      [string]$Url = 'https://github.com/edcode-architect/ed-cad-tools/releases/latest')   # Url: tests only
$ErrorActionPreference = 'Stop'
$tagBase = 'https://github.com/edcode-architect/ed-cad-tools/releases/tag/v'
$line = 'ERR NET Unknown'
$resp = $null
try {
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  $q = [Net.HttpWebRequest]::Create($Url)
  $q.Method = 'HEAD'
  $q.AllowAutoRedirect = $false
  $q.Timeout = 8000
  $resp = $q.GetResponse()
  $loc = [string]$resp.Headers['Location']
  $line = 'ERR FORMAT'
  if ($loc.StartsWith($tagBase)) {
    $v = $loc.Substring($tagBase.Length)
    if ($v -match '^[0-9]{1,4}\.[0-9]{1,4}\.[0-9]{1,4}$') { $line = 'OK ' + $v }
  }
} catch {
  $e = $_.Exception
  while ($e -and -not ($e -is [Net.WebException])) { $e = $e.InnerException }
  if ($e) { $line = 'ERR NET ' + $e.Status }
} finally { if ($resp) { $resp.Close() } }
#  write to a side file first, then rename - CAD never sees a half-written result
#  another CAD may be reading the result at that moment: wait 0.2 s and try again (up to 6 s)
$tmp = "$Result.$PID.tmp"
for ($i = 0; $i -lt 30; $i++) {
  try {
    if (-not $line.StartsWith('OK ') -and (Test-Path -LiteralPath $Result)) {
      if ([IO.File]::ReadAllText($Result).StartsWith('OK ')) { exit 0 }
    }
    [IO.File]::WriteAllText($tmp, $line + "`r`n", [Text.Encoding]::ASCII)
    Move-Item -LiteralPath $tmp -Destination $Result -Force
    exit 0
  } catch { Start-Sleep -Milliseconds 200 }
}
Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
exit 1
