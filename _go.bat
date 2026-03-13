@echo off
cd /d C:\Users\prns-\Desktop\aqari_app
node _write_files.js
echo.
echo === Running Flutter ===
C:\Users\prns-\flutter\bin\flutter.bat run -d chrome --web-port 8080
