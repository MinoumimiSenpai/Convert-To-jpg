bat
@echo off
setlocal enabledelayedexpansion
set count=0

for /r %%a in (*.heic *.jpeg *.webp *.png *.jfif *.avif *.tif *.tiff) do (
    set /a count+=1
    echo !count!. %%a
    magick "%%a" "%%~dpna.jpg"
    if not errorlevel 1 del "%%a"
)
echo Conversion complete! All files have been converted to .jpg and deleted.
pause
