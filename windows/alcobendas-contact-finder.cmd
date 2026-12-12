@echo off
rem Lanzador Windows para Alcobendas Contactos (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0alcobendas-contact-finder.ps1" %*
exit /b %ERRORLEVEL%
