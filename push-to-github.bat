@echo off
echo ========================================
echo  Subir a GitHub - Rapido
echo ========================================
echo.
echo Este script sube tus cambios a GitHub.
echo.
echo Asegurate de:
echo 1. Tener Git instalado
echo 2. Tener el remote origin configurado
echo 3. Haber hecho commit de tus cambios
echo.

cd /d "D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp"

where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Git no esta instalado
    pause
    exit /b 1
)

if not exist ".git" (
    echo [ERROR] Repositorio no inicializado
    echo Ejecuta: git-setup.bat
    pause
    exit /b 1
)

echo Estado actual:
git status --short
echo.

set /p CONFIRM="¿Deseas agregar, commit y push todos los cambios? (S/N): "
if /i not "%CONFIRM%"=="S" (
    echo Operacion cancelada
    pause
    exit /b 0
)

echo.
echo [1/3] Agregando archivos...
git add .

echo.
set /p COMMIT_MSG="Mensaje del commit (deja vacio para 'update'): "
if "%COMMIT_MSG%"=="" set COMMIT_MSG=chore: update

echo.
echo [2/3] Creando commit: %COMMIT_MSG%
git commit -m "%COMMIT_MSG%"
if %ERRORLEVEL% NEQ 0 (
    echo [INFO] No hay cambios para commit o hubo un error
)

echo.
echo [3/3] Subiendo a GitHub...
git push
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo subir a GitHub
    echo.
    echo Posibles razones:
    echo 1. No hay remote configurado
    echo 2. Credenciales incorrectas
    echo 3. No hay conexion a internet
    echo.
    echo Verifica con: check-git.bat
    pause
    exit /b 1
)

echo.
echo ========================================
echo  Subido exitosamente a GitHub!
echo ========================================
echo.
pause
