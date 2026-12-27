@echo off
setlocal enabledelayedexpansion
set count=0

for %%a in (*.heic *.jpeg *.webp *.png *.jfif *.avif *.tif *.tiff) do (
    set /a count+=1
    echo !count!. %%a
    magick "%%a" "%%~na.jpg"
    del "%%a"
)

echo Conversion complete! All !count! files have been converted to .jpg and deleted.
pause
