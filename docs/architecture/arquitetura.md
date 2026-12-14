# Arquitetura — SGIAA

**Versão:** 1.0
**Base:** Especificação Técnica 2.0 (§3–§7), Documentação Funcional 1.4
**Status:** Referência para implementação

---

## 1. Estilo arquitetural

Adotar **Clean Architecture**, com separação clara de responsabilidades e dependências apontando para o núcleo (Domain).

### Regra de dependências

- `Domain` não depende de `Application`, `Infrastructure`, `Api`, Web ou Mobile.
- `Application` depende de `Domain` e de abstrações necessárias.
- `Infrastructure` implementa as interfaces definidas nas camadas internas.
- `Api` é o ponto de composição e exposição HTTP.
- Frontend (Angular) e Mobile (.NET MAUI) não acessam banco diretamente.
- Regras de negócio não podem existir exclusivamente no Angular/MAUI.
- O backend é a autoridade final das validações.

### Diagrama lógico

```text
Angular Web ───────┐
                   ├── HTTPS / REST ──> Backend API
.NET MAUI ─────────┘                         │
                                            ▼
                                      Application
                                            │
                                  ┌─────────┴─────────┐
                                  ▼                   ▼
                                Domain           Infrastructure
                                                      │
                                   ┌──────────────────┼────────────────┐
                                   ▼                  ▼                ▼
                                 MySQL           Serviço e-mail   Auditoria/Logs
```

---

## 2. Solução e projetos

```text
src/backend/
├── SGIAA.Domain/          # Entidades, agregados, VOs, enums, invariantes, exceções de domínio
├── SGIAA.Application/     # Casos de uso, DTOs, contratos, validações, orquestração, serviços de agenda
├── SGIAA.Infrastructure/  # EF Core, MySQL, repositórios, e-mail, auditoria, integrações externas
└── SGIAA.Api/             # Controllers, auth, middlewares, Swagger, health checks, CORS
```

### Responsabilidades por projeto

**Domain (deve conter / não deve conter):**
- Deve: entidades/agregados, objetos de valor, enums, regras e invariantes, exceções de domínio, interfaces de domínio quando fizerem sentido.
- Não deve: EF Core, controllers, DTOs de transporte HTTP, acesso a serviços externos, dependências de infraestrutura.

**Application:**
- Casos de uso explícitos e testáveis; Commands/Queries (ou organização equivalente); DTOs de aplicação; interfaces de repositório e serviços externos; validações de entrada; orquestração de transações; políticas de autorização de aplicação; serviços de geração e reorganização de calendário.

**Infrastructure:**
- `DbContext` e configurações EF Core; mapeamentos Fluent API; repositórios; migrations; serviço de e-mail; persistência de auditoria; integrações externas; resiliência/conexão.

**Api:**
- Controllers finos (validar contrato → invocar caso de uso → traduzir para HTTP); autenticação/autorização; registro de dependências; middlewares; tratamento padronizado de erros; Swagger/OpenAPI; health checks; CORS/HTTPS; versionamento.

---

## 3. Módulos de aplicação

Módulos mínimos (organizar por domínios funcionais, mantendo camadas separadas):

1. Identidade e acesso
2. Usuários, perfis e permissões
3. Instrutores
4. Qualificações do instrutor
5. Disponibilidade
6. Cursos
7. Módulos acadêmicos
8. Disciplinas
9. Aptidão instrutor-disciplina
10. Ambientes
11. Turmas
12. Períodos letivos
13. Agenda e programações
14. Encontros/aulas
15. Agendamento automático
16. Reorganização inteligente
17. Feriados e recessos
18. Comunicação por e-mail
19. Auditoria e histórico

Serviços de domínio/aplicação sugeridos (nomes de referência):

`CalendarGenerationService`, `CalendarReorganizationService`, `ScheduleConflictValidator`, `InstructorEligibilityService`, `InstructorAvailabilityService`, `RoomAvailabilityService`, `AcademicSequenceValidator`, `WorkloadCalculator`, `AuditService`, `EmailPreparationService`, `EmailDispatchService`.

---

## 4. Convenções de nomenclatura e código

### C#/.NET
- PascalCase: classes, métodos, propriedades, enums, membros públicos.
- camelCase: variáveis locais e parâmetros.
- Interfaces com prefixo `I`.
- Uma classe principal por arquivo (salvo exceções justificadas).
- Métodos assíncronos com sufixo `Async`.
- Não expor entidades de domínio diretamente em respostas HTTP.

### Angular/TypeScript
- PascalCase: classes, interfaces, tipos, enums.
- camelCase: propriedades, variáveis, métodos.
- kebab-case nos nomes de arquivos.
- Componentes/serviços organizados por domínio/feature.
- Sem lógica de negócio em componentes.

### MySQL
- `snake_case` para tabelas e colunas.
- Nomes descritivos, sem abreviações ambíguas.
- PKs/FKs padronizadas; índices a partir de consultas reais.

### API REST
- Recursos no plural; URLs em kebab-case; verbos HTTP semânticos; versionamento; contratos de entrada/saída explícitos.

### Git
- Conventional Commits: `feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `build:`, `ci:`, `chore:`.

---

## 5. Preparação para múltiplas unidades

Não implementar o módulo de unidades na v1. Evitar decisões que impeçam:
- Instrutor associado a múltiplas unidades.
- Cursos ofertados por unidade.
- Disponibilidade por unidade.
- Ambientes por unidade.
- Agenda filtrada por unidade.

Pontos de extensão, se criados, devem ser documentados com o motivo, sem complexidade prematura.

---

## 6. ADRs relacionados

- `ADR-001` — Matriz de versões (com Emenda 1: provedor MySQL).
- `ADR-002` — Mecanismo de autenticação (JWT + refresh token).
- `ADR-003` — Modelagem de qualificações.
- `ADR-004` — Abstração de provedores de login.
- `ADR-005` — Unidade do intervalo entre disciplinas (bloqueado).
- `ADR-006` — Período insuficiente para carga horária (bloqueado).
