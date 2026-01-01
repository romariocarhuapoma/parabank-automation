@echo off
echo ========================================
echo Ejecutando Pruebas de UI con Selenium
echo ========================================
echo.

REM Compilar el proyecto
echo [1/2] Compilando proyecto...
call mvn clean compile test-compile
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Fallo en la compilacion
    exit /b 1
)

echo.
echo [2/2] Ejecutando pruebas de Selenium con TestNG...
call mvn test -DsuiteXmlFile=src/test/resources/testng.xml -Dtest=com.parabank.ui.**

echo.
echo ========================================
echo Ejecucion completada
echo ========================================
pause
