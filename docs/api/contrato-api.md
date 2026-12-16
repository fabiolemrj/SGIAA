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
| `/api/v1/instrutores` | CRUD lógico, consulta e filtros | coordenação/admin |
| `/api/v1/instrutores/{id}/qualificacoes` | gerenciar qualificações | coordenação/admin |
| `/api/v1/instrutores/{id}/disponibilidades` | gerenciar disponibilidade | coordenação/admin |
| `/api/v1/instrutores/{id}/aptidoes` | consultar e avaliar aptidões | coordenação/admin |
| `/api/v1/cursos` | cursos | coordenação/admin |
| `/api/v1/modulos` | módulos | coordenação/admin |
| `/api/v1/disciplinas` | disciplinas e sequência | coordenação/admin |
| `/api/v1/ambientes` | ambientes e recursos | coordenação/admin |
| `/api/v1/turmas` | turmas | coordenação/admin |
| `/api/v1/periodos-letivos` | períodos letivos | coordenação/admin |
| `/api/v1/feriados-recessos` | datas sem aula | coordenação/admin |
| `/api/v1/agenda` | consulta da agenda e filtros | autenticado (consulta conforme permissões) |
| `/api/v1/programacoes` | criar e consultar programações | coordenação/admin |
| `/api/v1/programacoes/{id}/gerar-previa` | simular geração automática | coordenação/admin |
| `/api/v1/programacoes/{id}/confirmar-geracao` | confirmar geração | coordenação/admin |
| `/api/v1/encontros/{id}` | consultar/alterar encontro | coordenação/admin |
| `/api/v1/encontros/{id}/historico` | consultar histórico | autenticado |
| `/api/v1/programacoes/{id}/recalcular-previa` | simular recálculo | coordenação/admin |
| `/api/v1/agenda/reorganizacoes/previa` | simular reorganização | `CALENDARIO_REORGANIZAR_PERIODOS` |
| `/api/v1/agenda/reorganizacoes/confirmar` | confirmar reorganização | `CALENDARIO_REORGANIZAR_PERIODOS` |
| `/api/v1/emails/previa` | preparar prévia de e-mail | `EMAIL_ENVIAR` |
| `/api/v1/emails/enviar` | confirmar envio manual | `EMAIL_ENVIAR` |
| `/api/v1/emails` | consultar histórico de tentativas | `EMAIL_ENVIAR` |
| `/api/v1/auditoria` | consultar auditoria | permissão de auditoria |

> O agente deve ajustar os endpoints ao padrão efetivo da solução e registrar os contratos finais aqui, sem criar rotas redundantes.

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

---

## 6. Autorização

- RBAC por perfis e permissões configuráveis; verificação no backend em toda operação protegida.
- Permissão especial: `CALENDARIO_REORGANIZAR_PERIODOS`.
- Permissões para operações sensíveis: administração de usuários, alteração de aptidão, envio de e-mail, auditoria.
- Web e Mobile obedecem à mesma política.

---

## 7. Requisitos transversais

- Rate limiting em endpoints sensíveis quando apropriado.
- Tratamento de erros sem expor stack trace.
- Health checks da API e dependências essenciais.
- Logs com correlação de requisição; sem segredos.
