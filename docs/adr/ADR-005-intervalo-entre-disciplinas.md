# ADR-005 — Unidade do intervalo entre disciplinas

**Status:** Bloqueada — aguarda decisão funcional
**Data:** 2026-12-14
**Pendências relacionadas:** PF-01, PT-02

## Contexto

A Documentação Funcional 1.4 (§14.5) define que o intervalo entre disciplinas é opcional e não integra a carga horária, mas a unidade (dias corridos ou dias selecionados de aula) está pendente.

## Decisão

Não decidir por suposição.

## Orientação de implementação

- Isolar a regra de intervalo em componente configurável (`AcademicIntervalPolicy` ou equivalente).
- O gerador de calendário consome esse componente, permitindo trocar a unidade sem reescrever o gerador.
- Até a decisão, o componente deve sinalizar a pendência e não assumir unidade.

## Decisão

Aguardando decisão formal do responsável.
