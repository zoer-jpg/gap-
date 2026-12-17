@echo off
setlocal
chcp 936 >nul
set "PAGE=%~dp0gap的年轻人.html"
if not exist "%PAGE%" (
  echo 找不到 gap的年轻人.html
  pause
  exit /b 1
)
set "URL=file:///%PAGE:/=/%"
set "PROFILE=%TEMP%\gap-html-autoplay"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

if exist "%CHROME%" (
  start "" "%CHROME%" --autoplay-policy=no-user-gesture-required --user-data-dir="%PROFILE%" --no-first-run --no-default-browser-check "%URL%"
  exit /b
)
if exist "%EDGE%" (
  start "" "%EDGE%" --autoplay-policy=no-user-gesture-required --user-data-dir="%PROFILE%" --no-first-run --no-default-browser-check "%URL%"
  exit /b
)

rem 没找到 Chrome / Edge：用默认浏览器打开（可能需要在页面里点一下才会出声）
start "" "%PAGE%"
