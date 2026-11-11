@echo off
set CLEAN_DATE=%DATE:/=-%
set CLEAN_DATE=%CLEAN_DATE: =%

for /f "tokens=1 delims=.," %%a in ("%TIME%") do set BASE_TIME=%%a
set CLEAN_TIME=%BASE_TIME::=-%
set CLEAN_TIME=%CLEAN_TIME: =0%

set LOG_FILE=%USERPROFILE%\terminal_logs\machine_three_session_%CLEAN_DATE%_%CLEAN_TIME%.md
if not exist "%USERPROFILE%\terminal_logs" mkdir "%USERPROFILE%\terminal_logs"

echo # Terminal Session Log > "%LOG_FILE%"
echo - **Start Time:** %DATE% %TIME% >> "%LOG_FILE%"
echo - **User:** %USERNAME% >> "%LOG_FILE%"
echo - **Host:** %COMPUTERNAME% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"
echo ```cmd >> "%LOG_FILE%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%USERPROFILE%\log_cmd.ps1"

echo ``` >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"
echo - **End Time:** %DATE% %TIME% >> "%LOG_FILE%"
