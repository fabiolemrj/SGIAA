# ADR-003 — Modelagem das qualificações do instrutor

**Status:** Aprovada
**Data:** 2026-12-14
**Pendências relacionadas:** nenhuma direta (decisão técnica)

## Contexto

A Documentação Funcional 1.4 (§5.2) exige múltiplos registros independentes de qualificações: formações, cursos, certificações, experiências e outras qualificações. A Especificação Técnica 2.0 (§9.2) permite consolidar tipos em estrutura polimórfica **ou** usar tabelas especializadas, desde que mantenha os requisitos e a clareza do domínio, registrando a decisão em ADR.

## Decisão proposta

Usar **tabelas especializadas**:

- `instrutor_formacao`
- `instrutor_curso`
- `instrutor_certificacao`
- `instrutor_experiencia`
- `instrutor_qualificacao` (outras qualificações)

Cada tabela mantém os campos aplicáveis à sua natureza (nome/título, instituição, carga horária, data de conclusão, descrição/observações), sempre com vínculo a `instrutor`.

**Justificativa:** clareza de domínio, validações específicas por tipo, consultas simples e sem sobrecarga de polimorfismo prematuro. Documentos comprobatórios ficam fora da v1 (estrutura evolui depois).

## Consequências

- Repositórios/mapeamentos por tipo; endpoints sob `/api/v1/instrutores/{id}/qualificacoes`.
- Possibilidade futura de evoluir para estrutura consolidada, se necessário, sem reformulação da API.

## Decisão

Aprovada em 2026-12-14: tabelas especializadas (`instrutor_formacao`, `instrutor_curso`, `instrutor_certificacao`, `instrutor_experiencia`, `instrutor_qualificacao`), cada uma com os campos aplicáveis à sua natureza e vínculo a `instrutor`. Documentos comprobatórios permanecem fora da v1.
