@echo off
echo 🌱 Iniciando EcoTransparencia...
echo.

echo 📦 Instalando dependencias...
call npm run install:all

echo.
echo 🗄️ Criando banco de dados...
echo Certifique-se de que o PostgreSQL esta rodando e crie um banco chamado 'ecotransparencia'
echo.

echo 🔄 Executando migracoes...
call npm run db:migrate

echo.
echo 🚀 Iniciando servidor de desenvolvimento...
call npm run dev

pause
