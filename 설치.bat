@echo off
chcp 949 >nul
rem ED CAD Tools 0.1.10 - 설치 (두 번 눌러 실행). 하는 일은 ED_CAD_Tools\Setup\ED_Setup.ps1 에 적혀 있음
setlocal
set "PS1=%~dp0ED_CAD_Tools\Setup\ED_Setup.ps1"
if exist "%PS1%" goto run
echo.
echo  [ED 설치] 설치 파일을 찾지 못했습니다.
echo   받은 압축 파일을 마우스 오른쪽 단추 - [모두 압축 풀기] 로 먼저 푼 뒤,
echo   푼 폴더 안의 설치.bat 을 두 번 누르세요.
echo.
pause
exit /b 1
:run
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Mode Install %*
exit /b %errorlevel%
