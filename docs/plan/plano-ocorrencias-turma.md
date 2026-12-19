# Plano — Ocorrências da turma (sublista vinculada)

**Versão:** 1.0 (implementado)
**Data:** 2026-12-19
**Status:** Implementado em 2026-12-19 — decisões registradas na seção 12.
**Relacionado:** [`docs/functional/documentacao-funcional-1.4.md`](../functional/documentacao-funcional-1.4.md) §11, [`docs/database/modelo-dados.md`](../database/modelo-dados.md) §2.5, [`docs/api/contrato-api.md`](../api/contrato-api.md), [`docs/manual/web/turmas.md`](../manual/web/turmas.md), [`plano-implementacao.md`](./plano-implementacao.md).

Este documento registrou o planejamento da criação de uma **sublista de ocorrências vinculada à turma** no cadastro de turmas do Frontend Web, cobrindo modelo de dados, API, backend, Web, permissões, auditoria, testes e documentação. A implementação foi concluída em 2026-12-19 conforme as decisões da seção 12.

---

## 1. Objetivo

Permitir registrar e consultar, dentro do contexto de uma turma, as ocorrências observadas durante o período da turma, formando uma lista filha (1:N) vinculada ao registro de turma.

Exemplos de tipos de ocorrência:

- **Problema**
- **Deficiência**
- **Caso de sucesso**
- **Observação de participante**
- **Pontuação do instrutor**

A sublista deve:

- estar sempre vinculada a uma turma existente;
- preservar o histórico de ocorrências registradas;
- ser consultável por usuários autenticados;
- permitir inclusão, edição e remoção somente a perfis com permissão de escrita (`REGISTROS_GERENCIAR`);
- ser registrada na auditoria;
- estar preparada para evolução futura (novos tipos, filtros e exibição no Mobile).

### 1.1 Fora do escopo da primeira entrega

- Cadastro individual de participantes/alunos (continua fora da v1 conforme §11.2).
- Exibição de ocorrências no Mobile (o Mobile permanece com a consulta atual de turmas; a leitura pode ser adicionada em evolução posterior usando o mesmo endpoint `GET`).
- Tipos de ocorrência configuráveis pelo administrador (na primeira entrega serão um enum fechado; uma tabela de tipos pode substituir o enum no futuro sem quebrar o conceito).
- Anexos de arquivos, fotos ou documentos comprobatórios (fora do escopo até decisão específica).

---

## 2. Premissas e decisões propostas

| Tema | Decisão proposta | Observação |
|---|---|---|
| Relacionamento | `turma` 1:N `turma_ocorrencia` | Ocorrência não existe sem turma; FK obrigatória. |
| Tipos | Enum `TipoOcorrenciaTurma` com os cinco tipos citados | Permite rótulos e validações específicas por tipo; evita CRUD de categorias na v1. |
| Pontuação | Campo numérico opcional na ocorrência do tipo `PontuacaoInstrutor` | Faixa e escala a confirmar (seção 12). Proposta inicial: inteiro de 0 a 10. |
| Instrutor | Campo opcional `instrutor_id` para associar a ocorrência a um instrutor | Recomendado para `PontuacaoInstrutor`; validar existência quando informado. Confirmar se obrigatório apenas nesse tipo. |
| Data da ocorrência | `data_ocorrencia` obrigatória; proposta de validação dentro de `[DataInicio, DataFim]` da turma | Confirmar se exceções fora do período devem ser permitidas. |
| Descrição | Obrigatória, texto livre em até 2.000 caracteres | Para `PontuacaoInstrutor`, confirmar se a descrição continua obrigatória ou se passa a ser complementar. |
| Ordenação | Mais recentes primeiro (`data_ocorrencia DESC`, `id DESC`) | Consistente com a leitura de histórico. |
| Remoção | Remoção física com confirmação e registro de auditoria | Segue o padrão das sublistas de qualificações/currículo; alternativa de inativação fica condicionada à decisão de retenção (PT-07). |
| Permissão de leitura | Qualquer usuário autenticado (inclui perfil Consulta) | A consulta não expõe dados sensíveis além do que for digitado na descrição. |
| Permissão de escrita | `REGISTROS_GERENCIAR` | Mesma permissão do cadastro de turmas; Consulta não cria, edita nem remove ocorrências. |
| Local na interface | Página de **Detalhes da turma** com seção/aba **Ocorrências** | O diálogo atual de cadastro é pequeno para uma sublista; alternativa mínima seria abrir um diálogo a partir da lista (ver seção 6). |

---

