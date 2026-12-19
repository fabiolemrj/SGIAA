<p align="center">
  <img src="assets/branding/logo-512.png" alt="SGIAA" width="160">
</p>

# SGIAA — Sistema de Gestão de Instrutores e Agenda Acadêmica

Sistema para administrar instrutores, qualificações, cursos, módulos, disciplinas, turmas (incluindo ocorrências), períodos letivos, ambientes, agenda acadêmica e comunicação manual por e-mail.

> **Repositórios separados:** o desenvolvimento dos componentes continua nos repositórios próprios:
> - Backend: <https://github.com/fabiolemrj/sgiaa-api>
> - Frontend Web: <https://github.com/fabiolemrj/sgiaa-web>
> - Mobile: <https://github.com/fabiolemrj/sgiaa-mobile>
>
> Este repositório é mantido como versão de referência (monolito legado), com a documentação e o manual do usuário.

## Documentação

- **Funcional (fonte de verdade das regras de negócio):** `docs/functional/documentacao-funcional-1.4.md`
- **Técnica (arquitetura e diretrizes):** `docs/techinical/especificacao-tecnica-2.0.md`
- **Plano de implementação:** `docs/plan/plano-implementacao.md`
- **Arquitetura:** `docs/architecture/arquitetura.md`
- **Contrato da API:** `docs/api/contrato-api.md`
- **Modelo de dados:** `docs/database/modelo-dados.md`
- **Regras de negócio consolidadas:** `docs/business-rules/regras-negocio.md`
- **Implantação e ambientes:** `docs/deployment/implantacao.md`
- **Mobile (.NET MAUI):** `docs/mobile/documentacao-mobile.md`
- **Manual do Usuário (Web e Mobile):** `docs/manual/README.md` (índice em `docs/manual/sumario.md`, publicado conforme `docs/manual/publicacao.md`)
- **ADRs:** `docs/adr/`

## Stack

| Camada | Tecnologia |
|---|---|
| Backend | .NET 10 (LTS) Web API |
| Persistência | Entity Framework Core 10 + MySql.EntityFrameworkCore 10.0.12 |
| Frontend Web | Angular (fase 6) |
| Mobile | .NET MAUI (fase 6) |
| Banco | MySQL 8.4 (LTS) |
| Orquestração | Docker / Docker Compose |
| CI/CD | GitHub Actions |

## Estrutura

```text
src/backend/
├── SGIAA.Domain/          # Entidades, VOs, enums, regras de domínio
├── SGIAA.Application/     # Casos de uso, DTOs, contratos, validações
├── SGIAA.Infrastructure/  # EF Core, MySQL, repositórios, integrações
└── SGIAA.Api/             # Controllers, autenticação, middlewares
```

## Requisitos

- .NET SDK 10.0.405 (fixado em `global.json`)
- Docker e Docker Compose (para o banco ou stack completa)
- Node.js 24 LTS e Angular CLI (necessários a partir da fase 6)

## Build e testes

```powershell
dotnet build
dotnet test
```

Frontend:

```powershell
cd src/web/sgiaa-web
npm ci
npm run lint
npm run build
npm test -- --watch=false --browsers=ChromeHeadless
```

Mobile (.NET MAUI — Fase 6; escopo: tela inicial, agenda, programações/encontros, reorganização, consultas com filtros e Sobre pelo menu lateral).
O Mobile possui solution própria em `src/mobile/SGIAA.Mobile.sln`, separada da `SGIAA.sln`
(backend + testes), para não acoplar o build multi-plataforma MAUI ao build do backend.
O app usa o logo do Web (`assets/branding/logo-512.png`) como ícone e splash, e a tela
**Início** apresenta saudação ao usuário e atalhos para Agenda, Programações, Instrutores e
Turmas; a tela **Sobre** e o encerramento de sessão ficam no menu lateral. As telas de
Instrutores, Programações e Turmas possuem filtros próprios:

```powershell
dotnet workload install maui-windows
dotnet build src/mobile/SGIAA.Mobile.sln -f net10.0-windows10.0.19041.0
dotnet build src/mobile/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Debug
dotnet publish src/mobile/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Release
```

A URL da API no Mobile é configurada em `src/mobile/SGIAA.Mobile/Services/ApiConfig.cs`
(emulador Android usa `10.0.2.2`; Windows/iOS simulado usa `localhost`). Detalhes de telas,
identidade visual e build em `docs/mobile/documentacao-mobile.md`. Alvos de distribuição
e pipeline MAUI dependem da decisão PT-08.

## Banco local

```powershell
cp .env.example .env   # ajustar credenciais locais
docker compose up -d mysql
```

## Stack completa com Docker Compose

```powershell
cp .env.example .env   # ajustar credenciais locais
docker compose up --build -d
```

- Web: `http://localhost:8080` (o Nginx encaminha `/api/` para a API)
- API: `http://localhost:5116` (Swagger em `http://localhost:5116/swagger` em Development)
- Health checks: `http://localhost:5116/health` e `http://localhost:8080/health`
- MySQL: publicado somente em `127.0.0.1:${MYSQL_PORT:-3306}`, com volume persistente `mysql-data`

Em `Development`, a API aplica migrations e executa o seed inicial. Para produção, definir
`ASPNETCORE_ENVIRONMENT=Production` e aplicar migrations por estratégia controlada.

### Dados de exemplo

Com o banco e a API em execução, o script `deploy/scripts/seed-demo.ps1` cria dados de
demonstração em todas as tabelas (curso, módulos, disciplinas, instrutores e currículos,
disponibilidades, aptidões, ambientes/recursos, turma, período letivo, feriado, programações
com encontros gerados, usuários/perfis/permissões e tentativa de e-mail). É idempotente por
nome/código e autentica com um usuário administrador:

```powershell
.\deploy\scripts\seed-demo.ps1 -Email admin@sgiaa.local -Senha trocar_em_ambiente_real
```

O envio manual de e-mails usa as variáveis `SMTP__*`. Sem SMTP configurado, a tentativa é
registrada como falha no histórico e pode ser reenviada após o ajuste da configuração.

## Deploy

O deploy automatizado publica as imagens no GHCR e atualiza um Docker host via SSH com aprovação
por GitHub Environment (`homologacao`/`producao`). Consulte os secrets e pré-requisitos em
`docs/deployment/implantacao.md` (§8) e acione por **Actions → deploy → Run workflow**.

Para implantação no Render via Blueprint, consulte `docs/deployment/render.md`. Para criação
manual dos serviços no painel do Render (GitHub + Dockerfile por projeto), consulte
`docs/deployment/render-manual.md`.

## Convenções

- Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `build:`, `ci:`, `chore:`).
- Clean Architecture: dependências apontam para o núcleo (Domain).
- Regras de negócio somente no backend.
