@echo off
setlocal EnableExtensions

if not exist "source-music.mp3" (
  echo Put the complete original soundtrack in this folder as source-music.mp3.
  pause
  exit /b 1
)

where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo FFmpeg was not found. Install FFmpeg and add it to PATH.
  pause
  exit /b 1
)

where ffprobe >nul 2>nul
if errorlevel 1 (
  echo FFprobe was not found. Install FFmpeg and add it to PATH.
  pause
  exit /b 1
)

for /f "usebackq delims=" %%D in (`ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "source-music.mp3"`) do set "SOURCE_DURATION=%%D"
if not defined SOURCE_DURATION (
  echo Could not read the original soundtrack duration.
  pause
  exit /b 1
)

for /f "usebackq delims=" %%S in (`powershell -NoProfile -Command "$d=[double]::Parse('%SOURCE_DURATION%', [Globalization.CultureInfo]::InvariantCulture); [string]::Format([Globalization.CultureInfo]::InvariantCulture, '{0:F6}', ($d - 2))"`) do set "LOOP_START=%%S"
for /f "usebackq delims=" %%L in (`powershell -NoProfile -Command "$d=[double]::Parse('%SOURCE_DURATION%', [Globalization.CultureInfo]::InvariantCulture); [string]::Format([Globalization.CultureInfo]::InvariantCulture, '{0:F6}', ($d - 4))"`) do set "LOOP_DURATION=%%L"

if not defined LOOP_START (
  echo Could not calculate loop start.
  pause
  exit /b 1
)

if not exist "assets" mkdir "assets"

ffmpeg -hide_banner -y -i "source-music.mp3" ^
  -filter_complex "[0:a:0]asplit=3[a][b][c];[a][b]acrossfade=d=4:c1=qsin:c2=qsin[ab];[ab][c]acrossfade=d=4:c1=qsin:c2=qsin[loop];[loop]atrim=start=%LOOP_START%:duration=%LOOP_DURATION%,asetpts=PTS-STARTPTS[out]" ^
  -map "[out]" -vn -map_metadata -1 ^
  -c:a libmp3lame -b:a 128k -ar 44100 -ac 2 ^
  -metadata title="New Year Background Music - Full Original Soundtrack" ^
  "assets\background.mp3"

if errorlevel 1 (
  echo FFmpeg could not process the full soundtrack.
  pause
  exit /b 1
)

echo.
echo Done: assets\background.mp3 contains the full original soundtrack.
echo The 4-second loop boundary has been smoothly crossfaded.
ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "assets\background.mp3"
pause
