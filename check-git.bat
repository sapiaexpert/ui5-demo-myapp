@echo off
echo ========================================
echo  Verificar Configuracion de Git
echo ========================================
echo.

where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [X] Git NO esta instalado
    echo.
    echo Descarga Git desde: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo [OK] Git esta instalado
git --version
echo.

echo Verificando configuracion global...
echo.

echo [Usuario]
git config --global user.name
if %ERRORLEVEL% NEQ 0 (
    echo [X] No configurado
    echo.
    echo Configura con:
    echo   git config --global user.name "Tu Nombre"
) else (
    echo [OK] Configurado
)
echo.

echo [Email]
git config --global user.email
if %ERRORLEVEL% NEQ 0 (
    echo [X] No configurado
    echo.
    echo Configura con:
    echo   git config --global user.email "tu-email@ejemplo.com"
) else (
    echo [OK] Configurado
)
echo.

echo [Credential Helper]
git config --global credential.helper
if %ERRORLEVEL% NEQ 0 (
    echo [INFO] No configurado (opcional)
    echo.
    echo Para guardar credenciales:
    echo   git config --global credential.helper wincred
) else (
    echo [OK] Configurado
)
echo.

echo ========================================
echo  Verificacion de Repositorio Local
echo ========================================
echo.

cd /d "D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp"

if exist ".git" (
    echo [OK] Repositorio Git inicializado
    echo.
    
    echo [Branch actual]
    git branch --show-current
    echo.
    
    echo [Remotes configurados]
    git remote -v
    if %ERRORLEVEL% NEQ 0 (
        echo [INFO] No hay remotes configurados
        echo.
        echo Para agregar GitHub:
        echo   git remote add origin https://github.com/TU-USUARIO/repo.git
    )
    echo.
    
    echo [Ultimos 5 commits]
    git log --oneline -5 2>nul
    echo.
    
    echo [Estado actual]
    git status --short
    echo.
) else (
    echo [X] Repositorio Git NO inicializado
    echo.
    echo Ejecuta: git-setup.bat
    echo.
)

echo ========================================
echo  Verificacion completa
echo ========================================
echo.
pause
