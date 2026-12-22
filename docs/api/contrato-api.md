# Contrato da API REST — SGIAA

**Versão:** 1.0
**Base:** Especificação Técnica 2.0 (§15), Documentação Funcional 1.4
**Status:** Referência para implementação. A lista de recursos é referência, não contrato fechado.

---

## 1. Diretrizes

- API consumida por Angular e .NET MAUI.
- HTTPS obrigatório fora de ambiente local controlado.
- Contratos DTO independentes das entidades EF.
- Paginação, ordenação e filtros em listagens.
- Validação de entrada no backend.
- Respostas de erro padronizadas.
- OpenAPI/Swagger; versionamento de contrato.
- Não expor entidades internas nem dados sensíveis.

### Base e versão

- Prefixo: `/api/v1`.

### Autenticação

- Mecanismo: JWT access token + refresh token (ADR-002).
- Cabeçalho: `Authorization: Bearer <token>`.
- Endpoints `/api/v1/auth` para login, renovação e logout.

---

## 2. Padrão de erro

Toda resposta de erro deve ser estruturada. Campos mínimos:

```json
{
  "type": "https://sgiaa/errors/conflito",
  "title": "Conflito de horário",
  "status": 409,
  "detail": "Sobreposição de horário detectada.",
  "traceId": "0HMLF7...",
  "errors": [
    {
      "resource": "instrutor",
      "dateStart": "2027-01-05T19:00:00",
      "dateEnd": "2027-01-05T21:00:00",
      "reason": "Sobreposição parcial"
    }
  ]
}
```

Para conflitos de agenda (§12.5 da Espec. Técnica), identificar: tipo do conflito, data/horário afetado, recurso envolvido, motivo e orientação de correção.

---

## 3. Padrão de listagem

Query parameters comuns: `page`, `pageSize`, `orderBy`, `sortDirection` e filtros específicos por recurso. Respostas paginadas retornam itens + metadados de paginação.

---

## 4. Operações de prévia e confirmação

Operações que gerem múltiplas alterações separam:
1. **Simulação/prévia** — não persiste; retorna prévia estruturada.
2. **Confirmação** — revalida as condições antes de gravar (não confiar em simulação antiga do cliente).

---

## 5. Recursos esperados

