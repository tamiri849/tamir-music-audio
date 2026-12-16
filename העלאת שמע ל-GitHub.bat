@echo off
cd /d "%~dp0"
echo.
echo Uploading the test song to GitHub (tamiri849/tamir-music-audio)...
echo If a sign-in window opens, sign in to GitHub as usual.
echo.
set "GIT=git"
if exist "C:\Program Files\Git\cmd\git.exe" set "GIT=C:\Program Files\Git\cmd\git.exe"
if not exist ".git" "%GIT%" init -b main
"%GIT%" add -A
"%GIT%" -c user.name="Tamir" -c user.email="tamiri849@users.noreply.github.com" commit -m "audio pilot"
"%GIT%" remote remove origin >nul 2>&1
"%GIT%" remote add origin https://github.com/tamiri849/tamir-music-audio.git
"%GIT%" push -u origin main
echo.
if errorlevel 1 ( echo FAILED - take a photo of this window and send it to Claude. ) else ( echo DONE - the song was uploaded. Tell Claude: done. )
echo.
pause
