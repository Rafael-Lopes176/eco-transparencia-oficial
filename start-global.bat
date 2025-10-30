@echo off
echo ========================================
echo    INICIANDO SERVIDORES GLOBAIS
echo ========================================
echo.

echo Iniciando Backend na porta 5000...
start "Backend Global" cmd /k "cd server && npm run dev"

echo Aguardando 5 segundos para o backend inicializar...
timeout /t 5 /nobreak > nul

echo Iniciando Frontend na porta 3000...
start "Frontend Global" cmd /k "cd client && npm run dev"

echo Aguardando 5 segundos para o frontend inicializar...
timeout /t 5 /nobreak > nul

echo.
echo ========================================
echo CRIANDO TUNEIS GLOBAIS...
echo ========================================
echo.

echo Criando tunel global para o Frontend (porta 3000)...
start "Frontend Global Tunnel" cmd /k "lt --port 3000 --subdomain ecotransparencia-frontend"

echo Aguardando 3 segundos...
timeout /t 3 /nobreak > nul

echo Criando tunel global para o Backend (porta 5000)...
start "Backend Global Tunnel" cmd /k "lt --port 5000 --subdomain ecotransparencia-backend"

echo.
echo ========================================
echo SERVIDORES E TUNEIS GLOBAIS INICIADOS!
echo ========================================
echo.
echo URLs PUBLICOS GLOBAIS:
echo.
echo Frontend: https://ecotransparencia-frontend.loca.lt
echo Backend:  https://ecotransparencia-backend.loca.lt
echo.
echo Esses URLs podem ser acessados de qualquer lugar do mundo!
echo.
echo IMPORTANTE: 
echo - Os tunels podem demorar alguns segundos para ficarem ativos
echo - Se o subdomain estiver ocupado, o localtunnel criara um aleatorio
echo - Verifique as janelas dos tunels para ver os URLs corretos
echo ========================================
echo.
pause
