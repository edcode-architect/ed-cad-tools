# ==========================================================================
# ED CAD Tools 0.1.10 - 설치·제거 (Windows, AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD 공용) (UTF-8 BOM, ED CAD TOOLS License 1.0)
#  설치.bat / 제거.bat 이 부른다. 직접 실행하지 않아도 된다.
#
#  설치가 하는 일
#   0) 사용 조건 확인 — 라이선스(LICENSE.txt, 메모장으로 열기 물음)·도면 사본으로 시험·책임 제한 세 가지에
#      모두 Y 를 직접 입력해야 진행 (Enter = 아니오, 아니오면 아무것도 바꾸지 않음). 확인 기록은 install_record.json 의 consent
#   1) 파일을 C:\ED_CAD_Tools 에 복사 (이전 판이 있으면 C:\ED_CAD_Tools_이전판_<날짜> 로 옮겨 두고,
#      이전 판의 사용자 기능 Modules\Community 는 새 폴더로 복사)
#   2) (물어본 뒤) AutoCAD LT·AutoCAD 사용자 설정(HKCU)에 자동 등록 — 찾은 모든 판·모든 프로파일 (12-04 공용)
#      - 신뢰할 수 있는 위치에 C:\ED_CAD_Tools\... 추가
#      - 시작하기 세트에 ED_BOOTSTRAP.lsp 추가 (이전 ED_BOOTSTRAP 항목은 바꿈)
#      - ED_TOOLS_HOME(설치 경로)·ED_AUTOSTART_PENDING(첫 시작 확인)
#   3) (물어본 뒤) ED_MENU_PENDING — CAD 를 처음 켤 때 ED_BOOTSTRAP 이 ED 메뉴를 한 번 넣음
#   4) (물어본 뒤) 단축키 — %APPDATA%\Autodesk\AutoCAD LT *\R*\<언어>\Support\acadlt.pgp,
#      %APPDATA%\Autodesk\AutoCAD *\R*\<언어>\Support\acad.pgp 끝에
#      'ED Commands … End of ED' 구간(PGP\ED_단축키.pgp)을 넣음. 이미 있던 ED 구간은 바꾸고,
#      사용자가 이미 쓰는 단축키는 넣지 않고 알림. 파일 인코딩은 그대로. 바꾸기 전 파일은 setup 폴더에 복사
#   바꾸기 전 값은 %APPDATA%\ED_CAD_Tools\setup\reg_backup_<날짜>.json 에 남긴다.
#  BricsCAD·ZWCAD·GstarCAD (0.1.6, 12-09·10 공용 결정) — 레지스트리는 쓰지 않고 사용자 Support 폴더의 파일만 바꿈
#   %APPDATA%\Bricsys\BricsCAD\V*\<언어>\Support    : on_doc_load.lsp · default.pgp
#   %APPDATA%\ZWSOFT\ZWCAD\<판>\<언어>\Support      : zwcaddoc.lsp · ZWCAD.pgp
#   %APPDATA%\Gstarsoft\GstarCAD\R*\<언어>\Support  : gcaddoc.lsp · gcad.pgp (ASCII 파일이면 한글 주석을 시스템 기본(CP949)으로)
#   ②: 자동 시작 파일 끝에 'ED CAD Tools 자동 시작 … End of ED CAD Tools' 구간(ED_BOOTSTRAP.lsp 불러오기)을 넣음.
#      파일이 없으면 만들고, 사용자가 쓰던 내용은 그대로 둠. 예전에 손으로 넣은 ED 파일(구간 표시 없음)은 바꿈
#   ③: 메뉴는 자동 시작 구간이 설치 뒤 처음 한 번 ED_MENU_PENDING 을 적어 ED_BOOTSTRAP 이 넣음 (설치마다 표시값이 달라 다시 설치하면 다시 한 번)
#   ④: 단축키 규칙은 AutoCAD 와 같음. 다만 HK(한글 명령 해석)는 넣지 않음 — 대안 CAD 에서는 ED 가 HK 를 등록하지 않음 (Core 0.1.6)
#   5) 새 판 알림: 물어본 뒤 %APPDATA%\ED_CAD_Tools\update\notify.txt 에 1(켜짐)·0(꺼짐). 확인은 CAD 쪽 Core\ED_VERSION.lsp 가 함
#  제거가 하는 일: 위 등록과 새 판 알림 기록을 빼고, 사용자 기능은 문서 폴더에 옮겨 둔 뒤 설치 폴더를 지운다.
#  하지 않는 일: 관리자 권한, HKLM·주 메뉴 파일 수정, 단축키 파일의 ED 구간 밖 수정, 자동 시작 파일의 ED 구간 밖 수정,
#               CAD 가 켜져 있을 때 설정 바꾸기, 대안 CAD 가 기억한 ED 설정(getenv) 지우기
#  결정: Docs/DECISIONS.md [11-09] 설치 파일, [12-04] AutoCAD·AutoCAD LT 공용, [12-09] BricsCAD·[12-10] ZWCAD·GstarCAD 공용
# ==========================================================================
param(
  [ValidateSet('Install', 'Uninstall')] [string]$Mode = 'Install',
  [string]$Payload = '',                                   # 설치할 ED_CAD_Tools 폴더 (기본: 이 파일의 위 폴더)
  [string]$Target = 'C:\ED_CAD_Tools',
  [string]$RegRoot = 'HKCU:\Software\Autodesk\AutoCAD LT', # 시험 때만 바꿈
  [string]$RegRootAcad = 'HKCU:\Software\Autodesk\AutoCAD',  # AutoCAD (LT 아닌 것) — 시험 때만 바꿈
  [string]$DataDir = (Join-Path $env:APPDATA 'ED_CAD_Tools'),
  [string]$DocsDir = [Environment]::GetFolderPath('MyDocuments'),
  [string]$PgpRoot = (Join-Path $env:APPDATA 'Autodesk'),         # acadlt.pgp·acad.pgp 찾는 곳 (시험 때만 바꿈)
  [string]$AltRoot = $env:APPDATA,                         # BricsCAD·ZWCAD·GstarCAD 사용자 설정 폴더 위 (시험 때만 바꿈)
  [string]$Answers = '',                                   # 시험용: 'Y,Y,N' 처럼 물음 답을 차례로
  [switch]$SkipCadCheck,                                   # 시험용
  [switch]$NoPause
)

$ErrorActionPreference = 'Stop'
$ED_VERSION = '0.1.10'
# 시험이 -RegRoot(LT 가짜 설정)만 넘기면 실제 AutoCAD·대안 CAD 설정은 건드리지 않음
if ($PSBoundParameters.ContainsKey('RegRoot') -and -not $PSBoundParameters.ContainsKey('RegRootAcad')) { $RegRootAcad = '' }
if ($PSBoundParameters.ContainsKey('RegRoot') -and -not $PSBoundParameters.ContainsKey('AltRoot')) { $AltRoot = '' }
# 대안 CAD (0.1.6): 설정 폴더(AltRoot 아래)·프로그램 이름·단축키 파일·자동 시작 파일·메뉴 한 번 표시
#  Pgp/Boot 는 <판>\<언어>\Support 안의 파일 이름. AnsiIfAscii: 단축키 파일이 ASCII 뿐이면 시스템 기본 인코딩(CP949)으로 씀 (GstarCAD)
$AltKinds = @(
  @{ Name = 'BricsCAD'; Dir = 'Bricsys\BricsCAD'; Exe = 'bricscad'; Pgp = 'default.pgp'; Boot = 'on_doc_load.lsp'; Flag = 'ED_BCAD_MENU_DONE'; AnsiIfAscii = $false },
  @{ Name = 'ZWCAD'; Dir = 'ZWSOFT\ZWCAD'; Exe = 'ZWCAD'; Pgp = 'ZWCAD.pgp'; Boot = 'zwcaddoc.lsp'; Flag = 'ED_ZW_MENU_DONE'; AnsiIfAscii = $false },
  @{ Name = 'GstarCAD'; Dir = 'Gstarsoft\GstarCAD'; Exe = 'gcad'; Pgp = 'gcad.pgp'; Boot = 'gcaddoc.lsp'; Flag = 'ED_GC_MENU_DONE'; AnsiIfAscii = $true }
)
$AltSkipShortcuts = @('HK')   # 대안 CAD 단축키 파일에 넣지 않는 단축키 (HK — 12-09·10 관리자: 대안 CAD 에서 뺌)
# 대상 CAD (12-04 AutoCAD·AutoCAD LT 공용): 설정 위치·프로그램 이름·단축키 파일·설정 폴더 이름
$CadKinds = @(
  @{ Name = 'AutoCAD LT'; Reg = $RegRoot; Exe = 'acadlt'; Pgp = 'acadlt.pgp'; IsDir = { param($n) $n -like 'AutoCAD LT*' } },
  @{ Name = 'AutoCAD'; Reg = $RegRootAcad; Exe = 'acad'; Pgp = 'acad.pgp'; IsDir = { param($n) ($n -like 'AutoCAD *') -and ($n -notlike 'AutoCAD LT*') } }
)
$script:answerQueue = @()
if ($Answers -ne '') { $script:answerQueue = @($Answers -split ',') }
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'

