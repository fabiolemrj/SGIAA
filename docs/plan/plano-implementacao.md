# PLANO DE IMPLEMENTAÇÃO — SISTEMA DE GESTÃO DE INSTRUTORES E AGENDA ACADÊMICA (SGIAA)

**Versão:** 0.1 (rascunho para revisão)
**Data:** 2026-12-14
**Base normativa:**
- Documentação Funcional 1.4 (fonte de verdade para regras de negócio)
- Especificação Técnica 2.0 (arquitetura e diretrizes de implementação)

**Regra de precedência:** em caso de divergência, a Documentação Funcional 1.4 prevalece nas regras de negócio; a Especificação Técnica 2.0 orienta arquitetura e implementação. Nenhuma pendência será resolvida por suposição.

---

## 1. Estado atual do repositório (Fase 0 — Descoberta)

**Constatações da inspeção:**

| Item | Situação encontrada |
|---|---|
| Repositório | `c:\SGIAA` contém apenas a pasta `docs/` |
| Documentação | `docs/functional/documentacao-funcional-1.4.md` e `docs/techinical/especificacao-tecnica-2.0.md` presentes |
| Solução .NET | Não existe |
| Projeto Angular | Não existe |
| Projeto .NET MAUI | Não existe |
| Docker/Compose | Não existe |
| CI/CD (.github) | Não existe |
| Git | Repositório ainda não inicializado (sem `.git`) |

**Conclusão:** repositório vazio. Aplicar §2 da Especificação Técnica 2.0: criar a estrutura definida no documento, preservando a pasta `docs/` existente e corrigindo o diretório `techinical` → `technical` (registrar como desvio documentado) somente se aprovado.

**Ações da Fase 0:**
1. Inicializar repositório Git e criar `.gitignore` adequado (.NET, Angular, MAUI, IDEs, Docker, `.env`).
2. Criar a árvore de diretórios da solução.
3. Registrar os ADRs listados na seção 3.
4. Obter aprovação da matriz de versões (ADR-001) — **aprovada em 2026-12-14** (SDK .NET 10.0.405 instalado).
5. Registrar e escalar as pendências da seção 7.

---

## 2. Matriz de versões proposta (ADR-001 — aguarda aprovação)

A matriz numérica definitiva é pendência formal (PT-01 / PF-06). A proposta abaixo deve ser validada contra as matrizes de compatibilidade oficiais antes de fixar as versões. **Nada será instalado ou fixado sem aprovação.**

| Componente | Proposta | Fundamentação / observação |
|---|---|---|
| .NET SDK | 10 (LTS) | LTS atual em 2026; suporte estendido |
| ASP.NET Core | 10 | Incluído no SDK .NET |
| Entity Framework Core | 10 | Incluído no SDK .NET |
| MySql.EntityFrameworkCore (Oracle) | 10.0.12 | Provedor oficial; Pomelo não suporta EF Core 10 (ver ADR-001, Emenda 1) |
| Angular | Última versão estável (20.x/21.x) | Confirmar versão vigente na data de início |
| Node.js | 24 (LTS) | LTS ativo |
| .NET MAUI | 10 | Alinhado ao SDK .NET |
| MySQL | 8.4 (LTS) | Série LTS da 8.x; confirmar compatibilidade com o provedor |
| Docker / Docker Compose | Estável atual | Imagens oficiais e suportadas |

**Critérios obrigatórios (§3.2):** somente versões estáveis/oficialmente suportadas; LTS quando adequado; sem Preview/Beta/RC; compatibilidade verificada entre si.

---

## 3. Decisões de arquitetura a registrar (ADRs)

| ADR | Tema | Status |
|---|---|---|
| ADR-001 | Matriz de versões (.NET, Angular, MAUI, MySQL, dependências) | **Aprovada** (2026-12-14) |
| ADR-002 | Mecanismo de autenticação/sessão/token (login próprio + preparação Google/Microsoft) | **Aprovada** (2026-12-14) — JWT + refresh token |
| ADR-003 | Modelagem de qualificações do instrutor (tabelas especializadas vs. estrutura consolidada) | **Aprovada** (2026-12-14) — tabelas especializadas |
| ADR-004 | Abstração de provedores de login externos sem acoplar domínio | **Aprovada** (2026-12-14) — `IExternalLoginProvider` |
| ADR-005 | Unidade do intervalo entre disciplinas (PF-01 / PT-02) | Bloqueado por decisão funcional |
| ADR-006 | Comportamento quando o período não comporta a carga horária (PF-02 / PT-03) | Bloqueado por decisão funcional |

