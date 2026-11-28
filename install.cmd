@echo off
rem Uso: install.cmd "C:\ruta\de\los\juegos"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\install.ps1" %*
exit /b %ERRORLEVEL%
