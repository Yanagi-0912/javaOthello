@echo off
cd /d "%~dp0" || exit /b 1
if exist "javaOthello.jar" (
    java -jar javaOthello.jar
) else (
    cd .. || exit /b 1
    call mvn javafx:run
)
if errorlevel 1 (
    pause
    exit /b 1
)