## 3. Modelo de dados

### 3.1 Tabela proposta

**`turma_ocorrencia`**

| Coluna | Tipo | Obrigatório | Regra |
|---|---|---|---|
| `id` | `int` | Sim | PK autoincremento. |
| `turma_id` | `int` | Sim | FK para `turma(id)`; `ON DELETE CASCADE`. |
| `tipo` | `int` | Sim | Enum `TipoOcorrenciaTurma` (`1..5`). |
| `data_ocorrencia` | `date` | Sim | Data em que a ocorrência foi observada. |
| `descricao` | `varchar(2000)` | Sim | Texto livre; não vazio. |
| `pontuacao` | `int` | Não | Obrigatória somente para `PontuacaoInstrutor`; ver regra da seção 4. |
| `instrutor_id` | `int` | Não | FK para `instrutor(id)`; `ON DELETE SET NULL`; opcional conforme decisão da seção 12. |

Índices propostos:

- `(turma_id, data_ocorrencia, id)` para listagem/ordenação da sublista;
- índice em `instrutor_id` se o vínculo opcional for aprovado.

### 3.2 Domínio

- Nova entidade `TurmaOcorrencia` em `src/SGIAA.Domain/Turmas/TurmaOcorrencia.cs`, herdando de `BaseEntity`.
- Novo enum `TipoOcorrenciaTurma` em `src/SGIAA.Domain/Enums/TipoOcorrenciaTurma.cs`:

```text
Problema = 1
Deficiencia = 2
CasoSucesso = 3
ObservacaoParticipante = 4
PontuacaoInstrutor = 5
```

- A entidade deve validar no construtor e na atualização:
  - turma informada;
  - descrição não vazia e limitada a 2.000 caracteres;
  - tipo válido;
  - pontuação dentro da faixa definida e consistente com o tipo;
  - data da ocorrência dentro do período da turma (se aprovado).
- A classe `Turma` pode expor a navegação `ICollection<TurmaOcorrencia> Ocorrencias` (opcional para consultas), sem alterar o contrato atual de `TurmaResponse` além dos campos opcionais que forem aprovados.
- Mapeamento no `SgiaaDbContext` seguindo o padrão de `perfil`/`perfil_permissao` e das sublistas de instrutor.
- Nova migration após `20261219120000_RegistrosGerenciarPermissao` (nome sugerido: `Fase9TurmaOcorrencias`).
- Se a decisão for exibir contagem na lista de turmas, avaliar incluir `QuantidadeOcorrencias` em `TurmaResponse` com consulta agregada (evitar N+1).

---

## 4. Regras de negócio e validações

1. A turma deve existir; caso contrário, retornar `404` (`Turma` não encontrada).
2. A ocorrência deve existir e pertencer à turma informada na URL; caso contrário, `404`.
3. `tipo` deve ser um valor válido do enum.
4. `data_ocorrencia` é obrigatória; proposta: deve estar entre `DataInicio` e `DataFim` da turma.
5. `descricao` é obrigatória, não pode ser apenas espaços e tem limite de 2.000 caracteres.
6. `pontuacao`:
   - para `PontuacaoInstrutor`: obrigatória, inteiro entre 0 e 10 (faixa a confirmar);
   - para os demais tipos: deve ser nula (ou ignorada, conforme decisão de contrato).
7. `instrutor_id`:
   - quando informado, deve existir e estar cadastrado;
   - para `PontuacaoInstrutor`, avaliar tornar obrigatório (seção 12);
   - para os demais tipos, permitir ou bloquear (recomendação: opcional para contextualizar problemas/casos de sucesso).
8. A ocorrência pode ser registrada em turma ativa ou concluída; confirmar comportamento para turma cancelada.
9. Uma ocorrência não altera a situação da turma nem gera encontros na agenda.
10. Remoção exige confirmação explícita na interface e é registrada na auditoria.

---

## 5. API

### 5.1 Endpoints propostos

Prefixo: `/api/v1/turmas/{turmaId:int}/ocorrencias` (segue o padrão de sublistas como `/api/v1/instrutores/{instrutorId}/qualificacoes`).

| Método | Rota | Permissão | Descrição |
|---|---|---|---|
| `GET` | `/api/v1/turmas/{turmaId}/ocorrencias` | `[Authorize]` | Lista ocorrências da turma (mais recentes primeiro). |
| `GET` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `[Authorize]` | Obtém uma ocorrência da turma. |
| `POST` | `/api/v1/turmas/{turmaId}/ocorrencias` | `REGISTROS_GERENCIAR` | Cria ocorrência. |
| `PUT` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `REGISTROS_GERENCIAR` | Atualiza ocorrência. |
| `DELETE` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `REGISTROS_GERENCIAR` | Remove ocorrência. |

