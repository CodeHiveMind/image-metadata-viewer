@echo off
cd /d "%~dp0"
echo =================================
echo   Image Metadata Viewer - BUILD
echo =================================
echo.
if not exist "node_modules" (
    echo [1/2] Installing dependencies...
    call npm install
    echo.
) else (
    echo [1/2] Dependencies OK
)
echo.
echo [2/2] Building...
call npm run build
echo.
if exist "dist" (
    copy /y "start-dist.bat" "dist\start.bat" >nul
    echo =================================
    echo   BUILD SUCCESS
    echo   Offline files: dist\
    echo   Double-click: dist\start.bat
    echo =================================
    start explorer dist
) else (
    echo [ERROR] Build failed, check messages above
)
pause