@echo off
echo ========================================
echo    INICIANDO SERVIDORES PUBLICOS
echo ========================================
echo.

echo Iniciando Backend na porta 5000...
start "Backend Public" cmd /k "cd server && npm run dev"

echo Aguardando 5 segundos para o backend inicializar...
timeout /t 5 /nobreak > nul

echo Iniciando Frontend na porta 3000...
start "Frontend Public" cmd /k "cd client && npm run dev"

echo Aguardando 5 segundos para o frontend inicializar...
timeout /t 5 /nobreak > nul

echo.
echo ========================================
echo CRIANDO TUNEIS PUBLICOS...
echo ========================================
echo.

echo Criando tunel para o Frontend (porta 3000)...
start "Frontend Tunnel" cmd /k "ngrok http 3000"

echo Aguardando 3 segundos...
timeout /t 3 /nobreak > nul

echo Criando tunel para o Backend (porta 5000)...
start "Backend Tunnel" cmd /k "ngrok http 5000"

echo.
echo ========================================
echo SERVIDORES E TUNEIS INICIADOS!
echo ========================================
echo.
echo Os tunels ngrok foram criados e estao rodando.
echo Verifique as janelas do ngrok para ver os URLs publicos.
echo.
echo Exemplo de URLs que aparecerao:
echo Frontend: https://abc123.ngrok.io
echo Backend:  https://def456.ngrok.io
echo.
echo Esses URLs podem ser acessados de qualquer lugar do mundo!
echo ========================================
echo.
pause