Filtros opcionais futuros (não obrigatórios na primeira entrega): `tipo`, `dataInicio`, `dataFim`, `instrutorId`.

### 5.2 Contratos propostos

**Criar/Atualizar:**

```json
{
  "tipo": 1,
  "dataOcorrencia": "2026-12-19",
  "descricao": "Descrição da ocorrência",
  "pontuacao": null,
  "instrutorId": null
}
```

**Resposta:**

```json
{
  "id": 1,
  "turmaId": 10,
  "tipo": 5,
  "dataOcorrencia": "2026-12-19",
  "descricao": "Descrição da ocorrência",
  "pontuacao": 9,
  "instrutorId": 3,
  "instrutorNome": "Nome do instrutor"
}
```

- `instrutorNome` é preenchido quando o vínculo opcional for aprovado; caso contrário, o campo não deve existir no contrato.
- Erros seguem o padrão `ProblemDetails` da API (`400` validação, `403` permissão, `404` turma/ocorrência não encontrada).
- Registrar os endpoints em [`docs/api/contrato-api.md`](../api/contrato-api.md) na seção 5.
- O `POST` retorna `201 Created` com `Location` para `ObterPorId`; `PUT`/`DELETE` retornam `204 No Content`.

### 5.3 Estrutura sugerida no backend

- `SGIAA.Domain/Turmas/TurmaOcorrencia.cs`
- `SGIAA.Domain/Enums/TipoOcorrenciaTurma.cs`
- `SGIAA.Application/Turmas/Dtos/TurmaOcorrenciaDtos.cs`
- `SGIAA.Application/Turmas/ITurmaOcorrenciaService.cs`
- `SGIAA.Application/Turmas/TurmaOcorrenciaService.cs` (validar existência da turma, regras de negócio, mapa para DTO, auditoria)
- `SGIAA.Api/Controllers/TurmaOcorrenciasController.cs`
- Registro do serviço em `Program.cs` (ou onde os demais serviços de aplicação são registrados).
- Uso de `IRepository<TurmaOcorrencia>` com `ListarAsync(x => x.TurmaId == turmaId, ct)` e `RemoverAsync`, seguindo `InstrutorQualificacaoService`.
- Auditoria: registrar criação, alteração e remoção com módulo `Turmas` (ou `OcorrenciaTurma`), entidade `TurmaOcorrencia`, `registroId`, origem Web e valores novos/anteriores conforme padrão de `AuditoriaEvento`.

---

## 6. Frontend Web

### 6.1 Navegação e telas propostas

**Lista de Turmas (`/turmas`)**

- Adicionar na coluna **Ações** o botão **Detalhes** (ícone `visibility`), visível para todos os usuários autenticados (incluindo Consulta).
- Manter **Editar** e **Cancelar** condicionados a `auth.canManageRecords()` (já implementado).
- Opcional: exibir a quantidade de ocorrências em coluna ou badge (avaliar necessidade antes de incluir).

**Detalhes da turma (`/turmas/:id`) — nova página**

- Rota lazy-loaded `TurmasDetalhesComponent`, título **Detalhes da turma**.
- Cabeçalho com código, curso, período letivo, datas, quantidade de alunos e situação.
- Botões **Editar** (abre o diálogo atual de turma; oculto sem `REGISTROS_GERENCIAR`) e **Voltar** (sempre visível).
- Seção/aba **Ocorrências**:
  - Cabeçalho com título **Ocorrências**, contador opcional e botão **Nova ocorrência** (oculto sem `REGISTROS_GERENCIAR`).
  - Tabela com colunas **Data**, **Tipo**, **Descrição**, **Instrutor** (se aprovado), **Pontuação** e **Ações**.
  - Em **Ações**: **Editar** e **Remover**, ocultos sem `REGISTROS_GERENCIAR`.
  - Sem registros: **Nenhuma ocorrência registrada.**
  - Ordenação cronológica decrescente; descrição com quebra/truncamento visual sem perder o texto completo.
- **Diálogo Nova ocorrência / Editar ocorrência**:
  - **Tipo** (obrigatório): select com os cinco rótulos.
  - **Data da ocorrência** (obrigatória).
  - **Descrição** (obrigatória, textarea).
  - **Pontuação** (exibida/habilitada quando Tipo = Pontuação do instrutor; número).
  - **Instrutor** (select opcional ou obrigatório para pontuação, conforme decisão).
  - Botões **Cancelar** e **Salvar** (ou **Criar**).