**Premissa de arquitetura (Fase 1):** Clean Architecture com os projetos `Domain`, `Application`, `Infrastructure` e `Api`; dependências apontando para o núcleo; regras de negócio somente no backend.

---

## 4. Estrutura de solução a criar

Conforme §5 da Especificação Técnica 2.0, adaptada ao nome `SGIAA`:

```text
c:\SGIAA\
├── docs\                       (existente; renomear techinical → technical se aprovado)
│   ├── functional\
│   ├── technical\
│   ├── architecture\
│   ├── api\
│   ├── database\
│   ├── business-rules\
│   ├── adr\
│   ├── plan\
│   └── deployment\
├── src\
│   ├── backend\
│   │   ├── SGIAA.Domain\
│   │   ├── SGIAA.Application\
│   │   ├── SGIAA.Infrastructure\
│   │   └── SGIAA.Api\
│   ├── web\
│   │   └── sgiaa-web\
│   └── mobile\
│       └── SGIAA.Mobile\
├── tests\
│   ├── SGIAA.Domain.Tests\
│   ├── SGIAA.Application.Tests\
│   ├── SGIAA.Infrastructure.Tests\
│   └── SGIAA.Api.Tests\
├── deploy\
│   ├── docker\
│   └── scripts\
├── .github\
│   └── workflows\
├── docker-compose.yml
├── .env.example
├── .gitignore
└── README.md
```

> Nomes de solução/projetos confirmados na Fase 1. A correção do diretório `techinical` é proposta, mas depende de aprovação para não quebrar referências existentes.

---

## 5. Modelo de dados (do conceitual ao físico)

O modelo lógico de referência está em §9 da Especificação Técnica. O modelo físico, migrations, índices e restrições serão produzidos na Fase 1/2. Mapeamento inicial por domínio:

| Domínio | Entidades/tabelas previstas |
|---|---|
| Identidade e acesso | `usuario`, `perfil`, `permissao`, `usuario_perfil`, `perfil_permissao`, `usuario_permissao` (se necessário), sessão/refresh token (conforme ADR-002) |
| Instrutores | `instrutor`, `instrutor_formacao`, `instrutor_curso`, `instrutor_certificacao`, `instrutor_experiencia`, `instrutor_qualificacao`, `instrutor_disponibilidade`, `instrutor_disciplina_aptidao` |
| Estrutura acadêmica | `curso`, `modulo`, `disciplina`, `disciplina_sequencia` |
| Ambientes | `ambiente`, `ambiente_recurso`, `recurso` |
| Turmas e períodos | `turma`, `periodo_letivo`, associação turma × período |
| Agenda | `programacao`, `programacao_disciplina`, `encontro`, `encontro_historico`, `feriado_recesso`, `reorganizacao_calendario` |
| E-mail e auditoria | `email_envio`, `email_envio_tentativa`, `auditoria_evento` |

**Regras fixas:** senhas somente como hash seguro; auditoria sem segredos; inativação preferida a exclusão física; transações em operações de múltiplos registros; índices para agenda por período, instrutor, turma, disciplina e ambiente.

---

## 6. Roadmap de implementação

Ordem recomendada da §27 da Especificação Técnica 2.0. Cada fase termina com build/testes aprovados e documentação atualizada.

