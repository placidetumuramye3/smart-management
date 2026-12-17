@echo off
<<<<<<< HEAD
call "%~dp0backend-app\reconcile-attendance-local.cmd"
=======
setlocal

set "LOCAL_DATABASE_FILE=%~dp0instance\lyceedemuhura.db"
if not exist "%LOCAL_DATABASE_FILE%" (
    echo Local SQLite database not found: "%LOCAL_DATABASE_FILE%"
    exit /b 1
)

rem Use the same local SQLite database as run-local.cmd for this process only.
set "DATABASE_URL=sqlite:///lyceedemuhura.db"
cd /d "%~dp0"
py -m flask --app run.py reconcile-daily-attendance
>>>>>>> febc161c2a99df987ac25250d3739c2c711148b6
exit /b %ERRORLEVEL%
