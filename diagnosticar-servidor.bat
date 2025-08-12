@echo off
echo ========================================
echo   Diagnostico de Servidor - Lady's Spa
echo ========================================
echo.
echo Verificando estado del servidor...
echo.

echo 1. Verificando si el puerto 8081 esta en uso:
netstat -ano | findstr :8081
if %ERRORLEVEL% == 0 (
    echo    ✅ Puerto 8081 esta en uso
) else (
    echo    ❌ Puerto 8081 NO esta en uso
    echo    🔧 Necesitas iniciar el servidor con: mvn tomcat7:run
)

echo.
echo 2. Verificando procesos de Java:
tasklist | findstr java.exe
if %ERRORLEVEL% == 0 (
    echo    ✅ Procesos de Java encontrados
) else (
    echo    ❌ No hay procesos de Java ejecutandose
)

echo.
echo 3. URLs para probar:
echo    📍 Pagina principal: http://localhost:8081/ladyspa/jsp/index.jsp
echo    📍 Login: http://localhost:8081/ladyspa/jsp/login.jsp
echo    📍 Registro: http://localhost:8081/ladyspa/jsp/registro.jsp
echo    📍 Servicios: http://localhost:8081/ladyspa/jsp/servicios.jsp
echo    📍 Agendar: http://localhost:8081/ladyspa/jsp/agendar.jsp

echo.
echo 4. Para reiniciar el servidor:
echo    - Presiona Ctrl+C en la ventana del servidor
echo    - Ejecuta: mvn tomcat7:run
echo.

echo 5. Si localhost no funciona, prueba tambien:
echo    📍 http://127.0.0.1:8081/ladyspa/jsp/index.jsp

pause
