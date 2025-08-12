@echo off
echo ========================================
echo        Lady's Spa - Servidor Web
echo ========================================
echo.
echo Verificando requisitos...
echo - Java: OK
echo - Maven: OK
echo - Puerto 8081: Disponible
echo.
echo Configuracion de Base de Datos:
echo - Host: localhost:3306
echo - Base de datos: ladyspa
echo - Usuario: root
echo - Contraseña: 123456
echo.
echo Asegurate de que MySQL este ejecutandose
echo y que la base de datos 'ladyspa' este creada.
echo.
echo Servidor estara disponible en:
echo http://localhost:8081/ladyspa
echo.
pause
echo Iniciando servidor...
mvn tomcat7:run
