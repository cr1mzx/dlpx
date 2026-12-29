@echo off
chcp 65001 >nul
setlocal DisableDelayedExpansion
set "YTDLP=%~dp0yt-dlp.exe"
set "COOKIES="
set "WAIT_TIME=10"
set "URL="

for %%F in ("%CD%\*cookies.txt") do (
    if not defined COOKIES set "COOKIES=%%~fF"
)

for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "Get-Clipboard"`) do (
    set "URL=%%i"
)

if not defined URL (
    echo Буфер обмена пуст или не содержит ссылку.
    pause
    exit /b 1
)

set /p "start_time=Введите время начала: "
set /p "end_time=Введите время конца: "

setlocal EnableDelayedExpansion
set "EXTRA_ARGS="
if defined COOKIES (
    set "EXTRA_ARGS=--cookies "!COOKIES!""
    echo Используется файл cookies: "!COOKIES!"
)

"!YTDLP!" !EXTRA_ARGS! --js-runtimes node --download-sections "*!start_time!-!end_time!" -f bestaudio --extract-audio --audio-format mp3 --embed-metadata --embed-thumbnail "!URL!"

if errorlevel 1 (
    echo Произошла ошибка при скачивании.
    pause
    exit /b 1
)

echo Скачивание завершено успешно. Консоль закроется через %WAIT_TIME% секунд.
timeout /t %WAIT_TIME% /nobreak >nul
endlocal
endlocal
exit