### 6.2 Alternativa mínima

Caso não se queira criar uma rota de detalhes nesta entrega, a sublista pode ser aberta em um diálogo **Ocorrências da turma** a partir da lista. A página de detalhes é a opção recomendada por comportar melhor a tabela, o formulário e futuras evoluções.

### 6.3 Estrutura sugerida no Web

- `src/app/features/turmas/models/turma-ocorrencia.models.ts`: `TipoOcorrenciaTurma`, `TurmaOcorrencia`, payloads e rótulos.
- `src/app/features/turmas/services/turma-ocorrencia.service.ts` (ou métodos em `TurmaService`): `listar`, `criar`, `atualizar`, `remover`.
- `src/app/features/turmas/turma-detalhes/` (página/rota) e `turma-ocorrencia-form/` (diálogo).
- Rota `turmas/:id` em `src/app/app.routes.ts`.
- Uso de `AuthService.canManageRecords()` para ocultar ações de escrita.
- Mensagens de sucesso/erro e `MatSnackBar` seguindo o padrão de `Instrutores`.
- Testes de serviço com `HttpTestingController`; testes de componente para ocultação de ações (se o padrão de testes do projeto permitir).

---

## 7. Permissões, segurança e privacidade

- Leitura: qualquer usuário autenticado, inclusive **Consulta** (somente visualização).
- Escrita: `REGISTROS_GERENCIAR` no backend; ações ocultas no Web sem a permissão (mesma regra de turmas).
- Validação de autorização no backend é a autoridade final; o Web não deve confiar apenas na ocultação visual.
- Descrição em texto puro; Angular escapa a interpolação (não usar HTML não sanitizado).
- Não registrar conteúdo sensível em logs; auditoria segue o padrão de não armazenar segredos.
- Ocorrências podem conter observações sobre participantes: orientar no manual para evitar dados pessoais desnecessários e observar a pendência de retenção/LGPD (PT-07).

---

## 8. Testes previstos

### Backend

- Domínio: validação de descrição, tipo, data, pontuação e vínculo com instrutor.
- Aplicação: criar/listar/obter/atualizar/remover; turma inexistente; ocorrência de outra turma; regras de pontuação e tipo; auditoria.
- API/integração:
  - CRUD completo com Administrador/Coordenação;
  - `GET` permitido para Consulta;
  - `POST`/`PUT`/`DELETE` retornam `403` para Consulta;
  - `404` para turma/ocorrência inexistente ou de outra turma;
  - `400` para dados inválidos.
- Migração: criar tabela e índices em banco de teste.

### Frontend

- `TurmaOcorrenciaService`: URLs, métodos HTTP, payload e tratamento de resposta.
- Página/diálogo: exibição da lista, estado vazio, permissões ocultando ações para Consulta, validação do formulário e fluxo de exclusão com confirmação.
- Testes de integração/E2E futuros conforme disponibilidade do ambiente.

---

## 9. Documentação a atualizar após aprovação/implementação

- `docs/functional/documentacao-funcional-1.4.md` §11: novo tópico de ocorrências da turma, se aprovado como requisito funcional.
- `docs/business-rules/regras-negocio.md` §9: regras consolidadas.
- `docs/database/modelo-dados.md` §2.5: entidade `turma_ocorrencia`.
- `docs/api/contrato-api.md` §5: endpoints e permissões.
- `docs/manual/web/turmas.md`: descrição da seção **Ocorrências**, campos, passos, mensagens e permissões.
- `docs/manual/assets/checklist-capturas.md` e `docs/manual/matriz-rastreabilidade.md`: novas capturas e rastreabilidade.
- `docs/plan/plano-implementacao.md`: Fase 8 — evolução de ocorrências da turma.
- Manual publicado em `sgiaa-web/public/manual` (rebuild via MkDocs).
- `README.md` do repositório `sgiaa-api`/`sgiaa-web`, se a mudança de API/rotas exigir.

---

## 10. Fases de implementação

| Fase | Entregas |
|---|---|
| **A — Aprovação** | Confirmar os pontos abertos da seção 12 e registrar a decisão. |
| **B — Backend** | Enum, entidade, mapeamento EF, migration, DTOs, serviço, controller, autorização, auditoria e testes. |
| **C — Web** | Modelos/serviço, rota `/turmas/:id`, página de detalhes, tabela e diálogo de ocorrências, permissões e testes. |
| **D — Documentação/publicação** | Atualizar documentação funcional/técnica, manual do usuário, matriz de rastreabilidade e publicar o manual. |
| **E — Validação** | Build/testes backend e Web, revisão funcional com massa fictícia, verificação de permissões de Consulta/Coordenação/Administrador. |

