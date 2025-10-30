@echo off
echo ========================================
echo    DEPLOY NO NETLIFY (GRATUITO)
echo ========================================
echo.

echo Instalando Netlify CLI...
npm install -g netlify-cli

echo.
echo Fazendo build do frontend...
cd client
npm run build

echo.
echo Fazendo deploy no Netlify...
netlify deploy --prod --dir=dist

echo.
echo ========================================
echo DEPLOY CONCLUIDO!
echo ========================================
echo.
echo Seu site estara disponivel em:
echo https://ecotransparencia.netlify.app
echo.
echo Este URL funciona de qualquer lugar do mundo
echo sem bloqueios ou senhas!
echo ========================================
echo.
pause
