@echo off
echo ========================================
echo    INICIANDO SERVIDORES EXTERNOS
echo ========================================
echo.
echo Configurando para acesso externo...
echo.

echo Iniciando Backend na porta 5000...
start "Backend External" cmd /k "cd server && npm run dev"

echo Aguardando 3 segundos...
timeout /t 3 /nobreak > nul

echo Iniciando Frontend na porta 3000...
start "Frontend External" cmd /k "cd client && npm run dev"

echo.
echo ========================================
echo SERVIDORES INICIADOS COM ACESSO EXTERNO!
echo ========================================
echo.
echo Para descobrir seu IP na rede:
echo execute: get-ip.bat
echo.
echo Para acessar de outras maquinas:
echo Frontend: http://[SEU_IP]:3000
echo Backend:  http://[SEU_IP]:5000
echo.
echo IMPORTANTE: Verifique se o firewall permite
echo conexoes nas portas 3000 e 5000
echo ========================================
echo.
pause

