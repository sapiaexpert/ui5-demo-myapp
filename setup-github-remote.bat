@echo off
echo ========================================
echo  Configurar Remote de GitHub
echo ========================================
echo.
echo Este script te ayudara a conectar tu
echo repositorio local con GitHub.
echo.

cd /d "D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp"

REM Verificar remotes actuales
echo Verificando configuracion actual...
git remote -v
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Ya tienes remotes configurados arriba.
    echo.
    set /p REMOVE="┬┐Deseas reconfigurar? (S/N): "
    if /i not "!REMOVE!"=="S" (
        echo Operacion cancelada
        pause
        exit /b 0
    )
    echo.
    echo Removiendo remote anterior...
    git remote remove origin
)

echo.
echo ========================================
echo  Paso 1: Crear Repositorio en GitHub
echo ========================================
echo.
echo Si NO has creado el repositorio en GitHub:
echo.
echo 1. Ve a: https://github.com/new
echo 2. Nombre del repo: ui5-demo-myapp
echo 3. NO marques "Initialize with README"
echo 4. Click "Create repository"
echo.

pause

echo.
echo ========================================
echo  Paso 2: Obtener URL del Repositorio
echo ========================================
echo.
echo En la pagina de GitHub que se acaba de crear,
echo copia la URL HTTPS que aparece, algo como:
echo.
echo   https://github.com/TU-USUARIO/ui5-demo-myapp.git
echo.

set /p REPO_URL="Pega la URL de tu repositorio aqui: "

if "%REPO_URL%"=="" (
    echo [ERROR] No ingresaste ninguna URL
    pause
    exit /b 1
)

echo.
echo URL ingresada: %REPO_URL%
echo.
set /p CONFIRM="┬┐Es correcta? (S/N): "
if /i not "%CONFIRM%"=="S" (
    echo Operacion cancelada
    pause
    exit /b 0
)

echo.
echo Agregando remote origin...
git remote add origin %REPO_URL%
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo agregar el remote
    pause
    exit /b 1
)

echo [OK] Remote agregado correctamente
echo.

echo Verificando configuracion...
git remote -v
echo.

echo.
echo ========================================
echo  Paso 3: Renombrar Branch a 'main'
echo ========================================
echo.
echo GitHub usa 'main' como branch principal.
echo Tu tienes 'master'. Vamos a renombrarlo.
echo.

git branch -M main
echo [OK] Branch renombrado a 'main'
echo.

echo.
echo ========================================
echo  Paso 4: Subir a GitHub (PRIMER PUSH)
echo ========================================
echo.
echo Ahora vamos a subir tu codigo a GitHub.
echo Te pedira credenciales:
echo.
echo - Username: Tu usuario de GitHub
echo - Password: Tu Personal Access Token (NO tu password)
echo.
echo Si NO tienes un token:
echo 1. Ve a: https://github.com/settings/tokens
echo 2. Generate new token (classic)
echo 3. Selecciona "repo"
echo 4. Copia el token generado
echo.

pause

echo.
echo Subiendo a GitHub...
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo  ┬íEXITO! Subido a GitHub
    echo ========================================
    echo.
    echo Tu repositorio esta en:
    echo %REPO_URL:.git=%
    echo.
    echo Proximas veces solo ejecuta:
    echo   push-to-github.bat
    echo.
) else (
    echo.
    echo ========================================
    echo  ERROR al subir
    echo ========================================
    echo.
    echo Posibles causas:
    echo 1. Credenciales incorrectas
    echo 2. No tienes permisos en el repositorio
    echo 3. El repositorio no existe en GitHub
    echo 4. Problemas de conexion
    echo.
    echo Verifica y vuelve a intentar.
    echo.
)

pause
