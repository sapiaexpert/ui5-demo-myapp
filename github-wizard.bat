@echo off
setlocal enabledelayedexpansion
echo ========================================
echo  GUIA PASO A PASO: Subir a GitHub
echo ========================================
echo.
echo Vamos a hacerlo en pasos super simples.
echo.
pause

echo.
echo ========================================
echo  PASO 1: Abrir Git Bash
echo ========================================
echo.
echo Git Bash es una terminal especial que viene con Git.
echo.
echo Para abrirla:
echo 1. Presiona Win+R
echo 2. Escribe: "C:\Program Files\Git\git-bash.exe"
echo 3. Si no existe, busca "Git Bash" en el menu inicio
echo.
echo O mas facil:
echo 1. Abre el Explorador de Windows
echo 2. Ve a: D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp
echo 3. Click derecho en el espacio en blanco
echo 4. Selecciona "Git Bash Here"
echo.
pause

echo.
echo ========================================
echo  PASO 2: Verificar Remotes Actuales
echo ========================================
echo.
echo En Git Bash, ejecuta este comando:
echo.
echo   git remote -v
echo.
echo Copia y pega aqui lo que te muestra:
echo (deja vacio si no muestra nada)
echo.
set /p REMOTES="Pega aqui (o Enter si vacio): "

if "%REMOTES%"=="" (
    echo.
    echo [OK] No hay remotes configurados. Perfecto para empezar.
    set HAS_REMOTE=NO
) else (
    echo.
    echo [INFO] Ya tienes remotes. Vamos a reconfigurar.
    set HAS_REMOTE=SI
)

echo.
pause

echo.
echo ========================================
echo  PASO 3: Crear Repositorio en GitHub
echo ========================================
echo.
echo Abre tu navegador y ve a: https://github.com/new
echo.
echo Completa asi:
echo   Repository name: ui5-demo-myapp
echo   Description: My first SAPUI5 TypeScript app
echo   Public o Private: (lo que prefieras)
echo   [ ] NO marques "Add a README file"
echo.
echo Click en "Create repository"
echo.
echo Cuando termine, te mostrara una pagina con instrucciones.
echo.
set /p REPO_CREATED="Ya creaste el repositorio? (S/N): "
if /i not "!REPO_CREATED!"=="S" (
    echo.
    echo Termina de crear el repositorio y vuelve a ejecutar este script.
    pause
    exit /b 0
)

echo.
echo ========================================
echo  PASO 4: Obtener URL del Repositorio
echo ========================================
echo.
echo En la pagina de GitHub que acabas de crear,
echo busca la seccion "...or push an existing repository"
echo.
echo Veras una URL que se ve asi:
echo   https://github.com/TU-USUARIO/ui5-demo-myapp.git
echo.
echo Copiala completa (con el .git al final)
echo.
set /p REPO_URL="Pega la URL aqui: "

if "%REPO_URL%"=="" (
    echo [ERROR] No ingresaste ninguna URL
    pause
    exit /b 1
)

echo.
echo URL ingresada: %REPO_URL%
echo.

echo.
echo ========================================
echo  PASO 5: Comandos a Ejecutar
echo ========================================
echo.
echo Ahora COPIA estos comandos y PEGALOS en Git Bash:
echo.
echo ------------------------------------------------

if "%HAS_REMOTE%"=="SI" (
    echo git remote remove origin
)

echo git remote add origin %REPO_URL%
echo git branch -M main
echo git push -u origin main
echo ------------------------------------------------
echo.
echo IMPORTANTE al ejecutar:
echo.
echo 1. Cuando pida "Username": tu usuario de GitHub
echo 2. Cuando pida "Password": TU PERSONAL ACCESS TOKEN
echo    (NO tu password de GitHub)
echo.
echo Si no tienes un token:
echo   https://github.com/settings/tokens
echo   - Generate new token (classic)
echo   - Marca: repo
echo   - Copia el token generado
echo.

pause

echo.
echo ========================================
echo  PASO 6: Verificar
echo ========================================
echo.
echo Si todo salio bien, en Git Bash deberia decir:
echo   "Branch 'main' set up to track remote branch..."
echo.
echo Verifica en GitHub:
echo %REPO_URL:.git=%
echo.
echo Deberian aparecer todos tus archivos.
echo.
set /p SUCCESS="Funciono? (S/N): "

if /i "!SUCCESS!"=="S" (
    echo.
    echo ========================================
    echo  EXITO! Todo configurado
    echo ========================================
    echo.
    echo Ahora puedes usar comandos normales de Git:
    echo.
    echo   git add .
    echo   git commit -m "mensaje"
    echo   git push
    echo.
    echo O simplemente ejecuta: push-to-github.bat
    echo.
) else (
    echo.
    echo ========================================
    echo  Algo salio mal?
    echo ========================================
    echo.
    echo Posibles problemas:
    echo.
    echo 1. Token incorrecto o sin permisos
    echo    - Crea uno nuevo en: https://github.com/settings/tokens
    echo    - Asegurate de marcar "repo"
    echo.
    echo 2. URL incorrecta
    echo    - Verifica que copiaste bien la URL
    echo    - Debe terminar en .git
    echo.
    echo 3. Repositorio no existe
    echo    - Verifica en GitHub que se creo correctamente
    echo.
    echo Ejecuta este script de nuevo para reintentar.
    echo.
)

pause
