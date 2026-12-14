# ADR-002 — Mecanismo de autenticação, sessão e provedores futuros

**Status:** Aprovada
**Data:** 2026-12-14
**Pendências relacionadas:** PT-10

## Contexto

A Documentação Funcional 1.4 (§4.3) define login e senha próprios na primeira versão, com backend como autoridade e preparação para futura integração com Google e Microsoft sem reescrever as regras de negócio. A tecnologia concreta de token/sessão deve ser escolhida conforme as necessidades Web/Mobile (Especificação Técnica 2.0, §14.1).

## Decisão proposta (a validar)

- Autenticação própria por usuário/senha com hash seguro de senha (salt + parâmetros adequados; por exemplo, PBKDF2/bcrypt via biblioteca oficial suportada).
- Autorização RBAC por perfis e permissões configuráveis, verificada no backend.
- Mecanismo de sessão/token: **JWT (access token) + refresh token** para suportar Web (Angular) e Mobile (.NET MAUI) com renovação segura — alternativa: cookies httpOnly para Web e token para Mobile. A escolha definitiva será registrada após confirmação.
- Abstração de provedor de login (interface) para viabilizar Google/Microsoft futuramente, sem acoplar o domínio ao provedor.
- Tokens e credenciais nunca em logs; senhas nunca em texto puro; proteção dos endpoints autenticados.

## Consequências

- Tabelas de sessão/refresh token conforme o mecanismo escolhido.
- Endpoints `/api/v1/auth` (login, renovação, logout) compatíveis com Web e Mobile.
- A decisão final será registrada como ADR definitiva antes da Fase 1.

## Decisão

Aprovada em 2026-12-14: JWT (access token) + refresh token para Web e Mobile, login próprio com hash seguro de senha, RBAC no backend e abstração de provedor de login para futura integração Google/Microsoft.
