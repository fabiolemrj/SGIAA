# Modelo de Dados — SGIAA

**Versão:** 1.0
**Base:** Especificação Técnica 2.0 (§9, §20), Documentação Funcional 1.4
**Status:** Referência conceitual. O modelo físico definitivo, migrations, índices e restrições serão produzidos e versionados na implementação.

---

## 1. Convenções

- MySQL como banco relacional central (8.4 LTS).
- `snake_case` para tabelas e colunas.
- Chaves primárias e estrangeiras padronizadas.
- Índices definidos a partir de consultas e regras de integridade.
- Preferir inativação a exclusão física quando houver histórico/referência operacional.
- Nunca armazenar segredos, senhas ou tokens em tabelas de auditoria.
- Política de exclusão/retensão: pendente (PT-07) — registrar proposta e submeter à decisão.

---

## 2. Entidades conceituais por domínio

### 2.1 Identidade e autorização
`usuario`, `perfil`, `permissao`, `usuario_perfil`, `perfil_permissao` (ou associação equivalente), `usuario_permissao` (se permissões individuais), entidades de sessão/refresh token (ADR-002).

Regras: senhas somente hash seguro; tokens/credenciais fora de logs; permissões verificadas no backend; extensão futura para provedores externos sem acoplar domínio ao provedor.

### 2.2 Instrutores
`instrutor`, `instrutor_formacao`, `instrutor_curso`, `instrutor_certificacao`, `instrutor_experiencia`, `instrutor_qualificacao`, `instrutor_disponibilidade`, `instrutor_disciplina_aptidao`.

- Múltiplos registros de qualificação independentes (inclusão/edição/consulta).
- Aptidão com vínculo explícito instrutor × disciplina e status `Pendente`/`Apto`/`Não apto`.
- **Não derivar aptidão automaticamente da formação.**
- Ver ADR-003 para a decisão de modelagem das qualificações.

### 2.3 Estrutura acadêmica
`curso`, `modulo`, `disciplina`, `disciplina_sequencia` (ou atributo/associação equivalente).

- Curso possui módulos; módulo pertence a curso e possui disciplinas; disciplina pertence a módulo.
- Sequência acadêmica opcional, sem obrigar todas as disciplinas a participar.

### 2.4 Ambientes
`ambiente`, `ambiente_recurso`, `recurso`.

- Capacidade máxima numérica, validada contra a quantidade de alunos da turma quando o ambiente for informado.

### 2.5 Turmas e períodos
`turma`, `turma_ocorrencia`, `periodo_letivo` (opcional), associação turma × período.

- Turma armazena quantidade de alunos (sem cadastro individual na v1).
- Funcionamento da agenda não depende de períodos cadastrados.
- `turma_ocorrencia`: sublista 1:N de ocorrências da turma, com `turma_id` (FK obrigatória, `ON DELETE CASCADE`), `tipo` (`1..5`), `data_ocorrencia` (`date`), `descricao` (`varchar(2000)`), `pontuacao` (inteiro opcional, 0–10) e `instrutor_id` (FK opcional, `ON DELETE SET NULL`). Índice `(turma_id, data_ocorrencia, id)` para a listagem ordenada; índice em `instrutor_id`.
- Tipos de ocorrência: Problema (1), Deficiência (2), Caso de sucesso (3), Observação de participante (4) e Pontuação do instrutor (5).
- Migração `Fase9TurmaOcorrencias` cria a tabela e os índices.

### 2.6 Agenda
`programacao`, `programacao_disciplina` (ou estrutura equivalente), `encontro`, `encontro_historico`, `feriado_recesso`, `reorganizacao_calendario` (ou registro de operação equivalente).

Distinguir:
- A programação/planejamento.
- Cada encontro individual.
- A situação de execução de cada encontro.
- O histórico de alterações.
- Os recursos efetivamente associados a cada encontro.

Uma disciplina em turmas diferentes gera programações independentes.

**Colunas e controles implementados:**

- `programacao.versao` (`int`): token de concorrência otimista; incrementado a cada alteração da programação (atualização, reorganização) e verificado no `UPDATE` — alterações simultâneas resultam em `409 Conflito`.
- `encontro.fixo` (`tinyint(1)`/booleano): encontro remanejado manualmente; permanece na data escolhida e não é recalculado pela reorganização; sua data não é reutilizada no recálculo.
- `encontro` com situação **Cancelada** e `encontro_historico` são preservados pela reorganização; apenas encontros futuros não realizados, não cancelados e não fixos são repositionados.
- `idempotencia_requisicao` (`id`, `chave` varchar(100), `endpoint` varchar(200), `criado_em_utc`; índice único `(endpoint, chave)`): controle de `Idempotency-Key` das operações de reorganização, cancelamento e remanejamento de encontro.
- Migrations `Fase10ReorganizacaoCadeia` (`programacao.versao` e `idempotencia_requisicao`) e `Fase11EncontroFixo` (`encontro.fixo`).

### 2.7 E-mail e auditoria
`email_envio`, `email_envio_tentativa` (se separar solicitação de tentativas), `auditoria_evento`.

- Implementação atual: `email_envio` registra uma linha imutável por tentativa (inclusive falhas), com instrutor, programação/disciplina, usuário responsável, endereço, assunto, conteúdo, resultado e detalhe da falha; `programacao_id`, `disciplina_id` e `usuario_responsavel_id` são anuláveis com `ON DELETE SET NULL` para preservar o histórico.
- Histórico de tentativa não pode ser sobrescrito por reenvio.
- Auditoria: ator, data/hora, módulo, operação, identificador do registro, valores anteriores/novos, resultado e origem Web/Mobile.

---

## 3. Integridade e histórico

- Chaves estrangeiras e restrições de integridade definidas.
- Transações em operações que alterem múltiplos registros.
- Índices para consultas da agenda por: período, instrutor, turma, disciplina, ambiente.
- Entidades de domínio não dependem do EF Core; mapeamentos na Infrastructure.
- Evitar lazy loading implícito e N+1; projetar consultas para DTOs quando adequado.
- Concorrência otimista (ou equivalente) nas operações em que alterações simultâneas possam invalidar prévias.

---

## 4. Operações atômicas (transações)

- Confirmação da geração de programação.
- Recálculo de encontros após mudança de carga horária.
- Reorganização de calendário (em cadeia: programação e disciplinas subsequentes da turma).
- Cancelamento de encontro com reorganização da cadeia (mesma transação).
- Remanejamento manual de encontro com reorganização da cadeia (mesma transação).
- Alteração em lote de encontros futuros.

Em falha de validação obrigatória, rollback integral (nenhuma parte permanece aplicada).

Implementação: `IUnitOfWork`/`UnitOfWork` abre a transação (`BeginTransactionAsync`/`CommitAsync`/`RollbackAsync`) e todas as gravações (encontros, período/versão das programações e evento de auditoria) participam dela; o `SaveChanges` do lote de encontros também é atômico por si só.

---

## 5. Migrations

- Migrations versionadas (EF Core, provedor `MySql.EntityFrameworkCore`).
- Não executar migrations automaticamente em produção sem estratégia controlada.
- Estratégia de backup/restauração por ambiente (ver docs/deployment).
