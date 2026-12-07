@echo off
setlocal
cd /d "%~dp0"
where powershell.exe >nul 2>nul
if errorlevel 1 goto error
echo Reconstruyendo y verificando los cuatro datasets...
if not exist "GPR_IMAGES.zip" goto error
echo Verificando GPR_IMAGES.zip...
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'GPR_IMAGES.zip' -Algorithm SHA256).Hash -ne '7cadae9129d82b6a55b56d6865998a12c2fdc4b91af9f3ae6f7a3c9bae3e3e0d') { exit 1 }"
if errorlevel 1 goto error
if not exist "IR_IMAGES.zip" goto error
echo Verificando IR_IMAGES.zip...
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'IR_IMAGES.zip' -Algorithm SHA256).Hash -ne '6d114973ebf216f842b987d17ef8a78d30f087198680c65c3e0365aefacbf457') { exit 1 }"
if errorlevel 1 goto error
if exist "RGB_IMAGES.zip" goto verify_RGB_IMAGES
if not exist "RGB_IMAGES.zip.001" goto error
if not exist "RGB_IMAGES.zip.002" goto error
if not exist "RGB_IMAGES.zip.003" goto error
if not exist "RGB_IMAGES.zip.004" goto error
if exist "RGB_IMAGES.zip.tmp" goto error
echo Reuniendo RGB_IMAGES.zip...
copy /b "RGB_IMAGES.zip.001"+"RGB_IMAGES.zip.002"+"RGB_IMAGES.zip.003"+"RGB_IMAGES.zip.004" "RGB_IMAGES.zip.tmp" >nul
if errorlevel 1 goto error
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'RGB_IMAGES.zip.tmp' -Algorithm SHA256).Hash -ne 'f6eea8f4278d09b18086472a40d3c38d530240733df1760eb8ffc98377dc5b92') { exit 1 }"
if errorlevel 1 goto error
move /-Y "RGB_IMAGES.zip.tmp" "RGB_IMAGES.zip" >nul
if errorlevel 1 goto error
:verify_RGB_IMAGES
if not exist "RGB_IMAGES.zip" goto error
echo Verificando RGB_IMAGES.zip...
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'RGB_IMAGES.zip' -Algorithm SHA256).Hash -ne 'f6eea8f4278d09b18086472a40d3c38d530240733df1760eb8ffc98377dc5b92') { exit 1 }"
if errorlevel 1 goto error
if exist "THERMAL_IMAGES.zip" goto verify_THERMAL_IMAGES
if not exist "THERMAL_IMAGES.zip.001" goto error
if not exist "THERMAL_IMAGES.zip.002" goto error
if not exist "THERMAL_IMAGES.zip.003" goto error
if exist "THERMAL_IMAGES.zip.tmp" goto error
echo Reuniendo THERMAL_IMAGES.zip...
copy /b "THERMAL_IMAGES.zip.001"+"THERMAL_IMAGES.zip.002"+"THERMAL_IMAGES.zip.003" "THERMAL_IMAGES.zip.tmp" >nul
if errorlevel 1 goto error
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'THERMAL_IMAGES.zip.tmp' -Algorithm SHA256).Hash -ne 'cfd6133244161e3e3a5efdb7b0e13f842d935c7a8205516eb1fb060285b6ce54') { exit 1 }"
if errorlevel 1 goto error
move /-Y "THERMAL_IMAGES.zip.tmp" "THERMAL_IMAGES.zip" >nul
if errorlevel 1 goto error
:verify_THERMAL_IMAGES
if not exist "THERMAL_IMAGES.zip" goto error
echo Verificando THERMAL_IMAGES.zip...
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; if ((Get-FileHash -LiteralPath 'THERMAL_IMAGES.zip' -Algorithm SHA256).Hash -ne 'cfd6133244161e3e3a5efdb7b0e13f842d935c7a8205516eb1fb060285b6ce54') { exit 1 }"
if errorlevel 1 goto error
echo.
echo OK: Los cuatro ZIP estan completos y verificados.
echo Ahora puedes extraer GPR_IMAGES.zip, IR_IMAGES.zip, RGB_IMAGES.zip y THERMAL_IMAGES.zip.
pause
exit /b 0
:error
echo ERROR: Revisa que esten todas las partes y que no haya un archivo .tmp previo.
echo Si la verificacion fallo, vuelve a descargar el archivo afectado.
pause
exit /b 1
