@echo off
echo Iniciando servidores EcoTransparencia...
echo.

echo Iniciando backend na porta 5000...
start "Backend Server" cmd /k "cd server && npm run dev"

echo Aguardando 5 segundos...
timeout /t 5 /nobreak > nul

echo Iniciando frontend na porta 3000...
start "Frontend Server" cmd /k "cd client && npm run dev"

echo.
echo Servidores iniciados!
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Pressione qualquer tecla para fechar esta janela...
pause > nul
