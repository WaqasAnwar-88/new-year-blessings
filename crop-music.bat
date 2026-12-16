@echo off
setlocal
if not exist "source-music.mp3" (
  echo Put the original MP3 in this folder and name it source-music.mp3.
  pause
  exit /b 1
)
if not exist "assets" mkdir "assets"
ffmpeg -hide_banner -y -ss 5 -i "source-music.mp3" -map_metadata -1 -vn -c:a libmp3lame -b:a 96k "assets\background.mp3"
if errorlevel 1 (
  echo FFmpeg could not crop the soundtrack. Check that FFmpeg is installed.
  pause
  exit /b 1
)
echo Done: assets\background.mp3 starts at the original 00:05 mark.
pause
