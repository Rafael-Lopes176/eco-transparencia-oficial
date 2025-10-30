@echo off
echo ========================================
echo    INICIANDO SITE SIMPLES E PUBLICO
echo ========================================
echo.

echo Iniciando Backend na porta 5000...
start "Backend Simple" cmd /k "cd server && npm run dev"

echo Aguardando 3 segundos...
timeout /t 3 /nobreak > nul

echo Iniciando Frontend na porta 3000...
start "Frontend Simple" cmd /k "cd client && npm run dev"

echo.
echo ========================================
echo SITE INICIADO COM SUCESSO!
echo ========================================
echo.
echo URLs para acesso:
echo.
echo LOCAL (sua maquina):
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:5000
echo.
echo REDE LOCAL (outras maquinas na mesma rede):
echo Frontend: http://10.62.205.27:3000
echo Backend:  http://10.62.205.27:5000
echo.
echo Para acesso externo, use um dos seguintes:
echo 1. ngrok: ngrok http 3000
echo 2. localtunnel: lt --port 3000
echo 3. Deploy no Vercel/Netlify
echo ========================================
echo.
pause