function Say([string]$s = '') { Write-Host $s }
function Warn([string]$s) { Write-Host $s -ForegroundColor Yellow }
function Good([string]$s) { Write-Host $s -ForegroundColor Green }

# 예/아니오 묻기. Enter = 기본값
function Ask-YN([string]$q, [string]$def = 'Y') {
  $hint = if ($def -eq 'Y') { '[예(Y)/아니오(N)] <예>' } else { '[예(Y)/아니오(N)] <아니오>' }
  while ($true) {
    if ($script:answerQueue.Count -gt 0) {
      $a = $script:answerQueue[0]; $script:answerQueue = @($script:answerQueue | Select-Object -Skip 1)
      Say "$q $hint : $a"
    } elseif ($Answers -ne '') {
      $a = $def; Say "$q $hint : (기본값 $def)"
    } else {
      $a = Read-Host "$q $hint"
    }
    if ($null -eq $a -or $a.Trim() -eq '') { $a = $def }
    switch ($a.Trim().ToUpper()) { 'Y' { return $true } '예' { return $true } 'N' { return $false } '아니오' { return $false } }
    Warn '  Y 또는 N 을 입력하세요.'
  }
}

function Finish([int]$code) {
  if (-not $NoPause) { Say ''; [void](Read-Host '끝내려면 Enter 를 누르세요') }
  exit $code
}

