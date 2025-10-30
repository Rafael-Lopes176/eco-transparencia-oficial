@echo off
echo ========================================
echo    IP DA SUA MAQUINA NA REDE LOCAL
echo ========================================
echo.

echo Procurando IPs disponiveis...
echo.

ipconfig | findstr "IPv4"

echo.
echo ========================================
echo Para acessar de outras maquinas:
echo.
echo Frontend: http://[SEU_IP]:3000
echo Backend:  http://[SEU_IP]:5000
echo.
echo Exemplo: http://192.168.1.100:3000
echo ========================================
echo.
pause