---

## 11. Critérios de aceite

- [x] Ocorrências só existem vinculadas a uma turma existente.
- [x] A lista é exibida em ordem de ocorrência mais recente, com estado vazio claro.
- [x] Usuários com `REGISTROS_GERENCIAR` conseguem criar, editar e remover ocorrências.
- [x] Perfil Consulta consegue consultar, mas não visualiza nem executa ações de escrita; chamadas diretas à API retornam `403`.
- [x] Regras de tipo, data, descrição e pontuação são validadas no domínio e na API.
- [x] Alterações são registradas na auditoria.
- [x] Testes backend e Web passam; build de produção sem erros.
- [x] Manual e documentação atualizados e manual publicado regenerado.

---

## 12. Pontos abertos e decisões necessárias

| # | Dúvida | Proposta inicial |
|---|---|---|
| 1 | Escala da **Pontuação do instrutor** (inteiro ou decimal, faixa 0–10, 0–5 etc.) | Inteiro de 0 a 10; confirmar antes de criar a validação. |
| 2 | A pontuação exige vínculo com um instrutor? Outros tipos podem ter instrutor? | `instrutor_id` obrigatório apenas para `PontuacaoInstrutor`; opcional para os demais (ou omitir na primeira entrega). |
| 3 | `data_ocorrencia` deve estar dentro do período da turma? | Validar dentro de `[DataInicio, DataFim]`; permitir exceção somente se o negócio exigir. |
| 4 | Descrição é obrigatória para `PontuacaoInstrutor`? | Sim na v1; confirmar se pontuação pode ser registrada apenas com o valor numérico. |
| 5 | Turmas canceladas/concluídas podem receber novas ocorrências ou ser editadas? | Permitir em turmas ativas/concluídas; bloquear escrita em canceladas ou permitir apenas consulta (confirmar). |
| 6 | Remoção de ocorrência: física ou inativação/soft delete? | Remoção física com auditoria, seguindo as demais sublistas; se houver requisito de retenção (PT-07), reavaliar. |
| 7 | Quem pode consultar ocorrências? | Qualquer usuário autenticado (inclui Consulta); confirmar se há conteúdo restrito à coordenação. |
| 8 | Interface: página de detalhes da turma ou diálogo na lista? | Página `/turmas/:id` com seção **Ocorrências**; diálogo apenas como alternativa mínima. |
| 9 | Ocorrências no Mobile? | Fora da primeira entrega; depois expor consulta somente leitura na tela de detalhes da turma. |
| 10 | Tipos de ocorrência fixos ou configuráveis? | Enum fechado na v1; evoluir para tabela de tipos se o negócio demandar categorias próprias. |

### Decisões adotadas na implementação (19/12/2026)

- Pontuação inteira de `0` a `10`, obrigatória apenas para `PontuacaoInstrutor` e proibida nos demais tipos.
- Instrutor obrigatório para `PontuacaoInstrutor`, opcional nos demais tipos e validado quando informado.
- Data da ocorrência obrigatória e limitada ao período `DataInicio..DataFim` da turma.
- Descrição obrigatória em todos os tipos, com até 2.000 caracteres.
- Turmas ativas ou concluídas permitem escrita; turmas canceladas permitem apenas consulta.
- Remoção física com confirmação na interface e auditoria (`CriarOcorrencia`, `AtualizarOcorrencia`, `RemoverOcorrencia`).
- Leitura permitida a qualquer usuário autenticado; escrita exige `REGISTROS_GERENCIAR`.
- Interface Web em página `/turmas/:id` (`TurmasDetalhesComponent`) com seção **Ocorrências**; Mobile fora do escopo desta entrega.
- Enum fechado de tipos na v1; sem filtros nem anexos na primeira entrega.

---

## 13. Referências

- Documentação Funcional 1.4 — §11 (Turmas), §20.1 (Web), §28 (critérios de qualidade).
- Regras de Negócio — §9 (Turmas), §20 (permissões).
- Especificação Técnica 2.0 — arquitetura e diretrizes de autorização.
- [Modelo de Dados](../database/modelo-dados.md)
- [Contrato da API](../api/contrato-api.md)
- [Manual do Usuário — Turmas](../manual/web/turmas.md)
- [Plano de Implementação](./plano-implementacao.md)