function Win([string]$p) { return ($p -replace '/', '\').TrimEnd('\') }
function Fwd([string]$p) { return (Win $p) -replace '\\', '/' }

# Core\ED_CORE.lsp 의 (setq ed:*version* "...") 값
function Get-GaVersion([string]$root) {
  $f = Join-Path $root 'Core\ED_CORE.lsp'
  if (-not (Test-Path -LiteralPath $f)) { return '?' }
  $m = Select-String -LiteralPath $f -Pattern '\(setq ed:\*version\* "([^"]+)"' -Encoding UTF8 | Select-Object -First 1
  if ($m) { return $m.Matches[0].Groups[1].Value } else { return '?' }
}
function Test-GaRoot([string]$root) {
  return ((Test-Path -LiteralPath (Join-Path $root 'ED_BOOTSTRAP.lsp')) -and
          (Test-Path -LiteralPath (Join-Path $root 'Core\ED_CORE.lsp')))
}

function Wait-CadClosed {
  if ($SkipCadCheck) { return $true }
  while (Get-Process -Name (@($CadKinds | ForEach-Object { $_.Exe }) + @($AltKinds | ForEach-Object { $_.Exe })) -ErrorAction SilentlyContinue) {
    Warn '[ED 설치] CAD(AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD)가 켜져 있습니다. CAD 를 모두 닫아 주세요.'
    Warn '          (켜져 있으면 CAD 가 끌 때 설정을 덮어써서 등록이 사라집니다)'
    $a = Read-Host '          닫은 뒤 Enter, 그만두려면 X'
    if ($a -and $a.Trim().ToUpper() -eq 'X') { return $false }
  }
  return $true
}

# ---------- AutoCAD LT·AutoCAD 사용자 설정 (HKCU) ----------
# 판마다: @{ Key; Name; Title; Cad; Profiles = @(@{ Name; Key }) }
function Get-CadReleases {
  $out = @()
  foreach ($k in $CadKinds) {
    $root = $k.Reg
    if ($root -eq '' -or -not (Test-Path -LiteralPath $root)) { continue }
    foreach ($r in Get-ChildItem -LiteralPath $root -ErrorAction SilentlyContinue) {
      foreach ($p in Get-ChildItem -LiteralPath $r.PSPath -ErrorAction SilentlyContinue) {
        $pk = Join-Path $p.PSPath 'Profiles'
        if (-not (Test-Path -LiteralPath $pk)) { continue }
        $profiles = @(Get-ChildItem -LiteralPath $pk -ErrorAction SilentlyContinue |
                      ForEach-Object { @{ Name = $_.PSChildName; Key = $_.PSPath } })
        $name = "$($r.PSChildName)\$($p.PSChildName)"
        $title = $null
        if ($root -like 'HKCU:\Software\Autodesk\*') {
          $lm = 'HKLM:\SOFTWARE\Autodesk\' + $k.Name + '\' + $name
          try { $title = (Get-ItemProperty -LiteralPath $lm -Name ProductName -ErrorAction Stop).ProductName } catch { }
        }
        if (-not $title) { $title = "$($k.Name) ($name)" }
        $out += @{ Key = $p.PSPath; Name = $name; Title = $title; Cad = $k.Name; Profiles = $profiles }
      }
    }
  }
  return $out
}

function Ensure-Key([string]$k) {
  if (-not (Test-Path -LiteralPath $k)) { [void](New-Item -Path $k -Force) }
}
function Get-Val([string]$k, [string]$n) {
  if (-not (Test-Path -LiteralPath $k)) { return $null }
  $it = Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue
  if ($it -and ($it.PSObject.Properties.Name -contains $n)) { return [string]$it.$n }
  return $null
}
function Set-Val([string]$k, [string]$n, [string]$v) {
  Ensure-Key $k
  [void](New-ItemProperty -LiteralPath $k -Name $n -Value $v -PropertyType String -Force)
}
function Remove-Val([string]$k, [string]$n) {
  if ((Get-Val $k $n) -ne $null) { Remove-ItemProperty -LiteralPath $k -Name $n -ErrorAction SilentlyContinue }
}

# 시작하기 세트: Dialogs\Appload\Startup 의 NumStartup + 1Startup, 2Startup ...
function Get-Startup([string]$profileKey) {
  $k = Join-Path $profileKey 'Dialogs\Appload\Startup'
  $list = @()
  $n = 0
  [void][int]::TryParse((Get-Val $k 'NumStartup'), [ref]$n)
  for ($i = 1; $i -le $n; $i++) { $v = Get-Val $k "${i}Startup"; if ($v) { $list += $v } }
  return $list
}
function Set-Startup([string]$profileKey, [string[]]$list) {
  $k = Join-Path $profileKey 'Dialogs\Appload\Startup'
  Ensure-Key $k
  $it = Get-ItemProperty -LiteralPath $k
  foreach ($pn in @($it.PSObject.Properties.Name | Where-Object { $_ -match '^\d+Startup$' })) {
    Remove-ItemProperty -LiteralPath $k -Name $pn
  }
  $i = 0
  foreach ($v in $list) { $i++; Set-Val $k "${i}Startup" $v }
  Set-Val $k 'NumStartup' ([string]$i)
}
function Test-GaBoot([string]$entry) { return ((Split-Path -Leaf $entry) -ieq 'ED_BOOTSTRAP.lsp') }

# 신뢰할 수 있는 위치: Variables\TRUSTEDPATHS (; 로 구분)
function Get-Trusted([string]$profileKey) {
  $v = Get-Val (Join-Path $profileKey 'Variables') 'TRUSTEDPATHS'
  if ($null -eq $v) { return @() }
  return @($v -split ';' | Where-Object { $_.Trim() -ne '' })
}
function Test-TrustedCovers([string[]]$items, [string]$root) {
  $r = (Win $root).ToUpper()
  foreach ($it in $items) {
    $x = (Win $it).ToUpper()
    if ($x.EndsWith('\...')) {
      $base = $x.Substring(0, $x.Length - 4)
      if ($r -eq $base -or $r.StartsWith($base + '\')) { return $true }
    }
  }
  return $false
}

# ---------- 단축키 (acadlt.pgp·acad.pgp) ----------
$PGP_BEGIN = 'ED Commands : 이 주석은 삭제하지 마십시오'
$PGP_END = 'End of ED : 이 주석은 삭제하지 마십시오'

# %APPDATA%\Autodesk\AutoCAD LT <판>\R<nn>\<언어>\Support\acadlt.pgp
# %APPDATA%\Autodesk\AutoCAD <판>\R<nn>\<언어>\Support\acad.pgp  (CAD 를 한 번 켜야 생김)
function Get-PgpFiles {
  $out = @()
  if (-not (Test-Path -LiteralPath $PgpRoot)) { return $out }
  foreach ($a in Get-ChildItem -LiteralPath $PgpRoot -Directory -Filter 'AutoCAD*' -ErrorAction SilentlyContinue) {
    foreach ($k in $CadKinds) {
      if (-not (& $k.IsDir $a.Name)) { continue }
      foreach ($r in Get-ChildItem -LiteralPath $a.FullName -Directory -Filter 'R*' -ErrorAction SilentlyContinue) {
        foreach ($l in Get-ChildItem -LiteralPath $r.FullName -Directory -ErrorAction SilentlyContinue) {
          $f = Join-Path $l.FullName ('Support\' + $k.Pgp)
          if (Test-Path -LiteralPath $f) { $out += $f }
        }
      }
    }
  }
  return $out
}
# 바꾸기 전 사본 이름 앞부분: acadlt.pgp → acadlt_pgp, acad.pgp → acad_pgp
function Get-PgpTag([string]$f) {
  return ([IO.Path]::GetFileNameWithoutExtension($f) + '_pgp_' + ($f.Substring($PgpRoot.Length).Trim('\') -replace '[\\: ]', '_'))
}
# 인코딩을 알아내 읽음: UTF-8(BOM 있음/없음)·UTF-16, 아니면 시스템 기본(한글 윈도우 = CP949)
function Read-Pgp([string]$path) {
  $b = [IO.File]::ReadAllBytes($path)
  if ($b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF) {
    $enc = New-Object Text.UTF8Encoding $true; $text = $enc.GetString($b, 3, $b.Length - 3)
  } elseif ($b.Length -ge 2 -and $b[0] -eq 0xFF -and $b[1] -eq 0xFE) {
    $enc = [Text.Encoding]::Unicode; $text = $enc.GetString($b, 2, $b.Length - 2)
  } else {
    try { $text = (New-Object Text.UTF8Encoding $false, $true).GetString($b); $enc = New-Object Text.UTF8Encoding $false }
    catch { $enc = [Text.Encoding]::Default; $text = $enc.GetString($b) }
  }
  return @{ Lines = @($text -split "`r?`n"); Enc = $enc }
}
function Write-Pgp([string]$path, [string[]]$lines, $enc) {
  $l = @($lines)
  while ($l.Count -gt 0 -and $l[-1].Trim() -eq '') { $l = @($l | Select-Object -First ($l.Count - 1)) }
  [IO.File]::WriteAllText($path, (($l -join "`r`n") + "`r`n"), $enc)
}
# ED 구간(시작·끝 주석 줄 포함)을 뺀 줄들
function Remove-GaBlock([string[]]$lines) {
  $out = @(); $in = $false
  foreach ($x in $lines) {
    if (-not $in -and $x.Contains($PGP_BEGIN)) { $in = $true; continue }
    if ($in) { if ($x.Contains($PGP_END)) { $in = $false }; continue }
    $out += $x
  }
  return $out
}
function Test-HasGaBlock([string[]]$lines) { return [bool]($lines | Where-Object { $_.Contains($PGP_BEGIN) }) }
# 'ABC, *CMD' 또는 외부 명령 줄의 맨 앞 이름 → @{ 이름 = 나머지 }
function Get-PgpNames([string[]]$lines) {
  $h = @{}
  foreach ($x in $lines) {
    if ($x -match '^\s*([^;,\s]+)\s*,\s*(.*)$') { $h[$Matches[1].ToUpper()] = $Matches[2].Trim() }
  }
  return $h
}
# 단축키 파일 하나에 ED 구간 넣기 → @{ added; skipped = @('CUL(→ *MYCUL)') }
#  $backup: 바꾸기 전 사본 경로 · $skipNames: 넣지 않을 단축키 (대안 CAD 의 HK) · $ansiIfAscii: ASCII 뿐인 파일은 시스템 기본 인코딩(CP949)으로 씀
function Install-PgpFile([string]$f, [string[]]$block, [string]$backup, [string[]]$skipNames, [bool]$ansiIfAscii) {
  $p = Read-Pgp $f
  $enc = $p.Enc
  if ($ansiIfAscii) {
    $bytes = [IO.File]::ReadAllBytes($f)
    if (-not ($bytes | Where-Object { $_ -ge 0x80 } | Select-Object -First 1)) { $enc = [Text.Encoding]::Default }
  }
  $rest = @(Remove-GaBlock $p.Lines)
  $taken = Get-PgpNames $rest
  $out = @(); $pendingComment = $null; $added = 0; $skip = @()
  foreach ($x in $block) {
    if ($x -match '^\s*([^;,\s]+)\s*,\s*(\*\S+)') {
      $k = $Matches[1].ToUpper(); $c = $Matches[2]
      if ($skipNames -contains $k) { $pendingComment = $null; continue }
      if ($taken.ContainsKey($k)) {
        if ($taken[$k].ToUpper() -ne $c.ToUpper()) { $skip += "$k(→ $($taken[$k]))" }
        $pendingComment = $null; continue
      }
      if ($pendingComment) { $out += $pendingComment; $pendingComment = $null }
      $out += $x; $added++
    } elseif ($x -match '^\s*;' -and -not $x.Contains($PGP_BEGIN) -and -not $x.Contains($PGP_END) -and $x -notmatch '^\s*;\s+(설치\.bat|나만의)') {
      if ($pendingComment) { $out += $pendingComment }
      $pendingComment = $x
    } else {
      if ($pendingComment) { $out += $pendingComment; $pendingComment = $null }
      $out += $x
    }
  }
  Copy-Item -LiteralPath $f -Destination $backup
  Write-Pgp $f (@($rest | ForEach-Object { $_ }) + '' + $out) $enc
  return @{ added = $added; skipped = $skip }
}
function Read-ShortcutBlock([string]$root) {
  return @((Get-Content -LiteralPath (Join-Path $root 'PGP\ED_단축키.pgp') -Encoding UTF8) | ForEach-Object { $_.TrimStart([char]0xFEFF) })
}
# 단축키 넣기 (AutoCAD LT·AutoCAD) → @{ files = @(...); added; skipped = @('CUL(→ *MYCUL)'); detail = @('파일 (N개)') }
function Install-Pgp([string]$root, [string]$setupDir) {
  $block = Read-ShortcutBlock $root
  $res = @{ files = @(); added = 0; skipped = @(); detail = @() }
  foreach ($f in @(Get-PgpFiles)) {
    $r = Install-PgpFile $f $block (Join-Path $setupDir "$(Get-PgpTag $f)_$stamp.pgp") @() $false
    $res.files += $f; $res.added = $r.added; $res.detail += "$f ($($r.added)개)"
    foreach ($s in $r.skipped) { if ($res.skipped -notcontains $s) { $res.skipped += $s } }
  }
  return $res
}
function Uninstall-Pgp([string]$setupDir) {
  $n = 0
  $list = @(Get-PgpFiles | ForEach-Object { @{ File = $_; Tag = (Get-PgpTag $_) } }) +
          @(Get-AltSupports | Where-Object { Test-Path -LiteralPath (Join-Path $_.Support $_.Kind.Pgp) } |
            ForEach-Object { @{ File = (Join-Path $_.Support $_.Kind.Pgp); Tag = (Get-AltPgpTag $_) } })
  foreach ($it in $list) {
    $f = $it.File
    $p = Read-Pgp $f
    if (-not (Test-HasGaBlock $p.Lines)) { continue }
    Ensure-Dir $setupDir
    Copy-Item -LiteralPath $f -Destination (Join-Path $setupDir "$($it.Tag)_${stamp}_제거전.pgp")
    Write-Pgp $f (Remove-GaBlock $p.Lines) $p.Enc
    $n++
  }
  return $n
}

# ---------- 대안 CAD (BricsCAD·ZWCAD·GstarCAD, 0.1.6) ----------
# 사용자 Support 폴더 (CAD 를 한 번 켜야 생김) → @(@{ Kind; Support; Title; Tag })
function Get-AltSupports {
  $out = @()
  if ($AltRoot -eq '' -or -not (Test-Path -LiteralPath $AltRoot)) { return $out }
  foreach ($k in $AltKinds) {
    $base = Join-Path $AltRoot $k.Dir
    if (-not (Test-Path -LiteralPath $base)) { continue }
    foreach ($v in Get-ChildItem -LiteralPath $base -Directory -ErrorAction SilentlyContinue) {
      foreach ($l in Get-ChildItem -LiteralPath $v.FullName -Directory -ErrorAction SilentlyContinue) {
        $s = Join-Path $l.FullName 'Support'
        if (Test-Path -LiteralPath $s -PathType Container) {
          $out += @{ Kind = $k; Support = $s; Title = "$($k.Name) ($($v.Name)\$($l.Name))"; Tag = ("$($k.Name)_$($v.Name)_$($l.Name)" -replace '[\\: ]', '_') }
        }
      }
    }
  }
  return $out
}
# 바꾸기 전 사본 이름 앞부분: gcad.pgp → gcad_pgp_GstarCAD_R27_ko-KR
function Get-AltPgpTag($s) { return ([IO.Path]::GetFileNameWithoutExtension($s.Kind.Pgp) + '_pgp_' + $s.Tag) }
# 단축키 넣기 (대안 CAD) → Install-Pgp 와 같은 꼴
function Install-AltPgp([string]$root, [string]$setupDir, $alts) {
  $block = Read-ShortcutBlock $root
  $res = @{ files = @(); skipped = @(); detail = @() }
  foreach ($s in @($alts)) {
    $f = Join-Path $s.Support $s.Kind.Pgp
    if (-not (Test-Path -LiteralPath $f)) { continue }
    $r = Install-PgpFile $f $block (Join-Path $setupDir "$(Get-AltPgpTag $s)_$stamp.pgp") $AltSkipShortcuts ([bool]$s.Kind.AnsiIfAscii)
    $res.files += $f; $res.detail += "$f ($($r.added)개)"
    foreach ($x in $r.skipped) { $x = $x -replace '\)$', ", $($s.Kind.Name))"; if ($res.skipped -notcontains $x) { $res.skipped += $x } }
  }
  return $res
}

# 자동 시작 파일(on_doc_load.lsp·zwcaddoc.lsp·gcaddoc.lsp)의 ED 구간
$BOOT_BEGIN = ';;; ED CAD Tools 자동 시작 : 이 주석은 삭제하지 마십시오'
$BOOT_END = ';;; End of ED CAD Tools : 이 주석은 삭제하지 마십시오'
function Test-HasBootBlock([string[]]$lines) { return [bool]($lines | Where-Object { $_.Contains($BOOT_BEGIN) }) }
function Remove-BootBlock([string[]]$lines) {
  $out = @(); $in = $false
  foreach ($x in $lines) {
    if (-not $in -and $x.Contains($BOOT_BEGIN)) { $in = $true; continue }
    if ($in) { if ($x.Contains($BOOT_END)) { $in = $false }; continue }
    $out += $x
  }
  return $out
}
# 12-09·10 에 손으로 넣은 ED 자동 시작 파일 (구간 표시 없이 파일 전체가 ED 것)
function Test-LegacyEdBoot([string[]]$lines) {
  $first = @($lines | Where-Object { $_.Trim() -ne '' } | Select-Object -First 1)
  return ($first.Count -gt 0 -and $first[0] -like ';;; ED CAD Tools - *' -and (($lines -join "`n") -match 'ED_BOOTSTRAP\.lsp'))
}
# ED 구간 줄들. $menu 면 설치 뒤 처음 한 번 ED_MENU_PENDING (표시값이 설치마다 달라 다시 설치하면 다시 한 번)
function New-AltBootBlock($k, [string]$dst, [bool]$menu) {
  $d = Fwd $dst
  $l = @($BOOT_BEGIN,
    ";;; ED CAD Tools $ED_VERSION - $($k.Name) 자동 시작. 설치.bat 이 넣고 제거.bat 이 뺍니다 ($(Get-Date -Format 'yyyy-MM-dd')).",
    ";;;  $($k.Name) 가 도면을 열 때 읽음 → $d/ED_BOOTSTRAP.lsp 를 불러 ED 명령을 등록. 이 구간은 직접 고치지 마세요.",
    ';;;  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)',
    "(if (findfile `"$d/ED_BOOTSTRAP.lsp`")",
    '  (progn',
    "    (setenv `"ED_TOOLS_HOME`" `"$d`")")
  if ($menu) {
    $tag = "${ED_VERSION}_$stamp"
    $l += @("    ;; 메뉴(리본 'ED Tools 01·02', 풀다운 'ED_Tools')는 이 설치 뒤 처음 한 번만 넣음",
      "    (if (/= (getenv `"$($k.Flag)`") `"$tag`")",
      '      (progn',
      "        (setenv `"ED_MENU_PENDING`" `"$d`")",
      "        (setenv `"$($k.Flag)`" `"$tag`")))")
  }
  $l += @("    (load `"$d/ED_BOOTSTRAP.lsp`"))",
    "  (prompt `"\n[ED Tools] $d/ED_BOOTSTRAP.lsp 가 없어 ED 를 불러오지 않았습니다.`"))",
    '(princ)',
    $BOOT_END)
  return $l
}
function Get-AltBootBackup($s, [string]$setupDir, [string]$suffix) {
  return (Join-Path $setupDir ("{0}_{1}_{2}{3}.lsp" -f [IO.Path]::GetFileNameWithoutExtension($s.Kind.Boot), $s.Tag, $stamp, $suffix))
}
# 자동 시작 파일에 ED 구간 넣기 (사용자 내용은 그대로, 없으면 새로 만듦) → 파일 경로
function Install-AltBoot($s, [string]$dst, [bool]$menu, [string]$setupDir) {
  $f = Join-Path $s.Support $s.Kind.Boot
  $enc = New-Object Text.UTF8Encoding $false
  $rest = @()
  if (Test-Path -LiteralPath $f) {
    $p = Read-Pgp $f
    $enc = $p.Enc
    Copy-Item -LiteralPath $f -Destination (Get-AltBootBackup $s $setupDir '')
    if (Test-HasBootBlock $p.Lines) { $rest = @(Remove-BootBlock $p.Lines) }
    elseif (-not (Test-LegacyEdBoot $p.Lines)) { $rest = @($p.Lines) }
  }
  while ($rest.Count -gt 0 -and $rest[-1].Trim() -eq '') { $rest = @($rest | Select-Object -First ($rest.Count - 1)) }
  $block = New-AltBootBlock $s.Kind $dst $menu
  if ($rest.Count -gt 0) { Write-Pgp $f (@($rest) + '' + $block) $enc } else { Write-Pgp $f $block $enc }
  return $f
}
# 제거: 이 설치 폴더를 부르는 ED 구간만 뺌. 남는 내용이 없으면 파일을 지움 → 바꾼 파일 수
function Uninstall-AltBoot([string]$dst, [string]$setupDir) {
  $n = 0
  $want = ((Fwd $dst) + '/ED_BOOTSTRAP.lsp').ToUpper()
  foreach ($s in @(Get-AltSupports)) {
    $f = Join-Path $s.Support $s.Kind.Boot
    if (-not (Test-Path -LiteralPath $f)) { continue }
    $p = Read-Pgp $f
    if (Test-HasBootBlock $p.Lines) {
      if (-not (($p.Lines -join "`n").ToUpper().Contains($want))) { continue }   # 다른 폴더를 부르는 구간이면 그대로
      $rest = @(Remove-BootBlock $p.Lines)
    } elseif (Test-LegacyEdBoot $p.Lines) {
      if (-not (($p.Lines -join "`n").ToUpper().Contains($want))) { continue }
      $rest = @()
    } else { continue }
    Ensure-Dir $setupDir
    Copy-Item -LiteralPath $f -Destination (Get-AltBootBackup $s $setupDir '_제거전')
    if (@($rest | Where-Object { $_.Trim() -ne '' }).Count -eq 0) { Remove-Item -LiteralPath $f -Force }
    else { Write-Pgp $f $rest $p.Enc }
    $n++
  }
  return $n
}

# ==========================================================================
function Do-Install {
  if ($Payload -eq '') { $script:Payload = Split-Path -Parent $PSScriptRoot }
  $src = Win (Resolve-Path -LiteralPath $Payload).Path
  $dst = Win $Target

  Say '=================================================='
  Say " ED CAD Tools $ED_VERSION 설치 (AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD)"
  Say '=================================================='
  if (-not (Test-GaRoot $src)) {
    Warn "[ED 설치] 설치할 파일을 찾지 못했습니다: $src"
    Warn '          압축 파일을 먼저 모두 푼 뒤, 푼 폴더의 설치.bat 을 실행하세요.'
    Finish 1
  }
  if ($src -ieq $dst) {
    Warn "[ED 설치] 설치 폴더($dst) 안에서는 설치할 수 없습니다. 압축을 다른 곳(예: 다운로드)에 풀어 주세요."
    Finish 1
  }
  # ---------- 0) 사용 조건 확인 (12-04 관리자: 라이선스 확인·사본으로 시험·책임 제한) ----------
  #  세 가지 모두 Y 를 직접 입력해야 진행 (Enter = 아니오). 하나라도 아니오면 아무것도 바꾸지 않고 끝냄
  $lic = Join-Path $src 'LICENSE.txt'
  if (-not (Test-Path -LiteralPath $lic)) {
    Warn "[ED 설치] 라이선스 파일(LICENSE.txt)이 없습니다: $lic"
    Warn '          받은 설치 묶음이 온전하지 않습니다. 공식 배포판을 다시 받아 주세요. 아무것도 바꾸지 않았습니다.'
    Finish 1
  }
  Say ''
  Say '[ED 설치] 설치하기 전에 아래 세 가지를 확인해 주세요.'
  Say '  ① 라이선스: ED CAD TOOLS License 1.0 (Free to Use · Source Available)'
  Say '     - 개인·교육·사무소 업무(상업적 업무 포함)에 무료로 쓸 수 있고, LISP 소스를 보고 고칠 수 있습니다.'
  Say '     - 무료로 다시 나눌 때는 저작권 표시와 라이선스를 그대로 두고, 고친 판은 고쳤다고 밝힙니다.'
  Say '     - 프로그램이나 고친 판을 허락 없이 돈을 받고 팔 수 없습니다.'
  Say "     - 전문: $lic"
  Say '  ② 사본으로 시험: 처음 쓰는 기능은 원본 도면이 아니라 도면 사본으로 먼저 시험하세요.'
  Say '  ③ 책임 제한: 이 프로그램을 쓰다가 도면·파일이 손상되거나 내용이 잘못되거나 사라져도'
  Say '     권리자와 배포자는 책임지지 않습니다 (라이선스 제8조·제9조). 결과는 사용자가 직접 확인합니다.'
  Say ''
  if (Ask-YN '[ED 설치] 라이선스 전문(LICENSE.txt)을 메모장으로 열어 볼까요?') {
    if ($Answers -ne '') { Say '           (시험 실행이라 열지 않음)' }
    else {
      try { Start-Process -FilePath 'notepad.exe' -ArgumentList "`"$lic`"" } catch { Warn "           열지 못했습니다: $($_.Exception.Message)" }
      Say '           메모장에서 읽은 뒤 이 창으로 돌아와 답해 주세요.'
    }
  }
  $consent = @(
    @{ key = 'license'; q = '[ED 설치] ① 라이선스(LICENSE.txt) 내용을 확인했고, 그 조건에 동의합니까?' },
    @{ key = 'copyTest'; q = '[ED 설치] ② 처음 쓰는 기능은 원본이 아닌 도면 사본으로 먼저 시험하겠습니까?' },
    @{ key = 'noLiability'; q = '[ED 설치] ③ 파일에 문제가 생겨도 권리자·배포자가 책임지지 않는다는 것을 확인했습니까?' }
  )
  foreach ($c in $consent) {
    if (-not (Ask-YN $c.q 'N')) {
      Warn '[ED 설치] 확인하지 않은 항목이 있어 설치를 그만두었습니다. 아무것도 바꾸지 않았습니다.'
      Warn '          세 가지 모두 확인한 뒤 설치.bat 을 다시 실행하세요.'
      Finish 1
    }
  }
  $script:licenseRecord = [ordered]@{
    name = 'ED CAD TOOLS License 1.0'; time = (Get-Date -Format 's')   # Windows 사용자 이름은 남기지 않음 (12-05, 개인정보 안내)
    license = $true; copyTest = $true; noLiability = $true
  }
  Good '[ED 설치] 세 가지를 확인했습니다.'
  Say ''
  if (-not (Wait-CadClosed)) { Say '[ED 설치] 그만두었습니다. 아무것도 바꾸지 않았습니다.'; Finish 1 }

  $releases = @(Get-CadReleases)
  $alts = @(Get-AltSupports)
  $old = $null
  if (Test-Path -LiteralPath $dst) {
    if (Test-GaRoot $dst) { $old = Get-GaVersion $dst }
    elseif (@(Get-ChildItem -LiteralPath $dst -Force).Count -gt 0) {
      Warn "[ED 설치] $dst 폴더가 이미 있는데 ED CAD Tools 폴더가 아닙니다."
      Warn '          폴더 이름을 바꾸거나 옮긴 뒤 다시 실행하세요. 아무것도 바꾸지 않았습니다.'
      Finish 1
    }
  }

  Say "설치할 판   : $(Get-GaVersion $src)"
  Say "설치 폴더   : $dst"
  if ($old) { Say "이전 판     : $old  (→ ${dst}_이전판_$stamp 로 옮겨 둡니다)" }
  if ($releases.Count + $alts.Count -gt 0) {
    foreach ($r in $releases) { Say "찾은 CAD    : $($r.Title)  (프로파일 $($r.Profiles.Count)개)" }
    foreach ($s in $alts) { Say "찾은 CAD    : $($s.Title)" }
  } else {
    Warn '찾은 CAD    : 없음 — AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD 를 한 번도 켜지 않은 계정입니다.'
  }
  Say ''
  if (-not (Ask-YN '설치할까요?')) { Say '[ED 설치] 그만두었습니다. 아무것도 바꾸지 않았습니다.'; Finish 1 }

  # ---------- 1) 파일 ----------
  $prev = $null
  if (Test-Path -LiteralPath $dst) {
    if ($old) {
      $prev = "${dst}_이전판_$stamp"
      try { Move-Item -LiteralPath $dst -Destination $prev }
      catch {
        Warn "[ED 설치] 이전 판 폴더를 옮기지 못했습니다: $($_.Exception.Message)"
        Warn '          탐색기 창·CAD 를 닫고 다시 실행하세요. 아무것도 바꾸지 않았습니다.'
        Finish 1
      }
    } else { Remove-Item -LiteralPath $dst -Force }   # 빈 폴더
  }
  try {
    Copy-Item -LiteralPath $src -Destination $dst -Recurse
    foreach ($d in 'Modules\Community', 'Modules\Official') { Ensure-Dir (Join-Path $dst $d) }
    Get-ChildItem -LiteralPath $dst -Recurse -File | Unblock-File
  } catch {
    Warn "[ED 설치] 파일 복사 실패: $($_.Exception.Message)"
    if ($prev -and (Test-Path -LiteralPath $prev)) {
      if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force -ErrorAction SilentlyContinue }
      Move-Item -LiteralPath $prev -Destination $dst
      Warn '          이전 판을 제자리로 되돌렸습니다.'
    }
    Finish 1
  }
  $nOff = @(Get-ChildItem -LiteralPath (Join-Path $dst 'Modules\Official') -Filter '*.lsp').Count
  Good "[ED 설치] ① 파일 복사 완료: $dst  (기능 파일 ${nOff}개)"

  # 이전 판의 사용자 기능 (Modules\Community) — 이전 폴더 + 다른 곳에 설치돼 있던 폴더(ED_TOOLS_HOME)
  $oldRoots = @()
  if ($prev) { $oldRoots += $prev }
  foreach ($r in $releases) {
    $h = Get-Val (Join-Path $r.Key 'FixedProfile\General') 'ED_TOOLS_HOME'
    if ($h) {
      $h = Win $h
      if (($h -ine $dst) -and (Test-GaRoot $h) -and -not ($oldRoots -contains $h)) { $oldRoots += $h }
    }
  }
  $nCopy = 0
  foreach ($o in $oldRoots) {
    $c = Join-Path $o 'Modules\Community'
    if (-not (Test-Path -LiteralPath $c)) { continue }
    foreach ($f in Get-ChildItem -LiteralPath $c -Filter '*.lsp' -File) {
      $to = Join-Path $dst "Modules\Community\$($f.Name)"
      if (-not (Test-Path -LiteralPath $to)) { Copy-Item -LiteralPath $f.FullName -Destination $to; $nCopy++ }
    }
  }
  if ($nCopy -gt 0) { Good "[ED 설치] ② 이전 판의 사용자 기능 ${nCopy}개를 새 폴더로 복사했습니다 (원본은 그대로)" }
  else { Say '[ED 설치] ② 옮길 사용자 기능 없음' }
  if ($prev) { Say "           이전 판 폴더는 $prev 에 남겨 두었습니다 (잘 되면 지워도 됩니다)" }

  # ---------- 2) CAD 설정 자동 등록 ----------
  $record = [ordered]@{
    version = $ED_VERSION; root = $dst; time = (Get-Date -Format 's'); previous = $prev
    registered = $false; menu = $false; releases = @()
    consent = $script:licenseRecord   # 0) 사용 조건 확인 — 라이선스·사본으로 시험·책임 제한 (12-04)
  }
  $regDone = $false
  $menuDone = $false
  $altReg = $false
  if ($releases.Count + $alts.Count -eq 0) {
    Warn '[ED 설치] ③ CAD 설정을 찾지 못해 자동 등록을 건너뜁니다.'
    Warn '           CAD(AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD)를 한 번 켰다 끈 뒤 설치.bat 을 다시 실행하면 등록됩니다.'
  } else {
    Say ''
    Say '[ED 설치] ③ CAD 를 켤 때 ED 가 자동으로 시작되게 CAD 설정에 등록합니다.'
    if ($releases.Count -gt 0) {
      Say "           - AutoCAD·AutoCAD LT: 신뢰할 수 있는 위치에 $dst\... 추가 (보안 경고가 안 나오게)"
      Say '             시작하기 세트에 ED_BOOTSTRAP.lsp 추가'
    }
    if ($alts.Count -gt 0) {
      Say '           - BricsCAD·ZWCAD·GstarCAD: 사용자 Support 폴더의 자동 시작 파일'
      Say '             (on_doc_load.lsp·zwcaddoc.lsp·gcaddoc.lsp) 끝에 ED 시작 줄 추가 (파일의 다른 내용은 그대로)'
    }
    Say '           (바꾸기 전 값은 따로 저장해 두고, 제거.bat 이 원래대로 뺍니다)'
    if (Ask-YN '           등록할까요?') {
      $altReg = ($alts.Count -gt 0)
      if ($releases.Count -gt 0) {
      $backup = @()
      foreach ($r in $releases) {
        $gen = Join-Path $r.Key 'FixedProfile\General'
        $b = [ordered]@{ cad = $r.Cad; release = $r.Name; general = [ordered]@{}; profiles = @() }
        foreach ($n in 'ED_TOOLS_HOME', 'ED_AUTOSTART_PENDING', 'ED_AUTOSTART_OK', 'ED_MENU_PENDING') { $b.general[$n] = Get-Val $gen $n }
        foreach ($p in $r.Profiles) {
          $b.profiles += [ordered]@{
            profile = $p.Name
            TRUSTEDPATHS = Get-Val (Join-Path $p.Key 'Variables') 'TRUSTEDPATHS'
            startup = @(Get-Startup $p.Key)
          }
        }
        $backup += $b
      }
      $setupDir = Join-Path $DataDir 'setup'
      Ensure-Dir $setupDir
      $bf = Join-Path $setupDir "reg_backup_$stamp.json"
      ($backup | ConvertTo-Json -Depth 8) | Out-File -LiteralPath $bf -Encoding utf8

      $boot = Join-Path $dst 'ED_BOOTSTRAP.lsp'
      $trustItem = "$dst\..."
      foreach ($r in $releases) {
        $rr = [ordered]@{ cad = $r.Cad; release = $r.Name; profiles = @() }
        foreach ($p in $r.Profiles) {
          # 신뢰할 수 있는 위치
          $items = @(Get-Trusted $p.Key)
          $addedTrust = $false
          if (-not (Test-TrustedCovers $items $dst)) {
            $items = @($items | Where-Object { (Win $_) -ine $dst }) + $trustItem
            Set-Val (Join-Path $p.Key 'Variables') 'TRUSTEDPATHS' ($items -join ';')
            $addedTrust = $true
          }
          # 시작하기 세트 (이전 ED_BOOTSTRAP 항목은 빼고 새 항목을 맨 끝에)
          $st = @(Get-Startup $p.Key)
          $removed = @($st | Where-Object { Test-GaBoot $_ })
          $st = @($st | Where-Object { -not (Test-GaBoot $_) }) + $boot
          Set-Startup $p.Key $st
          $rr.profiles += [ordered]@{ profile = $p.Name; addedTrusted = $(if ($addedTrust) { $trustItem } else { $null }); replacedStartup = $removed }
          Say ("           · {0} / {1}: 신뢰 위치 {2}, 시작하기 세트 등록" -f $r.Title, $p.Name, $(if ($addedTrust) { '추가' } else { '이미 있음' }))
        }
        $gen = Join-Path $r.Key 'FixedProfile\General'
        Set-Val $gen 'ED_TOOLS_HOME' (Fwd $dst)
        Set-Val $gen 'ED_AUTOSTART_PENDING' (Fwd $dst)
        $record.releases += $rr
      }
      Say "           바꾸기 전 값: $bf"
      }   # AutoCAD·AutoCAD LT 끝 — 대안 CAD 자동 시작 파일은 ④ 메뉴 물음 뒤에 씀
      $regDone = $true
      $record.registered = $true
      Good '[ED 설치] ③ CAD 설정 등록 완료'
    } else {
      Say '[ED 설치] ③ 등록하지 않았습니다.'
    }
  }

  # ---------- 3) 메뉴 ----------
  if ($regDone) {
    Say ''
    if (Ask-YN "[ED 설치] ④ ED 메뉴(리본 'ED Tools 01·02' 탭·풀다운 'ED_Tools')를 CAD 를 처음 켤 때 넣을까요?") {
      foreach ($r in $releases) { Set-Val (Join-Path $r.Key 'FixedProfile\General') 'ED_MENU_PENDING' (Fwd $dst) }
      $menuDone = $true
      $record.menu = $true
      Good '[ED 설치] ④ 메뉴: CAD 를 처음 켤 때 넣습니다 (예전 ED 메뉴가 있으면 내리고 바꿉니다)'
    } else {
      Say '[ED 설치] ④ 메뉴: 넣지 않았습니다. 나중에 넣으려면 CAD 에서 ED_MENU_HELP'
    }
  }

  $setupDir = Join-Path $DataDir 'setup'
  Ensure-Dir $setupDir
  # ---------- 3-2) 대안 CAD 자동 시작 파일 (③ 에서 등록하기로 했을 때, 메뉴는 ④ 답대로) ----------
  if ($altReg) {
    $record.alt = @()
    foreach ($s in $alts) {
      $bf2 = Install-AltBoot $s $dst $menuDone $setupDir
      $record.alt += [ordered]@{ cad = $s.Kind.Name; support = $s.Support; boot = $bf2; menu = $menuDone }
      Say ("           · {0}: 자동 시작 {1}{2}" -f $s.Title, $bf2, $(if ($menuDone) { ' (메뉴는 처음 켤 때 한 번)' } else { '' }))
    }
    Good "[ED 설치] ③ BricsCAD·ZWCAD·GstarCAD 자동 시작 등록 완료 ($($alts.Count)곳, 바꾸기 전 파일: $setupDir)"
  }

  # ---------- 4) 단축키 (acadlt.pgp·acad.pgp·default.pgp·ZWCAD.pgp·gcad.pgp) ----------
  $pgpFiles = @(Get-PgpFiles)
  $altPgp = @($alts | Where-Object { Test-Path -LiteralPath (Join-Path $_.Support $_.Kind.Pgp) })
  $scSrc = Join-Path $dst 'PGP\ED_단축키.pgp'
  $scSkipped = @()
  $scDone = $false
  Say ''
  if (-not (Test-Path -LiteralPath $scSrc)) {
    Warn "[ED 설치] ⑤ 단축키 파일이 없어 건너뜁니다: $scSrc"
  } elseif ($pgpFiles.Count + $altPgp.Count -eq 0) {
    Warn '[ED 설치] ⑤ 단축키: CAD 단축 명령 파일(acadlt.pgp·acad.pgp·default.pgp·ZWCAD.pgp·gcad.pgp)을 찾지 못했습니다.'
    Warn '           CAD 를 한 번 켰다 끈 뒤 설치.bat 을 다시 실행하면 넣습니다.'
  } else {
    $nSc = @(Get-Content -LiteralPath $scSrc -Encoding UTF8 | Where-Object { $_ -match '^\s*[^;,\s]+\s*,\s*\*' }).Count
    Say "[ED 설치] ⑤ 단축키 ${nSc}개(예: LFF = ED_LFF)를 CAD 단축 명령 파일 끝에 넣습니다."
    Say "           ($(@(@($pgpFiles | ForEach-Object { Split-Path -Leaf $_ }) + @($altPgp | ForEach-Object { $_.Kind.Pgp }) | Select-Object -Unique) -join '·'))"
    Say '           (이미 쓰고 있는 단축키는 넣지 않고 그대로 둡니다. 바꾸기 전 파일은 따로 저장해 둡니다)'
    if ($altPgp.Count -gt 0) { Say '           (BricsCAD·ZWCAD·GstarCAD 에는 HK(한글 명령 해석)를 넣지 않습니다 — 그 CAD 에서는 쓰지 않는 기능)' }
    if (Ask-YN '           넣을까요?') {
      $r = Install-Pgp $dst $setupDir
      $ra = Install-AltPgp $dst $setupDir $altPgp
      $scSkipped = @($r.skipped)
      foreach ($x in $ra.skipped) { if ($scSkipped -notcontains $x) { $scSkipped += $x } }
      $scDone = $true
      $record.pgp = @{ files = @($r.files) + @($ra.files); skipped = $scSkipped }
      Good '[ED 설치] ⑤ 단축키를 넣었습니다:'
      foreach ($x in @($r.detail) + @($ra.detail)) { Say "           · $x" }
      if ($scSkipped.Count -gt 0) {
        Warn "           이미 다른 명령에 쓰고 있어 넣지 않은 단축키 $($scSkipped.Count)개: $($scSkipped -join ', ')"
        Warn '           이 명령은 ED_ 로 시작하는 이름으로 입력하세요 (예: ED_CUL).'
      }
    } else {
      Say '[ED 설치] ⑤ 단축키: 넣지 않았습니다. 명령창에는 ED_ 로 시작하는 이름을 입력하세요.'
    }
  }

  # ---------- 5) 새 판 알림 (동의한 경우에만 켬. 처음에는 Enter = 아니오, 다시 설치할 때는 Enter = 지금 설정 그대로) ----------
  $updDir = Join-Path $DataDir 'update'
  $updFile = Join-Path $updDir 'notify.txt'
  $updOn = (Test-Path -LiteralPath $updFile) -and ([IO.File]::ReadAllText($updFile).Trim() -eq '1')
  Say ''
  Say '[ED 설치] ⑥ 새 판이 나오면 CAD 를 켤 때 알림 창으로 알려 드릴까요?'
  Say '           - 하루 한 번 GitHub 배포 페이지에서 최신 판 번호만 확인합니다. 이름·PC 정보·도면은 보내지 않습니다.'
  Say '           - 접속에 필요한 IP 주소는 GitHub 에 전달됩니다. 자동으로 내려받거나 설치하지 않습니다.'
  Say '           - 나중에 언제든 바꿀 수 있습니다 (CAD 명령 ED_VERSION).'
  $updOn = Ask-YN '           알림을 켤까요?' $(if ($updOn) { 'Y' } else { 'N' })
  try {
    Ensure-Dir $updDir
    [IO.File]::WriteAllText($updFile, $(if ($updOn) { "1`r`n" } else { "0`r`n" }), [Text.Encoding]::ASCII)
    if ($updOn) { Good '[ED 설치] ⑥ 새 판 알림을 켰습니다.' }
    else { Say '[ED 설치] ⑥ 새 판 알림: 켜지 않았습니다. ED 는 스스로 인터넷에 연결하지 않습니다.' }
  } catch { Warn "[ED 설치] ⑥ 새 판 알림 설정을 저장하지 못했습니다 (알림 꺼짐): $($_.Exception.Message)" }

  ($record | ConvertTo-Json -Depth 8) | Out-File -LiteralPath (Join-Path $setupDir 'install_record.json') -Encoding utf8

  Say ''
  Say '--------------------------------------------------'
  if ($regDone) {
    Good ' 설치가 끝났습니다. 이제 CAD 를 켜세요.'
    if ($releases.Count -gt 0) { Say  "  · AutoCAD·AutoCAD LT: 명령창에 '[ED Tools] 자동 시작 확인 완료' 가 한 번 나오면 정상입니다." }
    if ($altReg) { Say  "  · BricsCAD·ZWCAD·GstarCAD: 도면을 열 때 명령창에 '[ED CAD Tools $ED_VERSION] 기능 …개' 가 나오면 정상입니다." }
    if ($menuDone) { Say "  · 리본에 'ED Tools 01·02' 탭이 생깁니다. (풀다운 'ED_Tools' 가 안 보이면 명령 ED_SHOW_MENUBAR)" }
    Say  '  · 기능 찾기: 명령 ED_TOOLS  /  설치 상태: ED_SETUP_STATUS'
    if ($scDone) { Say '  · 단축키: 명령창에 LFF 처럼 입력 (목록은 명령_한눈에_보기.pdf)' }
    Say  '  · 처음 켤 때 보안 경고가 나오면 [항상 로드] 를 누르세요.'
  } else {
    Good ' 파일 복사가 끝났습니다. 남은 일 (CAD 안에서):'
    Say  "  · CAD 를 켜고 $dst\ED_INSTALL.lsp 를 도면 위로 끌어다 놓은 뒤 안내를 따라가세요."
  }
  Say  "  · 지우려면: $dst\제거.bat"
  Say '--------------------------------------------------'
  Finish 0
}

function Ensure-Dir([string]$d) { if (-not (Test-Path -LiteralPath $d)) { [void](New-Item -ItemType Directory -Path $d -Force) } }

# ==========================================================================
function Do-Uninstall {
  $dst = Win $Target
  Say '=================================================='
  Say " ED CAD Tools 제거"
  Say '=================================================='
  if ($dst.Length -lt 4 -or -not (Test-GaRoot $dst)) {
    Warn "[ED 제거] ED CAD Tools 설치 폴더가 아닙니다: $dst  아무것도 바꾸지 않았습니다."
    Finish 1
  }
  if (-not (Wait-CadClosed)) { Say '[ED 제거] 그만두었습니다. 아무것도 바꾸지 않았습니다.'; Finish 1 }
  Say "제거할 폴더 : $dst  (판 $(Get-GaVersion $dst))"
  Say '※ ED 메뉴를 넣었다면, 제거 전에 CAD 에서 CUIUNLOAD → ED 를 [언로드] 해 두면 깔끔합니다.'
  Say ''
  if (-not (Ask-YN 'ED CAD Tools 를 제거할까요?' 'N')) { Say '[ED 제거] 그만두었습니다. 아무것도 바꾸지 않았습니다.'; Finish 1 }

  # 1) CAD 설정에서 ED 등록 빼기 (이 폴더를 가리키는 것만)
  $n = 0
  $trustItem = "$dst\..."
  foreach ($r in @(Get-CadReleases)) {
    foreach ($p in $r.Profiles) {
      $st = @(Get-Startup $p.Key)
      $keep = @($st | Where-Object { -not ((Test-GaBoot $_) -and ((Win (Split-Path -Parent $_)) -ieq $dst)) })
      if ($keep.Count -ne $st.Count) { Set-Startup $p.Key $keep; $n++ }
      $items = @(Get-Trusted $p.Key)
      $tkeep = @($items | Where-Object { ((Win $_) -ine $trustItem) -and ((Win $_) -ine $dst) })
      if ($tkeep.Count -ne $items.Count) { Set-Val (Join-Path $p.Key 'Variables') 'TRUSTEDPATHS' ($tkeep -join ';'); $n++ }
    }
    $gen = Join-Path $r.Key 'FixedProfile\General'
    foreach ($v in 'ED_TOOLS_HOME', 'ED_AUTOSTART_PENDING', 'ED_AUTOSTART_OK', 'ED_MENU_PENDING') {
      $x = Get-Val $gen $v
      if ($x -ne $null -and ($x -eq '' -or (Win $x) -ieq $dst)) { Remove-Val $gen $v }
    }
  }
  Good "[ED 제거] ① CAD 설정에서 ED 등록을 뺐습니다 (${n}곳)"
  $nb = Uninstall-AltBoot $dst (Join-Path $DataDir 'setup')
  if ($nb -gt 0) { Good "[ED 제거]    BricsCAD·ZWCAD·GstarCAD 자동 시작 파일의 ED 구간을 뺐습니다 (파일 ${nb}개, 다른 내용은 그대로)" }
  $np = Uninstall-Pgp (Join-Path $DataDir 'setup')
  if ($np -gt 0) { Good "[ED 제거]    단축키(단축 명령 파일의 ED 구간)를 뺐습니다 (파일 ${np}개, 나머지 단축키는 그대로)" }

  # 2) ED 설정 (출력 설정 등) — 기본은 남김
  if (Ask-YN '[ED 제거] ② ED 가 기억한 설정(출력 설정·마지막 값 등)도 지울까요?' 'N') {
    foreach ($r in @(Get-CadReleases)) {
      $gen = Join-Path $r.Key 'FixedProfile\General'
      if (Test-Path -LiteralPath $gen) {
        $it = Get-ItemProperty -LiteralPath $gen
        foreach ($pn in @($it.PSObject.Properties.Name | Where-Object { $_ -like 'ED_*' })) { Remove-ItemProperty -LiteralPath $gen -Name $pn }
      }
    }
    $sd = Join-Path $DataDir 'settings'
    if (Test-Path -LiteralPath $sd) { Remove-Item -LiteralPath $sd -Recurse -Force }
    Good '[ED 제거] ② ED 설정을 지웠습니다.'
  } else { Say '[ED 제거] ② ED 설정은 남겨 두었습니다 (다시 설치하면 그대로 씁니다).' }

  # 새 판 알림 동의와 확인 기록은 늘 지움 (다시 설치하면 다시 물음)
  $ud = Join-Path $DataDir 'update'
  if (Test-Path -LiteralPath $ud) { Remove-Item -LiteralPath $ud -Recurse -Force -ErrorAction SilentlyContinue }

  # 3) 사용자 기능은 문서 폴더로
  $c = Join-Path $dst 'Modules\Community'
  $mine = @(if (Test-Path -LiteralPath $c) { Get-ChildItem -LiteralPath $c -Filter '*.lsp' -File })
  if ($mine.Count -gt 0) {
    $bk = Join-Path $DocsDir "ED_CAD_Tools_사용자기능_백업_$stamp"
    Ensure-Dir $bk
    foreach ($f in $mine) { Copy-Item -LiteralPath $f.FullName -Destination $bk }
    Good "[ED 제거] ③ 사용자 기능 $($mine.Count)개를 옮겨 두었습니다: $bk"
  }

  # 4) 설치 폴더 지우기
  try {
    Remove-Item -LiteralPath $dst -Recurse -Force
    Good "[ED 제거] ④ 설치 폴더를 지웠습니다: $dst"
  } catch {
    Warn "[ED 제거] ④ 설치 폴더를 다 지우지 못했습니다: $($_.Exception.Message)"
    Warn "           탐색기·CAD 를 닫고 $dst 폴더를 직접 지우세요."
  }
  $rec = Join-Path $DataDir 'setup\install_record.json'
  if (Test-Path -LiteralPath $rec) { Remove-Item -LiteralPath $rec -Force }
  Say ''
  Say ' 제거가 끝났습니다. CAD 를 켰을 때 리본에 ED Tools 01·02 탭이 남아 있으면 CUIUNLOAD → ED → [언로드].'
  Finish 0
}

try {
  if ($Mode -eq 'Install') { Do-Install } else { Do-Uninstall }
} catch {
  Warn "[ED 설치] 뜻밖의 오류: $($_.Exception.Message)"
  Warn "          이 창의 글자를 그대로 복사해 관리자에게 보내 주세요. (줄 $($_.InvocationInfo.ScriptLineNumber))"
  Finish 1
}
