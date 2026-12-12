@echo off
rem Lanzador Windows para 1. Generar clave en tu máquina de trabajo (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0sc-lab-win-loc.ps1" %*
exit /b %ERRORLEVEL%