### Fase 0 — Descoberta (esta etapa)
- [x] Ler os dois documentos integralmente.
- [x] Inspecionar o repositório.
- [x] Elaborar este plano.
- [x] Aprovar matriz de versões (ADR-001).
- [x] Aprovar mecanismo de autenticação (ADR-002).
- [x] Instalar SDK .NET 10.0.405.
- [x] Emenda ADR-001: provedor MySQL → MySql.EntityFrameworkCore 10.0.12.
- [x] Inicializar Git e `.gitignore`.
- [x] Criar árvore de diretórios da solução backend.
- [x] Solução `SGIAA.sln` (formato clássico, compatível com VS 17.9) com os 4 projetos e referências (build verde).
- [x] Criar documentação de apoio: arquitetura, API, dados, regras de negócio e implantação.
- [x] Registrar ADR-003/004 (propostas) e ADR-005/006 (bloqueadas).

### Fase 1 — Fundação
- [x] Solução .NET (`SGIAA.Domain`, `SGIAA.Application`, `SGIAA.Infrastructure`, `SGIAA.Api`).
- [x] Configuração de ambientes e `.env.example`.
- [~] MySQL + migrations iniciais: identidade e auditoria criadas (migration `InitialCreate`); seed de perfis/permissões/admin pronto; **aplicação no MySQL e feriados/recessos pendentes**.
- [x] Autenticação (login/senha) e autorização (RBAC) conforme ADR-002 — JWT + refresh token, policies por permissão.
- [x] Tratamento padronizado de erros (`GlobalExceptionHandler`); logging estruturado; auditoria base (`AuditoriaService`).
- [x] Swagger/OpenAPI, health checks, CORS, HTTPS.
- [x] Workflow inicial de CI (build + testes backend).
- [x] Projetos de teste (`Domain`, `Application`, `Infrastructure`, `Api`) com 70 testes unitários verdes.

### Fase 2 — Cadastros de base
- [x] Usuários, perfis e permissões (entidades, seed e CRUD completos).
- [x] Entidades de domínio: instrutores e qualificações (ADR-003 — tabelas especializadas).
- [x] Entidades de domínio: disponibilidade semanal (dias + horários exatos).
- [x] Entidades de domínio: cursos, módulos, disciplinas e sequência opcional.
- [x] Entidades de domínio: aptidão instrutor-disciplina (Pendente/Apto/Não apto).
- [x] Entidades de domínio: ambientes e recursos.
- [x] Entidades de domínio: turmas e períodos letivos opcionais.
- [x] Entidades de domínio: feriados e recessos.
- [x] Mapeamentos EF Core + migration `Fase2CadastrosBase`.
- [x] Casos de uso, repositórios e controllers (CRUD): **todos os cadastros de base concluídos** — Cursos, Instrutores (incl. detalhes), Módulos, Disciplinas, DisciplinaSequencia, Ambientes (incl. recursos), Turmas, Períodos Letivos, Feriados/Recessos e Usuários/Perfis/Permissões (padrão vertical slice).
- [x] Consulta de auditoria (`GET /api/v1/auditoria`): paginação, filtros, permissão `AUDITORIA_CONSULTAR` e testes de aplicação/API.
- [x] Web: módulos de Usuários (CRUD, perfis) e Perfis e permissões (CRUD, vínculo de permissões) implementados.

### Fase 3 — Agenda básica
- [x] Programações (curso, módulo, disciplina, turma, instrutor, ambiente, datas, dias da semana, horários).
- [x] Encontros individuais (criação, remanejamento, situação e histórico por encontro).
- [x] Consultas e filtros combinados (curso, disciplina, instrutor, turma e período).
- [x] Visualizações diária, semanal e mensal (via filtro de período na `/api/v1/agenda`).
- [x] Alteração individual com registro de histórico.
- [x] Situação e histórico por encontro (captura do usuário autenticado no histórico).

### Fase 4 — Regras avançadas
- [x] Validação centralizada de conflitos (`ScheduleConflictValidator`: instrutor ativo/apto/disponível e ambiente ativo/capacidade/ocupação, com intervalos semiabertos `[início, fim)`).
- [x] Sequência acadêmica (`AcademicSequenceValidator`).
- [x] Agendamento automático com prévia (`CalendarGenerationService` + `POST /api/v1/programacoes/{id}/gerar-previa`).
- [x] Confirmação da geração (`POST /api/v1/programacoes/{id}/confirmar-geracao` — persiste os encontros em lote, bloqueando com conflito/período insuficiente).
- [x] Duração variável e último encontro reduzido (`WorkloadCalculator`).
- [x] Feriados/recessos ignorados na geração.
- [x] Recálculo de carga horária (`POST /api/v1/programacoes/{id}/recalcular-previa` — preserva realizados, simula futuros).
- [~] Intervalo entre disciplinas — isolado como pendência (PF-01, unidade não decidida); não assumido.

