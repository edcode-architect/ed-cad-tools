@echo off
chcp 949 >nul
rem ED CAD Tools - 제거 (두 번 눌러 실행). 이 폴더를 지우므로 제거 스크립트를 임시 폴더에 복사해서 실행함
setlocal
set "ED_ROOT=%~dp0"
set "ED_ROOT=%ED_ROOT:~0,-1%"
set "TMPPS=%TEMP%\ED_Setup_uninstall_%RANDOM%.ps1"
if exist "%ED_ROOT%\Setup\ED_Setup.ps1" goto run
echo.
echo  [ED 제거] 제거 파일(Setup\ED_Setup.ps1)을 찾지 못했습니다. 이 폴더를 직접 지우세요.
echo.
pause
exit /b 1
:run
copy /y "%ED_ROOT%\Setup\ED_Setup.ps1" "%TMPPS%" >nul
cd /d "%TEMP%"
rem 아래 한 줄 안에서 끝내야 함 (실행 중에 이 파일이 지워짐)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%" -Mode Uninstall -Target "%ED_ROOT%" %* & del "%TMPPS%" >nul 2>&1 & exit /b
