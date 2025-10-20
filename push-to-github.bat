@echo off
echo ========================================
echo  Subir a GitHub - Rapido
echo ========================================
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

REM Verificar si hay remote configurado
git remote get-url origin >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No hay remote configurado
    echo.
    echo Necesitas conectar con GitHub primero.
    echo.
    echo Ejecuta: setup-github-remote.bat
    echo.
    pause
    exit /b 1
)

echo Remote configurado:
git remote get-url origin
echo.

echo Estado actual:
git status --short
if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Working tree limpio
) else (
    echo.
)

set /p CONFIRM="┬┐Deseas agregar, commit y push todos los cambios? (S/N): "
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
    echo [INFO] No hay cambios para commit
    echo.
    set /p PUSHONLY="┬┐Intentar push de commits anteriores? (S/N): "
    if /i not "!PUSHONLY!"=="S" (
        echo Operacion cancelada
        pause
        exit /b 0
    )
)

echo.
echo [3/3] Subiendo a GitHub...
git push
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo subir a GitHub
    echo.
    echo Posibles razones:
    echo 1. Credenciales incorrectas
    echo 2. No hay conexion a internet
    echo 3. Branch no tiene upstream
    echo.
    echo Intentando con: git push -u origin main
    git push -u origin main
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Fallo tambien con -u origin main
        echo.
        echo Verifica con: check-git.bat
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo  ┬íSubido exitosamente a GitHub!
echo ========================================
echo.
echo Ver tu repositorio en:
git remote get-url origin
echo.
pause
