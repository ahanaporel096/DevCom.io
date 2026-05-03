@echo off
set "NODE_DIR=%~dp0node-v22.12.0-win-x64"
set "PATH=%NODE_DIR%;%PATH%"
echo Starting DevCom.io dev server...
echo Open http://localhost:3000 in your browser
"%NODE_DIR%\node.exe" "%NODE_DIR%\node_modules\npm\bin\npm-cli.js" run dev
pause
