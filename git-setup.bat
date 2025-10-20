@echo off
echo ========================================
echo  Git Setup - UI5 Application
echo  com.demo.myapp
echo ========================================
echo.

REM Verificar si Git está instalado
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Git no esta instalado en tu sistema
    echo.
    echo Por favor instala Git desde: https://git-scm.com/download/win
    echo.
    echo Despues de instalar Git, ejecuta este script nuevamente.
    echo.
    pause
    exit /b 1
)

echo [OK] Git esta instalado
git --version
echo.

cd /d "D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp"

REM Verificar si ya está inicializado
if exist ".git" (
    echo [INFO] Este proyecto ya tiene Git inicializado
    echo.
    git log --oneline -5 2>nul
    echo.
    echo Commits recientes mostrados arriba.
    echo.
    pause
    exit /b 0
)

echo Inicializando repositorio Git...
git init
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo inicializar Git
    pause
    exit /b 1
)
echo [OK] Repositorio inicializado
echo.

echo Agregando archivos al staging...
git add .
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudieron agregar los archivos
    pause
    exit /b 1
)
echo [OK] Archivos agregados
echo.

echo Creando primer commit...
git commit -m "feat: initial commit - SAPUI5 TypeScript application"
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo crear el commit
    echo.
    echo Verifica que Git este configurado:
    echo   git config --global user.name "Tu Nombre"
    echo   git config --global user.email "tu-email@ejemplo.com"
    pause
    exit /b 1
)
echo [OK] Primer commit creado
echo.

echo ========================================
echo  Git inicializado exitosamente!
echo ========================================
echo.
echo Siguiente paso: Subir a GitHub
echo.
echo 1. Crea un repositorio en: https://github.com/new
echo    Nombre sugerido: ui5-demo-myapp
echo.
echo 2. NO inicialices con README (ya tienes archivos)
echo.
echo 3. Copia el URL del repositorio (ej: https://github.com/TU-USUARIO/ui5-demo-myapp.git)
echo.
echo 4. Ejecuta estos comandos (reemplaza TU-USUARIO):
echo.
echo    git remote add origin https://github.com/TU-USUARIO/ui5-demo-myapp.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 5. Cuando pida credenciales:
echo    - Usuario: Tu username de GitHub
echo    - Password: Un Personal Access Token (NO tu password)
echo.
echo Para crear un token: https://github.com/settings/tokens
echo.
echo Para mas detalles, lee: GIT-SETUP-GUIDE.md
echo.
pause
