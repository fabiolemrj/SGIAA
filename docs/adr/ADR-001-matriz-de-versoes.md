# ADR-001 — Matriz de versões da stack

**Status:** Aprovada
**Data:** 2026-12-14
**Pendências relacionadas:** PT-01, PF-06

## Contexto

A Especificação Técnica 2.0 (§3.2) exige versões estáveis, oficialmente suportadas, LTS quando adequado, sem Preview/Beta/RC e com compatibilidade verificada entre si. A matriz numérica definitiva é pendência formal e não pode ser fixada por suposição.

## Decisão proposta (a validar)

| Componente | Versão proposta | Justificativa |
|---|---|---|
| .NET SDK | 10 (LTS) | LTS atual |
| ASP.NET Core | 10 | Incluído no SDK |
| Entity Framework Core | 10 | Incluído no SDK |
| MySql.EntityFrameworkCore (Oracle) | 10.0.12 | Provedor oficial, compatível com EF Core 10 (ver emenda) |
| Angular | Última estável (20.x/21.x) | Confirmar vigente |
| Node.js | 24 (LTS) | LTS ativo |
| .NET MAUI | 10 | Alinhado ao SDK |
| MySQL | 8.4 (LTS) | Série LTS da 8.x |
| Docker / Compose | Estável atual | Imagens oficiais |

## Consequências

- As versões finais serão fixadas em `global.json` (SDK .NET), `Directory.Packages.props`/`*.csproj`, `package.json`, `docker-compose.yml` e documentação.
- Nenhum scaffolding ocorre antes da aprovação desta ADR.

## Decisão

Aprovada em 2026-12-14: .NET 10 (LTS), ASP.NET Core 10, EF Core 10, Angular última estável, Node.js 24 (LTS), .NET MAUI 10, MySQL 8.4 (LTS), Docker/Compose estável atual. O SDK .NET 10.0.405 foi instalado e fixado via `global.json`. Angular/Node/MAUI serão configurados nas fases correspondentes (6/7) com a versão estável vigente.

## Emenda 1 — Provedor MySQL (aprovada em 2026-12-14)

**Contexto:** `Pomelo.EntityFrameworkCore.MySql` não possui release compatível com EF Core 10 (última estável é 9.0.0, para EF Core 9). EF Core 9 está em fim de suporte e o Pomelo 9.0.0 puxa `MySqlConnector 2.4.0`, com vulnerabilidade conhecida (NU1902).

**Decisão:** adotar o provedor oficial **`MySql.EntityFrameworkCore` 10.0.12** (Oracle), compatível com EF Core 10. EF Core e `Microsoft.EntityFrameworkCore.Design` fixados em 10.0.16. A dependência transitiva `Microsoft.Bcl.Cryptography 10.0.2` (vulnerável, GHSA-jhxf-6qff-p2jg) foi sobreposta pela referência direta à versão 10.0.16.
