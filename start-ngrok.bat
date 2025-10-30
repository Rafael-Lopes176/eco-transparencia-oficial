@echo off
echo ========================================
echo    INICIANDO COM NGROK (SEM SENHA)
echo ========================================
echo.

echo Iniciando Backend na porta 5000...
start "Backend Ngrok" cmd /k "cd server && npm run dev"

echo Aguardando 5 segundos para o backend inicializar...
timeout /t 5 /nobreak > nul

echo Iniciando Frontend na porta 3000...
start "Frontend Ngrok" cmd /k "cd client && npm run dev"

echo Aguardando 5 segundos para o frontend inicializar...
timeout /t 5 /nobreak > nul

echo.
echo ========================================
echo CRIANDO TUNEIS NGROK (SEM SENHA)...
echo ========================================
echo.

echo Criando tunel ngrok para o Frontend (porta 3000)...
start "Frontend Ngrok Tunnel" cmd /k "ngrok http 3000"

echo Aguardando 3 segundos...
timeout /t 3 /nobreak > nul

echo Criando tunel ngrok para o Backend (porta 5000)...
start "Backend Ngrok Tunnel" cmd /k "ngrok http 5000"

echo.
echo ========================================
echo SERVIDORES E TUNEIS NGROK INICIADOS!
echo ========================================
echo.
echo Os tunels ngrok foram criados e estao rodando.
echo Verifique as janelas do ngrok para ver os URLs publicos.
echo.
echo Exemplo de URLs que aparecerao:
echo Frontend: https://abc123.ngrok.io
echo Backend:  https://def456.ngrok.io
echo.
echo IMPORTANTE: 
echo - Os URLs aparecerao nas janelas do ngrok
echo - Nao precisa de senha para acessar
echo - Funcionam de qualquer lugar do mundo
echo ========================================
echo.
pause
