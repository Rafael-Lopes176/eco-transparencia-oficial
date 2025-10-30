# 🌱 EcoTransparência

Plataforma centralizada para consulta de autuações, embargos, trabalho escravo e empresas impedidas de contratar com a administração pública.

## 🎯 Sobre o Projeto

A EcoTransparência resolve o problema da fragmentação de dados públicos, oferecendo uma interface unificada para consultar informações de múltiplos órgãos governamentais:

- **IBAMA**: Autuações e embargos ambientais
- **ICMBio**: Autuações em unidades de conservação
- **MTE**: Trabalho escravo
- **CGU**: Empresas impedidas de contratar

## ✨ Funcionalidades

- 🔍 **Consulta Unificada**: Busca por CNPJ ou razão social
- 📊 **Estatísticas Detalhadas**: Gráficos e análises agregadas
- 📱 **Interface Responsiva**: Design moderno e intuitivo
- ⚡ **Dados em Tempo Real**: Atualização automática das fontes
- 📋 **Consulta Múltipla**: Análise de várias empresas simultaneamente

## 🛠️ Tecnologias Utilizadas

### Backend
- **Node.js** com Express
- **PostgreSQL** como banco de dados principal
- **Redis** para cache e sessões
- **Puppeteer** para web scraping
- **Node-cron** para tarefas agendadas

### Frontend
- **React 18** com TypeScript
- **Vite** como bundler
- **Tailwind CSS** para estilização
- **React Router** para navegação
- **React Query** para gerenciamento de estado

## 🚀 Instalação e Configuração

### Pré-requisitos
- Node.js 18+ 
- PostgreSQL 14+
- Redis (opcional)

### 1. Clone o repositório
```bash
git clone https://github.com/seu-usuario/ecotransparencia.git
cd ecotransparencia
```

### 2. Instale as dependências
```bash
npm run install:all
```

### 3. Configure o banco de dados
```bash
# Crie um banco PostgreSQL chamado 'ecotransparencia'
createdb ecotransparencia

# Configure as variáveis de ambiente
cp server/env.example server/.env
# Edite o arquivo .env com suas configurações
```

### 4. Execute as migrações
```bash
npm run db:migrate
```

### 5. Inicie o desenvolvimento
```bash
# Inicia backend e frontend simultaneamente
npm run dev

# Ou individualmente:
npm run server:dev  # Backend na porta 5000
npm run client:dev  # Frontend na porta 3000
```

## 📁 Estrutura do Projeto

```
ecotransparencia/
├── server/                 # Backend Node.js
│   ├── config/            # Configurações (DB, etc.)
│   ├── routes/            # Rotas da API
│   ├── scripts/           # Scripts de migração
│   └── index.js           # Servidor principal
├── client/                # Frontend React
│   ├── src/
│   │   ├── components/    # Componentes reutilizáveis
│   │   ├── pages/         # Páginas da aplicação
│   │   └── main.tsx       # Ponto de entrada
│   ├── public/            # Arquivos estáticos
│   └── package.json       # Dependências do frontend
└── package.json           # Dependências principais
```

## 🔧 Configuração das Variáveis de Ambiente

Crie um arquivo `.env` na pasta `server/`:

```env
# Servidor
NODE_ENV=development
PORT=5000
CLIENT_URL=http://localhost:3000

# Banco de Dados
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ecotransparencia
DB_USER=postgres
DB_PASSWORD=sua_senha

# Segurança
JWT_SECRET=sua_chave_secreta
SESSION_SECRET=sua_chave_sessao
```

## 📊 API Endpoints

### Consulta Unificada
- `GET /api/consulta/unificada` - Consulta por CNPJ ou razão social
- `POST /api/consulta/multiplas` - Consulta múltiplos CNPJs
- `GET /api/consulta/avancada` - Busca avançada com filtros

### Estatísticas
- `GET /api/estatisticas/gerais` - Estatísticas gerais do sistema
- `GET /api/estatisticas/por-orgao` - Estatísticas por órgão
- `GET /api/estatisticas/top-empresas` - Top empresas com mais infrações

### Órgãos Específicos
- `GET /api/ibama/autuacoes` - Autuações do IBAMA
- `GET /api/ibama/embargos` - Embargos do IBAMA
- `GET /api/icmbio/autuacoes` - Autuações do ICMBio
- `GET /api/trabalho-escravo` - Trabalho escravo (MTE)
- `GET /api/empresas-impedidas` - Empresas impedidas (CGU)

## 🚀 Deploy

### Frontend (Vercel)
```bash
cd client
npm run build
vercel --prod
```

### Backend (Railway/Heroku)
```bash
cd server
# Configure as variáveis de ambiente no painel
git push heroku main
```

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 📞 Suporte

- **Email**: suporte@ecotransparencia.com
- **Documentação**: [docs.ecotransparencia.com](https://docs.ecotransparencia.com)
- **Issues**: [GitHub Issues](https://github.com/seu-usuario/ecotransparencia/issues)

## 🙏 Agradecimentos

- IBAMA, ICMBio, MTE e CGU pelos dados públicos
- Comunidade open source pelas tecnologias utilizadas
- Contribuidores e usuários da plataforma

---

**EcoTransparência** - Promovendo transparência e facilitando o acesso à informação pública. 🌱✨
