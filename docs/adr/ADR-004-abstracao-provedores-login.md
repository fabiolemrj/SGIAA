# ADR-004 — Abstração de provedores de login externos

**Status:** Aprovada
**Data:** 2026-12-14
**Pendências relacionadas:** PT-10 (parcial)

## Contexto

A Documentação Funcional 1.4 (§4.3) exige que o modelo permita futura integração com Google e Microsoft sem reescrever as regras de negócio. O método inicial é login e senha próprios.

## Decisão proposta

- Definir contrato de provedor de autenticação (`IExternalLoginProvider` ou equivalente) na Application/Domain.
- O fluxo de negócio (autorização, perfis, permissões, auditoria) permanece independente do provedor.
- Implementação inicial apenas do provedor local (usuário/senha com hash seguro).
- Google/Microsoft entram depois como implementações do mesmo contrato, sem alterar as regras de domínio.

## Consequências

- Contrato isolado e testável; nenhum acoplamento de domínio a OIDC/SAML específico.
- Tabela `usuario` com campo opcional de identificador externo/provedor, preparado mas não operacional na v1.

## Decisão

Aprovada em 2026-12-14: contrato `IExternalLoginProvider` na Application/Domain; implementação inicial apenas do provedor local (usuário/senha com hash seguro); Google/Microsoft entram depois como implementações do mesmo contrato, sem alterar regras de domínio. Tabela `usuario` preparada com campo opcional de identificador externo/provedor.
