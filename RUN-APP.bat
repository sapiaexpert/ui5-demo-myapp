@echo off
echo ========================================
echo  Iniciando Aplicacion UI5
echo  com.demo.myapp
echo ========================================
echo.
echo La aplicacion se abrira automaticamente
echo en tu navegador predeterminado.
echo.
echo IMPORTANTE: NO cierres esta ventana
echo mientras uses la aplicacion.
echo.
echo Para detener el servidor: Presiona Ctrl+C
echo ========================================
echo.

cd /d "D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp"

echo Iniciando servidor UI5...
echo.

start http://localhost:8080/index.html

npm start
