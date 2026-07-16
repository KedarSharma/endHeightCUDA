@echo off

call "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\Tools\VsDevCmd.bat" -arch=x64

cd /d "%~dp0"

nvcc ^
-arch=sm_89 ^
src\main.cu ^
src\kernel.cu ^
src\cpu_reference.cpp ^
src\java_random.cu ^
src\perlin.cu ^
src\end_noise.cu ^
src\cuda_end\end116.cu ^
cubiomes\biomenoise.c ^
cubiomes\biomes.c ^
cubiomes\finders.c ^
cubiomes\generator.c ^
cubiomes\layers.c ^
cubiomes\noise.c ^
cubiomes\quadbase.c ^
cubiomes\util.c ^
-o EndHeightCUDA.exe

if errorlevel 1 (
    echo.
    echo Build FAILED.
    pause
    exit /b
)

echo.
echo ===== Running =====
echo.

EndHeightCUDA.exe

echo.
pause