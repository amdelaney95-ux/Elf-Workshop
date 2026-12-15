@echo off
REM One-time setup: connects this folder to the Elf-Workshop repository on GitHub, so
REM build-pwa.bat (in the elf-workshop game folder) can upload new versions.
REM The repository already has this same website in it, so this doesn't upload anything:
REM it only links the folder to it.
setlocal
cd /d "%~dp0"
where git >nul 2>nul || (echo Git is not installed. Install "Git for Windows" from git-scm.com. & pause & exit /b 1)
if exist ".git" (echo This folder is already connected to GitHub. & git remote -v & pause & exit /b 0)

set "REPO=https://github.com/amdelaney95-ux/Elf-Workshop.git"
git init -q -b main || goto :error
git remote add origin "%REPO%" || goto :error
echo Getting the copy on GitHub (Git may open a browser window to sign in)...
git fetch -q origin main || goto :error
REM Point this folder at GitHub's copy without changing any files here.
git reset -q origin/main || goto :error
git branch -q -u origin/main || goto :error
echo.
echo Connected. Anything different from GitHub's copy is listed here (nothing listed = identical):
git -c core.safecrlf=false status --short
echo.
echo The game is at https://amdelaney95-ux.github.io/Elf-Workshop/
pause
exit /b 0
:error
echo Something went wrong - see the messages above. Nothing is lost; you can run this again.
pause
exit /b 1
