@echo off
cd /d "%~dp0"
if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    echo.
)
echo Starting dev server...
echo Open http://localhost:5173 in your browser
start http://localhost:5173
call npm run dev
pause