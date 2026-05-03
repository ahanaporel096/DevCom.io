@echo off
set "NODE_DIR=%~dp0node-v22.12.0-win-x64"
set "PATH=%NODE_DIR%;%PATH%"
echo Installing dependencies...
"%NODE_DIR%\npm.cmd" install
echo Done.
pause
