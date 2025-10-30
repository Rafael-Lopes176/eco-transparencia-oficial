#!/bin/bash

echo "🌱 Iniciando EcoTransparencia..."
echo

echo "📦 Instalando dependencias..."
npm run install:all

echo
echo "🗄️ Criando banco de dados..."
echo "Certifique-se de que o PostgreSQL esta rodando e crie um banco chamado 'ecotransparencia'"
echo

echo "🔄 Executando migracoes..."
npm run db:migrate

echo
echo "🚀 Iniciando servidor de desenvolvimento..."
npm run dev