| Recurso | Operações esperadas | Permissão relevante |
|---|---|---|
| `/api/v1/auth` | login, renovação, logout | — |
| `/api/v1/usuarios` | administração de usuários | admin |
| `/api/v1/perfis` | perfis e permissões | admin |
| `/api/v1/instrutores` | CRUD lógico, consulta e filtros | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/instrutores/{id}/qualificacoes` | gerenciar qualificações | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/instrutores/{id}/disponibilidades` | gerenciar disponibilidade | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/instrutores/{id}/aptidoes` | consultar e avaliar aptidões | `INSTRUTOR_APTIDAO_ALTERAR` (escrita) |
| `/api/v1/instrutores/aptos` | instrutores ativos com aptidão **Apto** para uma disciplina (`disciplinaId`) | autenticado (consulta) |
| `/api/v1/cursos` | cursos | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/modulos` | módulos | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/disciplinas` | disciplinas e sequência | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/ambientes` | ambientes e recursos | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/turmas` | turmas | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/turmas/{turmaId}/ocorrencias` | consultar, criar, editar e remover ocorrências da turma | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/periodos-letivos` | períodos letivos | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/feriados-recessos` | datas sem aula | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/agenda` | consulta da agenda e filtros | autenticado (consulta conforme permissões) |
| `/api/v1/programacoes` | criar e consultar programações | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/programacoes/{id}/gerar-previa` | simular geração automática | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/programacoes/{id}/confirmar-geracao` | confirmar geração | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/encontros/{id}` | consultar/alterar encontro | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/encontros/{id}/historico` | consultar histórico | autenticado |
| `/api/v1/programacoes/{id}/recalcular-previa` | simular recálculo | `REGISTROS_GERENCIAR` (escrita) |
| `/api/v1/agenda/reorganizacoes/previa` | simular reorganização | `CALENDARIO_REORGANIZAR_PERIODOS` |
| `/api/v1/agenda/reorganizacoes/confirmar` | confirmar reorganização | `CALENDARIO_REORGANIZAR_PERIODOS` |
| `/api/v1/emails/previa` | preparar prévia de e-mail | `EMAIL_ENVIAR` |
| `/api/v1/emails/enviar` | confirmar envio manual | `EMAIL_ENVIAR` |
| `/api/v1/emails` | consultar histórico de tentativas | `EMAIL_ENVIAR` |
| `/api/v1/auditoria` | consultar auditoria | permissão de auditoria |

> O agente deve ajustar os endpoints ao padrão efetivo da solução e registrar os contratos finais aqui, sem criar rotas redundantes.
>
> **Operações de escrita:** requisições `POST`, `PUT` e `DELETE` de cadastros, programações e encontros exigem a permissão `REGISTROS_GERENCIAR` (ou a permissão específica indicada, como `INSTRUTOR_APTIDAO_ALTERAR`, `EMAIL_ENVIAR`, `CALENDARIO_REORGANIZAR_PERIODOS` e `USUARIOS_ADMINISTRAR`). O perfil **Consulta** não recebe essas permissões por padrão e recebe `403 Forbidden` ao tentar alterar registros.

### 5.1 E-mail (implementado)

- `POST /api/v1/emails/previa`: recebe `{ instrutorId, programacaoId, observacoes? }` e retorna a mensagem preparada com dados atuais da programação, e-mails cadastrados e `enderecoSugerido`.
- `POST /api/v1/emails/enviar`: recebe `{ instrutorId, programacaoId, enderecoDestino, assunto, corpo, observacoes? }`; valida os dados, executa o envio via SMTP e registra a tentativa (sucesso ou falha) no histórico e na auditoria. Retorna `{ id, enviado, resultado, detalheFalha, dataHoraUtc }`.
- `GET /api/v1/emails?instrutorId=&programacaoId=`: retorna o histórico de tentativas ordenado por data/hora decrescente, sem sobrescrever tentativas anteriores.

### 5.2 Auditoria (implementado)

- `GET /api/v1/auditoria`: consulta paginada dos eventos de auditoria. Exige a permissão `AUDITORIA_CONSULTAR`.
  - Filtros (query): `modulo`, `operacao`, `usuarioId`, `entidade`, `registroId`, `resultado`, `origem` (`1` = Web, `2` = Mobile), `dataInicio` e `dataFim` (UTC, ISO 8601), `pagina` (padrão `1`) e `tamanhoPagina` (padrão `20`, máximo `100`).
  - Resposta: `{ itens, pagina, tamanhoPagina, totalItens, totalPaginas }`, ordenada por `dataHoraUtc` e `id` decrescentes.
  - Regras: período invertido (`dataInicio > dataFim`) retorna `400`; valores inválidos de `pagina`/`tamanhoPagina` usam padrões; `tamanhoPagina` é limitado a `100`.
  - Cada item retorna `id`, `usuarioId`, `dataHoraUtc`, `modulo`, `operacao`, `entidade`, `registroId`, `valoresAnteriores`, `valoresNovos`, `resultado`, `origem` e `correlacaoId`.

### 5.3 Sistema (implementado)

- `GET /api/v1/sistema/informacoes`: endpoint público (`[AllowAnonymous]`) para a tela “Sobre o SGIAA”. Não retorna segredos, connection strings, variáveis SMTP/JWT ou caminhos internos.
  - Resposta: `{ nome, descricao, versaoApi, ambiente, licenca, direitosAutorais, repositorioUrl, tecnologias }`.
  - `licenca`: `{ nome, identificador, url, resumo }` — atualmente `GNU Affero General Public License v3.0` (`AGPL-3.0`).
  - `direitosAutorais`: `{ titular, ano, texto }`.
  - `tecnologias`: lista `{ nome, versao }`.
  - Configuração opcional por ambiente: `Sistema:DireitosAutorais:Titular`, `Sistema:DireitosAutorais:Ano` e `Sistema:RepositorioUrl` (URL para obtenção do código-fonte, conforme AGPL). Padrão atual: titular **Fabio Leite**, ano 2026; sem configuração o ano usa o ano corrente.
  - A versão da API é obtida do assembly (`Version`/`InformationalVersion`).

### 5.4 Ocorrências da turma (implementado)

Prefixo: `/api/v1/turmas/{turmaId:int}/ocorrencias`. A turma deve existir (`404` caso contrário) e a ocorrência deve pertencer à turma informada (`404` caso contrário).

| Método | Rota | Permissão | Resposta |
|---|---|---|---|
| `GET` | `/api/v1/turmas/{turmaId}/ocorrencias` | `[Authorize]` | `200` com lista ordenada por `dataOcorrencia` e `id` decrescentes |
| `GET` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `[Authorize]` | `200` ou `404` |
| `POST` | `/api/v1/turmas/{turmaId}/ocorrencias` | `REGISTROS_GERENCIAR` | `201 Created` com `Location` |
| `PUT` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `REGISTROS_GERENCIAR` | `204 No Content` |
| `DELETE` | `/api/v1/turmas/{turmaId}/ocorrencias/{id}` | `REGISTROS_GERENCIAR` | `204 No Content` |

**Criar/Atualizar (`POST`/`PUT`):**

```json
{
  "tipo": 5,
  "dataOcorrencia": "2026-12-19",
  "descricao": "Pontuação da turma",
  "pontuacao": 9,
  "instrutorId": 3
}
```

**Resposta:**

```json
{
  "id": 1,
  "turmaId": 10,
  "tipo": 5,
  "dataOcorrencia": "2026-12-19",
  "descricao": "Pontuação da turma",
  "pontuacao": 9,
  "instrutorId": 3,
  "instrutorNome": "Nome do instrutor"
}
```

- `tipo`: `1` = Problema, `2` = Deficiência, `3` = Caso de sucesso, `4` = Observação de participante, `5` = Pontuação do instrutor.
- `dataOcorrencia`: obrigatória e deve estar entre `dataInicio` e `dataFim` da turma.
- `descricao`: obrigatória, não vazia, até 2.000 caracteres.
- `pontuacao`: obrigatória (inteiro de 0 a 10) para `tipo = 5`; deve ser nula nos demais tipos.
- `instrutorId`: obrigatório para `tipo = 5`; opcional nos demais tipos; quando informado, o instrutor deve existir.
- Turma cancelada: escrita retorna `400`; consulta continua disponível.
- Auditoria: módulo `Turmas`, operações `CriarOcorrencia`, `AtualizarOcorrencia` e `RemoverOcorrencia`.

### 5.5 Habilitação do instrutor para alocação (implementado)

- `InstrutorResponse` inclui `disciplinasAptas` (`int[]`): ids das disciplinas com aptidão **Apto** do instrutor, retornados em `GET /api/v1/instrutores`, `GET /api/v1/instrutores/{id}` e `GET /api/v1/instrutores/aptos`.
- `GET /api/v1/instrutores/aptos?disciplinaId={id}`: retorna os instrutores **ativos** com aptidão **Apto** para a disciplina informada (`InstrutorResponse[]`, ordenado por nome). Usado pelas telas de programação e encontro para restringir a seleção de instrutor.
- `POST /api/v1/programacoes` e `PUT /api/v1/programacoes/{id}`: quando `instrutorId` é informado (e, na atualização, diferente do instrutor atual), o instrutor deve existir, estar ativo e possuir aptidão **Apto** para a disciplina da programação; caso contrário retorna `400` com `detail` `O instrutor não está apto para a disciplina.`.
- `POST /api/v1/encontros` e `PUT /api/v1/encontros/{id}`: mesma validação usando a disciplina da programação do encontro, aplicada ao informar um instrutor (e, no remanejamento, diferente do instrutor atual).

### 5.6 Reorganização em cadeia, cancelamento e remanejamento (implementado)

**Escopo da reorganização:** a programação informada e todas as programações das disciplinas subsequentes da mesma turma e curso, ordenadas pela sequência curricular (`DisciplinaSequencia`). Cada disciplina subsequente inicia no primeiro dia disponível após o término da anterior, respeitando dias da semana, horário, duração, feriados/recessos, disponibilidade/aptidão do instrutor e ambiente. O período (`dataInicial`/`dataFinal`) das programações é ajustado quando antecipado ou estendido.

- `GET /api/v1/programacoes/{id}/recalcular-previa`: resposta `PreviaRecalculoResponse` ganhou os campos opcionais `encontrosCanceladosPreservados`, `encontrosFixadosPreservados`, `novaDataInicial`, `novaDataFinal` e `ultimaDataOcupada`. Encontros cancelados e fixados são preservados; datas canceladas e fixadas não são reutilizadas no recálculo.
- `EncontroResponse` ganhou o campo `fixo` (`bool`): `true` quando o encontro foi remanejado manualmente e sua data não é alterada pela reorganização.
- `POST /api/v1/agenda/reorganizacoes/previa?programacaoId={id}`: retorna `{ completa, programacoes: [{ programacaoId, disciplinaId, completa, encontrosReorganizados, encontrosCriados, encontrosRealizadosPreservados, encontrosCanceladosPreservados, encontrosFixadosPreservados, dataInicial, dataFinal, avisos, erros }], erros }`. Não grava dados.
- `POST /api/v1/agenda/reorganizacoes/confirmar?programacaoId={id}`: executa a reorganização da cadeia em **uma única transação** (encontros, período das programações e auditoria). Retorna `{ programacaoId, programacoes: [{ programacaoId, disciplinaId, encontrosReorganizados, encontrosCriados, encontrosCanceladosPreservados, dataInicial, dataFinal, encontrosFixadosPreservados }] }`. Retorna `409` quando há erro de validação (conflito, indisponibilidade, sequência curricular, encontro fixado sobreposto/anterior), quando a prévia não cobre a carga horária ou quando há alteração concorrente.
- `POST /api/v1/encontros/{id}/situacao`: ao informar `situacao = Cancelada`, cancela o encontro e reorganiza a cadeia na mesma transação (rollback de tudo se a reorganização falhar). Encontro cancelado e histórico são preservados; se não for o último encontro ativo, a carga é reposta nos encontros seguintes; se for o último, o período reduz e as disciplinas seguintes são antecipadas. Demais situações continuam alterando apenas o encontro.
- `PUT /api/v1/encontros/{id}` (remanejar): ao alterar `data`, `horaInicio` ou `horaFim`, o encontro é marcado como **fixo** (`fixo = true`) e a cadeia é reorganizada na mesma transação; encontros conflitantes da mesma disciplina/cadeia são remanejados automaticamente. Dois encontros fixos sobrepostos na mesma programação, ou encontro fixado antes do término da disciplina anterior, retornam `409`. Alterar apenas instrutor/ambiente não fixa nem reorganiza.
- **Sequência curricular:** `gerar-previa`/`confirmar-geracao` retornam erro (`erros` na prévia e `409` na confirmação) quando a disciplina iniciaria antes do término previsto da disciplina anterior da sequência na mesma turma.
- **Concorrência:** `programacao.versao` é token de concorrência otimista; alterações simultâneas retornam `409` com `detail` `O registro foi alterado por outra operação. Recarregue os dados e tente novamente.`.
- **Idempotência:** os endpoints de escrita acima aceitam o cabeçalho `Idempotency-Key`; a repetição da mesma chave para o mesmo endpoint retorna `409` com `detail` `Requisição já processada para esta chave de idempotência.`. Registro na tabela `idempotencia_requisicao` (`endpoint`, `chave`).
- **Auditoria:** um evento `Agenda`/`Reorganizar` por programação reorganizada (`valoresNovos` com encontros reorganizados/criados, cancelados e fixados preservados e o novo período).

---

## 6. Autorização

- RBAC por perfis e permissões configuráveis; verificação no backend em toda operação protegida.
- Operações de escrita em registros (adicionar, editar, inativar, ativar e remover): `REGISTROS_GERENCIAR`.
- Permissão especial: `CALENDARIO_REORGANIZAR_PERIODOS`.
- Permissões para operações sensíveis: administração de usuários (`USUARIOS_ADMINISTRAR`), alteração de aptidão (`INSTRUTOR_APTIDAO_ALTERAR`), envio de e-mail (`EMAIL_ENVIAR`), auditoria (`AUDITORIA_CONSULTAR`).
- O perfil **Consulta** é somente leitura: não recebe permissões de escrita por padrão e não pode adicionar, editar ou apagar nenhum registro, inclusive ocorrências de turma (consulta permitida, escrita retorna `403`).
- Web e Mobile obedecem à mesma política; o Web oculta ações de escrita sem a permissão correspondente e o backend é a autoridade final.

---

## 7. Requisitos transversais

- Rate limiting em endpoints sensíveis quando apropriado.
- Tratamento de erros sem expor stack trace.
- Health checks da API e dependências essenciais.
- Logs com correlação de requisição; sem segredos.
