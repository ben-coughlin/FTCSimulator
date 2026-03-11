@echo off
cd /d "%~dp0"
call mvn -q package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Build failed.
    pause
    exit /b 1
)
java -jar target\ftc-simulator-1.0-jar-with-dependencies.jar
pause
