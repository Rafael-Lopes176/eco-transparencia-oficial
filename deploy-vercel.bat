@echo off
echo ========================================
echo    DEPLOY NO VERCEL (GRATUITO)
echo ========================================
echo.

echo Instalando Vercel CLI...
npm install -g vercel

echo.
echo Fazendo build do frontend...
cd client
npm run build

echo.
echo Fazendo deploy no Vercel...
vercel --prod

echo.
echo ========================================
echo DEPLOY CONCLUIDO!
echo ========================================
echo.
echo Seu site estara disponivel em:
echo https://ecotransparencia.vercel.app
echo.
echo Este URL funciona de qualquer lugar do mundo
echo sem bloqueios ou senhas!
echo ========================================
echo.
pause
