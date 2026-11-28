@echo off
chcp 65001 > nul & REM Sets the encoding to UTF-8

title Local Repository Initializer
echo Local Repository Initializer

:options

echo.

echo 1 - Initialize a local repository
echo 2 - See instructions about how to use the executable & REM Will be added soon
echo 3 - Exit

echo.

set /p choice="Choose one of the options above:"

if "%choice%" == "1" ( goto questions )
if "%choice%" == "2" ( goto instructions )
if "%choice%" == "3" ( exit )

echo.

echo Invalid choice, try again.
timeout /nobreak /t 5

goto options

:questions

cls
echo Questions & echo.

set /p repoName="Give your local repository a name that you can later recognize:"
if not defined repoName ( goto init-error )

set /p repoURL="Insert the repository HTTPS/SSH URL given by Github.com:"
if not defined repoURL ( goto init-error )

set /p hasReadme="Will the repository have a README.md? (y/n)"
if not defined hasReadme ( goto init-error )

echo Questions are finished & goto assembly-repo

:instructions

cls
echo Instructions & echo.

echo Choose an option in the options menu, if to initialize a repository, read with calm before an action. Press 'Enter' to return to the options menu.
pause & cls & goto options

:assembly-repo

cls
echo Assembly Repository

REM Windows commands
mkdir "%repoName%" || goto init-error
cd "%repoName%" || goto init-error

REM Git Bash commands
git init -b main || goto init-error
git remote add origin "%repoURL%" || goto init-error

if /i "%hasReadme%" == "y" ( echo # %repoName > README.md )

set /p openVSCode="The assembly of the local repository has ended, do you wish to open VSCode? (y/n)"

if /i "%openVSCode%" == "y" (
    echo Starting VSCode...
    code .
    echo VSCode is starting on your computer, the executable will now end.
    timeout /nobreak /t 3
    exit
)

echo Understandable, you will be redirected to the options menu.
timeout /t 3
cd .. & cls & goto options

:init-error
cls

echo An error has occured when trying to initialize the repository, be sure the repository exists before using the executable again.
timeout /nobreak /t 5

cls & goto options