### Fase 5 — Reorganização
- [x] Prévia consolidada (`CalendarReorganizationService.GerarPreviaAsync` — encontros removidos, criados e preservados).
- [x] Recalcular encontros futuros; preservar realizados.
- [x] Transação/rollback integral (`ReorganizacaoRepository.SubstituirFuturosAsync` em um único `SaveChanges`).
- [x] Permissão `CALENDARIO_REORGANIZAR_PERIODOS` (`ReorganizacoesController`).
- [x] Auditoria detalhada (evento `Agenda/Reorganizar`).

### Fase 6 — Aplicações
- [x] Web Angular: login, cadastros, agenda, calendário (dia/semana/mês), filtros, prévia/confirmação, histórico, usuários/perfis/permissões, auditoria, comunicação e tela **Sobre o SGIAA** (versão do frontend, direitos autorais e licença AGPL-3.0).
- [x] Mobile .NET MAUI (MVVM, `src/mobile/SGIAA.Mobile`, solution própria `src/mobile/SGIAA.Mobile.sln`): login com JWT em armazenamento seguro, tela principal **Início** com saudação e atalhos, agenda com exibições **Calendário** (Mês/Semana/Dia) e **Lista**, filtros por curso/disciplina/instrutor/turma, detalhes do encontro com acesso à programação, programações e encontros com filtros por curso/disciplina/instrutor/turma, reorganização com prévia e confirmação sujeita a `CALENDARIO_REORGANIZAR_PERIODOS`, consultas somente leitura de instrutores (filtros de busca e situação) e turmas (filtros de busca, curso e situação), tela **Sobre** acessível pelo menu lateral; identidade visual com o logo do Web como ícone, splash e logo na interface; documentação em `docs/mobile/documentacao-mobile.md`; sem funções para instrutores e sem e-mail (pendências PF-04/PT-05). Build validado para Windows (`net10.0-windows10.0.19041.0`) e Android (`net10.0-android`), incluindo publicação Release para teste no aparelho; alvos de distribuição e pipeline permanecem sujeitos a PT-08, e cadastros adicionais a PT-06/PF-05.
- [x] RBAC no backend e no Web: operações de escrita em cadastros, programações e encontros exigem `REGISTROS_GERENCIAR` (ou permissão específica da operação); o perfil **Consulta** é somente visualização, com ações de escrita ocultas no Web e bloqueadas pela API (HTTP 403).

### Fase 7 — Comunicação e entrega
- [x] Prévia e envio manual de e-mail (Web) com histórico de tentativas: `POST /api/v1/emails/previa`, `POST /api/v1/emails/enviar`, `GET /api/v1/emails`, SMTP parametrizado por ambiente, registro imutável em `email_envio` e auditoria `Comunicacao/EnvioEmail`.
- [x] Testes de integração da API (`WebApplicationFactory` + SQLite em memória cobrindo health check, login, autorização, auditoria, perfis e cursos); suítes unitárias mantidas.
- [ ] Testes ponta a ponta com banco MySQL real / navegador (dependem de ambiente com Docker em execução).
- [x] Docker Compose (backend, frontend, MySQL): Dockerfiles separados, rede interna, health checks (API, MySQL e Web), volume persistente e `.dockerignore`.
- [x] GitHub Actions: restore, build, testes, validação Docker, artefatos de API/Web e deploy com aprovação (GHCR + SSH, `deploy.yml` + `deploy/scripts/deploy-remote.sh`) implementados; lint do frontend configurado (ESLint + angular-eslint) e executado no CI.
- [x] Documentação de deploy, backup e restore (procedimentos Docker Compose, validação e recuperação em `docs/deployment/implantacao.md`).

