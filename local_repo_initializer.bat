@echo off
chcp 65001 > nul & REM Sets the encoding to UTF-8

title Local Repository Initializer
echo Local Repository Initializer

:options
echo.

REM options here

:questions
echo Questions & echo.

REM questions of configuration here

:init-error
echo An error has occured

REM inform the user an error occured and goto label :options after a timeout

pause
