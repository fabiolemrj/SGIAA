# ADR-006 — Período insuficiente para a carga horária

**Status:** Bloqueada — aguarda decisão funcional
**Data:** 2026-12-14
**Pendências relacionadas:** PF-02, PT-03

## Contexto

A Documentação Funcional 1.4 (§14.6) deixa em aberto o comportamento quando o período informado não for suficiente para completar a carga horária.

## Decisão

Não decidir por suposição.

## Orientação de implementação

- O gerador deve detectar a insuficiência e apresentá-la explicitamente na prévia.
- **Não** truncar carga horária.
- **Não** reduzir encontros.
- **Não** estender o período automaticamente.
- A confirmação desse comportamento depende de decisão formal.

## Decisão

Aguardando decisão formal do responsável.