### Fase 8 — Evolução planejada: Ocorrências da turma
- [x] Planejamento aprovado — ver [`plano-ocorrencias-turma.md`](./plano-ocorrencias-turma.md).
- [x] Backend: entidade `TurmaOcorrencia`, enum de tipos, migration, CRUD `/api/v1/turmas/{turmaId}/ocorrencias`, autorização `REGISTROS_GERENCIAR`, auditoria e testes.
- [x] Web: página de detalhes da turma com sublista de ocorrências (criar/editar/remover condicionados à permissão de escrita; Consulta somente leitura).
- [x] Manual e contrato da API atualizados e manual publicado regenerado.

---

## 7. Pendências que bloqueiam decisões

Nenhuma será resolvida por suposição.

### Pendências funcionais (Documentação Funcional 1.4)

| ID | Pendência | Impacto | Bloqueia |
|---|---|---|---|
| PF-01 | Unidade do intervalo entre disciplinas (dias corridos vs. dias selecionados) | Gerador de calendário | Fase 4 (isolar regra até decidir) |
| PF-02 | Comportamento quando período não comporta carga horária | Gerador de calendário | Fase 4 |
| PF-03 | Regras para alteração de horário/duração após aulas realizadas | Alterações na agenda | Fase 4/5 |
| PF-04 | Envio manual de e-mail no Mobile | Escopo Mobile | Fase 6/7 (não obrigatório) |
| PF-05 | Cadastros/alterações adicionais no Mobile | Escopo Mobile | Fase 6 |
| PF-06 | Matriz numérica definitiva de versões | Fundação | Fase 1 (ADR-001) |

### Pendências técnicas (Especificação Técnica 2.0)

| ID | Pendência | Impacto | Bloqueia |
|---|---|---|---|
| PT-01 | Matriz numérica definitiva | Fundação | Fase 1 (ADR-001) |
| PT-02 | Unidade do intervalo entre disciplinas | Gerador | Fase 4 |
| PT-03 | Período insuficiente para carga horária | Gerador | Fase 4 |
| PT-04 | Regras pós-aulas realizadas | Agenda | Fase 4/5 |
| PT-05 | Envio manual de e-mail no Mobile | Mobile | Fase 6/7 |
| PT-06 | Escopo exato de cadastros no Mobile | Mobile | Fase 6 |
| PT-07 | Retenção de auditoria e dados pessoais | Segurança/LGPD | Registrar proposta; decisão antes de produção |
| PT-08 | Alvos/plataformas de distribuição MAUI | Pipeline MAUI | Fase 6/7 |
| PT-09 | Provedor/configuração do serviço de e-mail | E-mail | Fase 7 |
| PT-10 | Estratégia de sessão/token e provedores futuros | Auth | Fase 1 (ADR-002) |

---

## 8. Critérios de aceitação e gates de qualidade

Funcionalidade concluída exige (§28): caso de uso na camada correta, persistência migrada, API com autorização, Web/Mobile consumindo a API sem duplicar regras, testes aprovados, logs/auditoria adequados, documentação atualizada, sem segredos no repositório e comportamento fiel à Documentação Funcional 1.4.

Gates (§24.5): Architecture, Business Rules, Database, Backend, Frontend, Mobile, Security, Performance, Tests, Documentation, Deployment.

Critérios funcionais mínimos: os 20 itens da §23 da Documentação Funcional 1.4.

---

## 9. Riscos e mitigação

| Risco | Mitigação |
|---|---|
| Início da implementação antes da aprovação de versões | Bloquear Fase 1 até ADR-001 aprovado |
| Suposição de comportamento em itens pendentes | Lista explícita de pendências; isolar regras afetadas |
| Regras de negócio duplicadas no frontend | Backend como autoridade final; testes de integração |
| Divergência documental | Registrar divergência e solicitar decisão antes de alterar comportamento |
| Segredos no repositório | `.gitignore`, `.env.example`, secret manager, varredura antes de produção |

---

## 10. Próximos passos imediatos

1. Aprovar ADR-001 (matriz de versões).
2. Aprovar ADR-002 (mecanismo de autenticação/sessão).
3. Inicializar Git e criar a estrutura da solução.
4. Iniciar a Fase 1 (Fundação).
