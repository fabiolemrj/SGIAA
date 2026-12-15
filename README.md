<p align="center">
  <img src="assets/branding/logo-512.png" alt="SGIAA" width="160">
</p>

# SGIAA — Sistema de Gestão de Instrutores e Agenda Acadêmica

Sistema para administrar instrutores, qualificações, cursos, módulos, disciplinas, turmas, períodos letivos, ambientes e agenda acadêmica.

## Documentação

- **Funcional (fonte de verdade das regras de negócio):** `docs/functional/documentacao-funcional-1.4.md`
- **Técnica (arquitetura e diretrizes):** `docs/techinical/especificacao-tecnica-2.0.md`
- **Plano de implementação:** `docs/plan/plano-implementacao.md`
- **Arquitetura:** `docs/architecture/arquitetura.md`
- **Contrato da API:** `docs/api/contrato-api.md`
- **Modelo de dados:** `docs/database/modelo-dados.md`
- **Regras de negócio consolidadas:** `docs/business-rules/regras-negocio.md`
- **Implantação e ambientes:** `docs/deployment/implantacao.md`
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
- Docker e Docker Compose (para o banco)
- Node.js 24 LTS e Angular CLI (necessários a partir da fase 6)

## Build e testes

```powershell
dotnet build
dotnet test
```

## Banco local

```powershell
cp .env.example .env   # ajustar credenciais locais
docker compose up -d mysql
```

## Convenções

- Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `build:`, `ci:`, `chore:`).
- Clean Architecture: dependências apontam para o núcleo (Domain).
- Regras de negócio somente no backend.
