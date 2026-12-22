# ESPECIFICAÇÃO TÉCNICA --- SISTEMA DE GESTÃO DE INSTRUTORES E AGENDA ACADÊMICA

**Versão:** 2.0\
**Documento funcional de referência:** Documentação Funcional 1.4\
**Tipo:** Especificação técnica e diretrizes de implementação\
**Status:** Base técnica para implementação; decisões numéricas e itens
pendentes devem ser registrados antes de serem fechados.

------------------------------------------------------------------------

## 1. Finalidade e autoridade dos documentos

Esta especificação orienta a implementação técnica do Sistema de Gestão
de Instrutores e Agenda Acadêmica.

A **Documentação Funcional 1.4** é a fonte de verdade para
comportamento, requisitos e regras de negócio. Este documento define
arquitetura, organização, responsabilidades técnicas, persistência,
APIs, segurança, testes, infraestrutura e critérios de qualidade.

Em caso de divergência: 1. Não alterar silenciosamente o requisito
funcional. 2. Identificar a divergência entre código, documentação
funcional e esta especificação. 3. Registrar impacto e alternativas. 4.
Solicitar decisão quando houver mudança de comportamento. 5. Atualizar
os documentos somente após aprovação.

O agente deve ler os dois documentos integralmente antes de iniciar a
implementação.

## 2. Diretrizes obrigatórias para o agente

Antes de escrever código: - Inspecionar o repositório, a solução, os
projetos, os arquivos de configuração e os padrões já existentes. -
Verificar se há implementação parcial ou completa de cada
funcionalidade. - Identificar dependências, convenções, componentes
reutilizáveis e testes existentes. - Elaborar plano de implementação
incremental. - Não recriar funcionalidades existentes. - Não substituir
arquitetura funcional sem análise e justificativa. - Não inventar
endpoints, contratos, entidades ou regras que contrariem a
documentação. - Não introduzir dependências sem necessidade. - Não
armazenar segredos no código ou no repositório. - Não marcar tarefa como
concluída sem executar os testes aplicáveis.

Se o repositório estiver vazio, criar a estrutura definida neste
documento. Se já houver estrutura, adaptá-la preservando o que estiver
correto e documentando desvios relevantes.

## 3. Stack tecnológica

### 3.1 Tecnologias definidas

  Camada                         Tecnologia
  ------------------------------ -----------------------
  Backend                        .NET Web API
  Frontend Web                   Angular
  Aplicação Mobile               .NET MAUI
  Banco de dados                 MySQL
  Persistência .NET              Entity Framework Core
  Contêineres                    Docker
  Orquestração local/ambientes   Docker Compose
  Versionamento                  GitHub
  CI/CD                          GitHub Actions

### 3.2 Política de versões

A matriz numérica definitiva ainda não foi aprovada.

O agente deverá: - Utilizar versões estáveis e oficialmente
suportadas. - Priorizar versões LTS quando disponíveis e adequadas. -
Não utilizar Preview, Beta ou Release Candidate em produção. - Verificar
compatibilidade entre .NET, ASP.NET Core, EF Core, provedor MySQL,
Angular, Node.js, .NET MAUI, SDKs e bibliotecas. - Evitar tecnologias e
versões descontinuadas. - Fixar versões de SDKs e dependências nos
arquivos apropriados. - Registrar a matriz escolhida em documentação e
arquivos de configuração. - Não escolher versões incompatíveis apenas
por serem as mais recentes.

A escolha concreta deve ser registrada como decisão técnica/ADR antes de
consolidar o ambiente.

## 4. Arquitetura geral

Adotar **Clean Architecture**, com separação clara de responsabilidades
e dependências apontando para o núcleo da aplicação.

### 4.1 Componentes

-   **Backend API:** expõe endpoints REST, autentica usuários, aplica
    autorização, coordena casos de uso e valida regras.
-   **Domain:** entidades, objetos de valor, enums, invariantes e regras
    centrais do domínio.
-   **Application:** casos de uso, contratos, DTOs, serviços de
    aplicação, validações de entrada e interfaces necessárias.
-   **Infrastructure:** EF Core, MySQL, repositórios, serviços externos,
    e-mail, auditoria técnica e implementações de interfaces.
-   **Frontend Angular:** interface Web, formulários, agenda, consultas
    e comunicação com API.
-   **Mobile .NET MAUI:** interface móvel simplificada, consumindo a
    mesma API.
-   **MySQL:** persistência relacional central.
-   **Docker/Compose:** execução dos serviços de backend, frontend e
    banco em ambientes aplicáveis.

### 4.2 Regra de dependências

-   Domain não depende de Application, Infrastructure, API, Angular ou
    MAUI.
-   Application depende de Domain e abstrações necessárias.
-   Infrastructure implementa interfaces definidas nas camadas internas.
-   API é o ponto de composição e exposição HTTP.
-   Frontend e Mobile não acessam banco de dados diretamente.
-   Regras de negócio não podem existir exclusivamente no Angular ou no
    MAUI.
-   O backend deve ser a autoridade final das validações.

### 4.3 Diagrama lógico

``` text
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

## 5. Organização sugerida do repositório

A estrutura abaixo é uma referência. Se o repositório já possuir
organização equivalente, preservar a estrutura existente e documentar
diferenças.

``` text
/
├── docs/
│   ├── functional/
│   │   └── documentacao-funcional-1.4.md
│   ├── technical/
│   │   └── especificacao-tecnica-2.0.md
│   ├── architecture/
│   ├── api/
│   ├── database/
│   ├── business-rules/
│   ├── adr/
│   └── deployment/
├── src/
│   ├── backend/
│   │   ├── GestaoAcademica.Domain/
│   │   ├── GestaoAcademica.Application/
│   │   ├── GestaoAcademica.Infrastructure/
│   │   └── GestaoAcademica.Api/
│   ├── web/
│   │   └── gestao-academica-web/
│   └── mobile/
│       └── GestaoAcademica.Mobile/
├── tests/
│   ├── GestaoAcademica.Domain.Tests/
│   ├── GestaoAcademica.Application.Tests/
│   ├── GestaoAcademica.Infrastructure.Tests/
│   └── GestaoAcademica.Api.Tests/
├── deploy/
│   ├── docker/
│   └── scripts/
├── .github/
│   └── workflows/
├── docker-compose.yml
├── .env.example
├── .gitignore
└── README.md
```

Nomes finais de solução e projetos devem respeitar o nome já
estabelecido no repositório, caso exista.

## 6. Convenções de nomenclatura e código

Adotar os padrões oficiais e mais comuns do ecossistema de cada
tecnologia.

### 6.1 C#/.NET

-   PascalCase: classes, métodos, propriedades, enums e membros
    públicos.
-   camelCase: variáveis locais e parâmetros.
-   Interfaces com prefixo `I`.
-   Uma classe principal por arquivo, salvo exceções justificadas.
-   Métodos assíncronos com sufixo `Async`.
-   Não expor entidades de domínio diretamente em respostas HTTP.

### 6.2 Angular/TypeScript

-   PascalCase: classes, interfaces, tipos e enums.
-   camelCase: propriedades, variáveis e métodos.
-   kebab-case nos nomes de arquivos, conforme convenções Angular.
-   Componentes e serviços organizados por domínio/funcionalidade.
-   Evitar componentes excessivamente grandes e lógica de negócio em
    componentes.

### 6.3 MySQL

-   `snake_case` para tabelas e colunas.
-   Nomes consistentes, descritivos e sem abreviações ambíguas.
-   Chaves primárias e estrangeiras padronizadas.
-   Índices definidos a partir de consultas e regras de integridade.

### 6.4 API REST

-   Recursos no plural.
-   URLs em kebab-case quando houver mais de uma palavra.
-   Verbos HTTP de acordo com semântica REST.
-   Versionamento de API quando definido no projeto.
-   Contratos de entrada e saída explícitos.

### 6.5 Git

Adotar Conventional Commits: - `feat:` - `fix:` - `refactor:` -
`test:` - `docs:` - `build:` - `ci:` - `chore:`

Não misturar convenções.

## 7. Backend --- responsabilidades por projeto

### 7.1 Domain

Deve conter: - Entidades e agregados. - Objetos de valor. - Enums. -
Regras e invariantes de domínio. - Exceções de domínio, quando
necessárias. - Interfaces de domínio somente quando fizer sentido para o
modelo.

Não deve conter: - Dependências de EF Core. - Controllers. - DTOs de
transporte HTTP. - Acesso direto a serviços externos. - Dependências de
infraestrutura.

### 7.2 Application

Deve conter: - Casos de uso. - Commands/Queries ou organização
equivalente adotada no repositório. - DTOs de aplicação. - Interfaces de
repositório e serviços externos. - Validações de entrada. - Orquestração
de transações. - Políticas de autorização de aplicação, quando
apropriado. - Serviços para geração e reorganização de calendário.

Os casos de uso devem ser explícitos e testáveis. Evitar serviços
genéricos que concentrem todos os módulos.

### 7.3 Infrastructure

Deve conter: - DbContext e configurações EF Core. - Mapeamentos Fluent
API. - Repositórios. - Migrations. - Implementação do serviço de
e-mail. - Implementação de persistência de auditoria. - Integrações
externas. - Configurações de conexão e resiliência.

### 7.4 API

Deve conter: - Controllers ou endpoints. - Configuração de autenticação
e autorização. - Registro de dependências. - Middlewares. - Tratamento
padronizado de erros. - Swagger/OpenAPI. - Health checks. - Configuração
de CORS e HTTPS. - Versionamento, se adotado.

Controllers devem ser finos: validar contrato, invocar caso de uso e
traduzir resultado para HTTP.

## 8. Domínios e módulos de aplicação

Organizar a solução por domínios funcionais, mantendo separação de
camadas.

Módulos mínimos: 1. Identidade e acesso. 2. Usuários, perfis e
permissões. 3. Instrutores. 4. Qualificações do instrutor. 5.
Disponibilidade. 6. Cursos. 7. Módulos acadêmicos. 8. Disciplinas. 9.
Aptidão instrutor-disciplina. 10. Ambientes. 11. Turmas. 12. Períodos
letivos. 13. Agenda e programações. 14. Encontros/aulas. 15. Agendamento
automático. 16. Reorganização inteligente. 17. Feriados e recessos. 18.
Comunicação por e-mail. 19. Auditoria e histórico.

Evitar acoplamento entre módulos. A lógica de agenda deve consumir
contratos dos módulos de instrutores, aptidão, disponibilidade,
ambientes, turmas e estrutura acadêmica.

## 9. Modelo lógico de dados --- referência inicial

O modelo abaixo representa entidades e relações conceituais. O agente
deve verificar o repositório e produzir o modelo físico definitivo,
migrations, índices e restrições. Não tratar os nomes abaixo como
imposição de esquema já existente.

### 9.1 Identidade e autorização

-   `usuario`
-   `perfil`
-   `permissao`
-   `usuario_perfil`
-   `perfil_permissao` ou associação equivalente
-   `usuario_permissao`, se forem necessárias permissões individuais
-   Entidades de sessão/refresh token, se o mecanismo de autenticação
    escolhido exigir

Regras: - Senhas armazenadas somente como hash seguro, nunca em texto
puro. - Tokens e credenciais não devem ser armazenados em logs. -
Permissões devem ser verificadas no backend. - Preparar extensão futura
para provedores externos sem acoplar regras de domínio ao provedor.

### 9.2 Instrutores

-   `instrutor`
-   `instrutor_formacao`
-   `instrutor_curso`
-   `instrutor_certificacao`
-   `instrutor_experiencia`
-   `instrutor_qualificacao`
-   `instrutor_disponibilidade`
-   `instrutor_disciplina_aptidao`

Uma implementação pode consolidar tipos de qualificação em estrutura
polimórfica ou tabelas especializadas, desde que mantenha os requisitos
de múltiplos registros e clareza do domínio. Registrar a decisão em ADR.

A aptidão deve ter vínculo explícito com instrutor e disciplina e status
pendente/apto/não apto. Não derivar aptidão automaticamente da formação.

### 9.3 Estrutura acadêmica

-   `curso`
-   `modulo`
-   `disciplina`
-   `disciplina_sequencia` ou atributo/associação equivalente

Relações: - Curso possui módulos. - Módulo pertence a um curso. - Módulo
possui disciplinas. - Disciplina pertence a um módulo. - Sequência
acadêmica é opcional e deve ser representada sem obrigar todas as
disciplinas a participar.

### 9.4 Ambientes

-   `ambiente`
-   `ambiente_recurso`
-   `recurso`

A capacidade máxima deve ser numérica e validada contra a quantidade de
alunos da turma quando o ambiente estiver informado.

### 9.5 Turmas e períodos

-   `turma`
-   `periodo_letivo` (opcional)
-   associação entre turma e período letivo, quando aplicável

A turma armazena quantidade de alunos, sem cadastro individual na
primeira versão.

### 9.6 Agenda

Entidades conceituais: - `programacao` - `programacao_disciplina` ou
estrutura equivalente para representar a alocação por disciplina da
turma. - `encontro` - `encontro_historico` - `feriado_recesso` -
`reorganizacao_calendario` ou registro de operação equivalente.

A modelagem deve distinguir: - A programação/planejamento. - Cada
encontro individual. - A situação de execução de cada encontro. - O
histórico de alterações. - Os recursos efetivamente associados a cada
encontro.

Uma disciplina em turmas diferentes deve gerar programações
independentes.

### 9.7 E-mail e auditoria

-   `email_envio`
-   `email_envio_tentativa`, se for necessário separar solicitação e
    tentativas.
-   `auditoria_evento`

O histórico de tentativa não pode ser sobrescrito por reenvio. A
auditoria deve armazenar ator, data/hora, módulo, operação,
identificador do registro, valores anteriores/novos quando aplicável,
resultado e origem Web/Mobile.

### 9.8 Integridade e histórico

-   Preferir inativação a exclusão física quando houver histórico ou
    referência operacional.
-   Definir chaves estrangeiras e restrições de integridade.
-   Usar transações em operações que alterem múltiplos registros.
-   Definir índices para consultas da agenda por período, instrutor,
    turma, disciplina e ambiente.
-   Não armazenar segredos, senhas ou tokens em tabelas de auditoria.
-   Definir política de exclusão/retensão somente após decisão de
    negócio e requisitos legais aplicáveis.

## 10. Casos de uso e serviços centrais

Casos de uso sugeridos: - Criar/editar instrutor. - Gerenciar
qualificações. - Gerenciar disponibilidade. - Avaliar aptidão de
instrutor para disciplina. - Criar/editar curso, módulo e disciplina. -
Gerenciar sequência de disciplinas. - Gerenciar ambiente. - Criar/editar
turma. - Gerenciar período letivo. - Criar programação. - Gerar
encontros automaticamente. - Consultar agenda. - Alterar encontro
individual. - Alterar encontros futuros de uma programação. - Alterar
situação de encontro. - Recalcular carga horária após geração. -
Reorganizar calendário. - Preparar prévia de e-mail. - Confirmar envio
manual de e-mail. - Consultar histórico/auditoria.

Serviços de domínio/aplicação sugeridos: - `CalendarGenerationService` -
`CalendarReorganizationService` - `ScheduleConflictValidator` -
`InstructorEligibilityService` - `InstructorAvailabilityService` -
`RoomAvailabilityService` - `AcademicSequenceValidator` -
`WorkloadCalculator` - `AuditService` - `EmailPreparationService` -
`EmailDispatchService`

Os nomes são referências. Reutilizar nomenclatura e abstrações
existentes no repositório quando adequadas.

## 11. Regras técnicas para cálculo do calendário

### 11.1 Entradas

O mecanismo de geração deve receber, no mínimo: - Turma. - Disciplinas a
programar e sua ordem. - Carga horária de cada disciplina. - Data
inicial. - Dias da semana selecionados. - Horário de início e término. -
Duração padrão e duração específica, quando houver. - Intervalo entre
disciplinas, se configurado e definido. - Datas/períodos sem aula. -
Instrutor e ambiente, quando informados.

### 11.2 Saídas

-   Prévia ordenada dos encontros.
-   Data e hora inicial/final de cada encontro.
-   Disciplina e turma associadas.
-   Instrutor/ambiente quando informados.
-   Duração de cada encontro.
-   Carga horária acumulada e restante por disciplina.
-   Avisos e conflitos encontrados.
-   Indicação de conclusão ou impossibilidade de completar o plano.

### 11.3 Algoritmo --- diretrizes

1.  Validar os parâmetros de entrada.
2.  Obter disciplinas e determinar ordem padrão ou personalizada.
3.  Validar a ordem personalizada contra a sequência acadêmica
    obrigatória.
4.  Para cada disciplina, obter carga horária e duração aplicável.
5.  Percorrer as datas a partir da data inicial.
6.  Considerar somente dias da semana selecionados.
7.  Ignorar feriados e recessos cadastrados.
8.  Calcular duração do encontro sem exceder a carga horária restante.
9.  Permitir último encontro reduzido quando a carga não for divisível
    pela duração padrão.
10. Ao completar a carga horária da disciplina, iniciar a próxima no
    próximo dia selecionado disponível, observando eventual intervalo
    configurado.
11. Validar sequência acadêmica e períodos.
12. Validar instrutor e ambiente somente quando informados.
13. Gerar uma prévia sem persistir alterações definitivas.
14. Persistir somente após confirmação da coordenação e validações
    finais.

**Importante:** não escolher automaticamente instrutor, ambiente ou
horário. O horário informado pela coordenação deve ser preservado. O
cálculo automático refere-se à distribuição temporal dos encontros nos
dias selecionados e à carga horária.

### 11.4 Exemplo de carga não divisível

Carga: 31 horas. Duração padrão: 3 horas.

Resultado esperado: - 10 encontros de 3 horas. - 1 encontro final de 1
hora. - Total exato: 31 horas.

### 11.5 Feriados e recessos

-   Manter cadastro de datas e intervalos sem aula.
-   O gerador deve ignorar dias bloqueados.
-   Avançar para o próximo dia da semana selecionado.
-   Não contabilizar data bloqueada como encontro.
-   Preservar carga horária total.

### 11.6 Duração variável

-   Resolver a duração aplicável por disciplina.
-   Se houver duração específica, ela prevalece sobre a duração padrão
    geral, conforme regra funcional.
-   Permitir ajuste pela coordenação antes da confirmação.
-   Persistir a duração efetiva de cada encontro para manter histórico e
    reprodutibilidade.

### 11.7 Intervalo entre disciplinas

O intervalo é opcional e não integra carga horária. A unidade (dias
corridos ou dias selecionados) permanece pendente. Isolar a regra em
componente configurável para que a decisão futura não exija reescrever o
gerador. Não assumir unidade antes da decisão.

### 11.8 Limite do período

A política quando o período não comportar a carga horária é pendente. O
gerador deve detectar e apresentar a insuficiência, sem truncar carga
horária nem estender automaticamente o período. A confirmação desse
comportamento depende de decisão formal.

## 12. Validação de conflitos

A validação deve ser centralizada no backend e reutilizada por: -
Criação de programação. - Geração automática. - Alteração individual. -
Alteração de encontros futuros. - Troca de instrutor. - Troca de
ambiente. - Reorganização. - Recálculo de carga horária.

### 12.1 Intervalos de tempo

Usar intervalos de data/hora consistentes e comparar sobreposição total
e parcial. Para intervalos semiabertos `[início, fim)`, duas aulas
consecutivas em que a primeira termina exatamente quando a segunda
começa não se sobrepõem. Confirmar essa convenção na implementação e
cobri-la por testes.

### 12.2 Instrutor

Se informado: - Validar existência e situação ativa. - Validar aptidão
para a disciplina. - Validar disponibilidade em cada ocorrência. -
Consultar outros encontros do mesmo instrutor. - Rejeitar
sobreposição. - Considerar todas as ocorrências, inclusive datas
futuras.

Se não informado, não aplicar essas validações e não selecionar
instrutor.

### 12.3 Ambiente

Se informado: - Validar existência e situação ativa. - Validar
disponibilidade. - Verificar conflitos de horário com outros encontros
no mesmo ambiente. - Validar capacidade contra quantidade de alunos. -
Executar para todas as ocorrências.

Se não informado, não aplicar validação de ocupação/capacidade.

### 12.4 Independência de recursos

Conflito de instrutor e conflito de ambiente são verificações
independentes. A ausência de um recurso não desativa a verificação do
outro.

### 12.5 Resposta de conflito

A API deve devolver erros estruturados, identificando: - Tipo do
conflito. - Data/horário afetado. - Recurso envolvido. - Motivo. -
Orientação de correção, quando possível.

Não confirmar operação com conflito obrigatório.

## 13. Alterações, recálculos e transações

### 13.1 Alteração individual

-   Modificar somente o encontro selecionado.
-   Não alterar os demais encontros automaticamente.
-   Validar recursos e regras acadêmicas.
-   Registrar histórico e auditoria.

### 13.2 Alteração de encontros futuros

-   Identificar claramente o conjunto de encontros afetados.
-   Preservar encontros realizados.
-   Recalcular/alterar somente o escopo futuro autorizado.
-   Exibir prévia antes da confirmação quando a operação afetar
    múltiplos encontros.
-   Revalidar conflitos.

### 13.3 Alteração de carga horária após geração

-   Executar simulação/recálculo.
-   Preservar encontros realizados.
-   Recalcular somente encontros futuros.
-   Revalidar instrutor, aptidão, disponibilidade, ambiente, capacidade
    e conflitos.
-   Apresentar prévia e solicitar confirmação.
-   Registrar auditoria.
-   Aplicar em transação.
-   Se qualquer validação obrigatória falhar, fazer rollback integral.

### 13.4 Reorganização inteligente

-   Exigir `CALENDARIO_REORGANIZAR_PERIODOS`.
-   Calcular todos os impactos antes de gravar.
-   Recalcular encontros, e não apenas deslocar datas.
-   Preservar carga horária prevista, salvo autorização expressa.
-   Preservar encontros realizados.
-   Respeitar sequência acadêmica.
-   Revalidar todos os recursos.
-   Apresentar prévia consolidada.
-   Aplicar em transação única ou estratégia equivalente com atomicidade
    garantida.
-   Em falha, não deixar alterações parciais.
-   Registrar usuário, instante, motivo, escopo, valores
    anteriores/novos e resultado.

**Implementação atual (API):**

-   `CalendarReorganizationService` planeja a cadeia (programação +
    disciplinas subsequentes da turma, pela ordem de `DisciplinaSequencia`)
    via `CalendarGenerationService.RecalcularPreviaAsync` e grava em
    transação única aberta por `IUnitOfWork` (`BeginTransactionAsync` /
    `CommitAsync` / `RollbackAsync`), incluindo o evento de auditoria.
-   Concorrência otimista pelo token `programacao.versao` (409 em
    alteração simultânea) e idempotência pelo cabeçalho `Idempotency-Key`
    (tabela `idempotencia_requisicao`).
-   Encontros realizados, cancelados e fixos (`encontro.fixo`) são
    preservados; o recálculo bloqueia datas de cancelados e fixos.
-   Cancelamento de encontro (`POST /encontros/{id}/situacao`) e
    remanejamento manual (`PUT /encontros/{id}`) disparam a reorganização
    da cadeia na mesma transação.

## 14. Autenticação e autorização

### 14.1 Autenticação

-   Login e senha próprios na primeira versão.
-   Utilizar mecanismo moderno e seguro de hash de senha, com salt e
    parâmetros adequados.
-   Nunca armazenar senha em texto puro.
-   Implementar política de expiração/renovação de sessão ou tokens de
    forma segura.
-   Proteger endpoints autenticados.
-   Prever futura integração com Google e Microsoft por abstração de
    provedor.

A tecnologia concreta de token/sessão deve ser escolhida conforme
arquitetura e necessidades Web/Mobile, registrada em ADR e implementada
com bibliotecas oficiais e suportadas.

### 14.2 Autorização

-   RBAC por perfis e permissões configuráveis.
-   Verificação no backend em toda operação protegida.
-   Não confiar em esconder botões no frontend como mecanismo de
    segurança.
-   Criar permissão específica `CALENDARIO_REORGANIZAR_PERIODOS`.
-   Criar permissões para operações sensíveis, como administração de
    usuários, alteração de aptidão, envio de e-mail e auditoria.
-   Garantir que Mobile e Web obedeçam à mesma política.

## 15. API REST

### 15.1 Diretrizes

-   API consumida por Angular e .NET MAUI.
-   HTTPS obrigatório fora de ambiente local controlado.
-   Contratos DTO independentes das entidades EF.
-   Paginação, ordenação e filtros para listagens.
-   Validação de entrada no backend.
-   Respostas de erro padronizadas.
-   Documentação OpenAPI/Swagger.
-   Versionamento de contrato quando necessário.
-   Não expor entidades internas ou dados sensíveis.

### 15.2 Recursos esperados

A lista abaixo é uma referência de recursos, não um contrato fechado. O
agente deve mapear os casos de uso existentes e definir endpoints
consistentes, sem duplicação.

  -----------------------------------------------------------------------------------
  Recurso                                         Operações esperadas
  ----------------------------------------------- -----------------------------------
  `/api/v1/auth`                                  Login, renovação e logout conforme
                                                  mecanismo adotado

  `/api/v1/usuarios`                              Administração de usuários

  `/api/v1/perfis`                                Perfis e permissões

  `/api/v1/instrutores`                           CRUD lógico, consulta e filtros

  `/api/v1/instrutores/{id}/qualificacoes`        Gerenciar qualificações

  `/api/v1/instrutores/{id}/disponibilidades`     Gerenciar disponibilidade

  `/api/v1/instrutores/{id}/aptidoes`             Consultar e avaliar aptidões

  `/api/v1/cursos`                                Cursos

  `/api/v1/modulos`                               Módulos

  `/api/v1/disciplinas`                           Disciplinas e sequência

  `/api/v1/ambientes`                             Ambientes e recursos

  `/api/v1/turmas`                                Turmas

  `/api/v1/periodos-letivos`                      Períodos letivos

  `/api/v1/feriados-recessos`                     Datas sem aula

  `/api/v1/agenda`                                Consulta da agenda e filtros

  `/api/v1/programacoes`                          Criar e consultar programações

  `/api/v1/programacoes/{id}/gerar-previa`        Simular geração automática

  `/api/v1/programacoes/{id}/confirmar-geracao`   Confirmar geração após validação

  `/api/v1/encontros/{id}`                        Consultar/alterar encontro

  `/api/v1/encontros/{id}/historico`              Consultar histórico

  `/api/v1/programacoes/{id}/recalcular-previa`   Simular recálculo

  `/api/v1/agenda/reorganizacoes/previa`          Simular reorganização

  `/api/v1/agenda/reorganizacoes/confirmar`       Confirmar reorganização

  `/api/v1/emails/previa`                         Preparar prévia de e-mail

  `/api/v1/emails/enviar`                         Confirmar envio manual

  `/api/v1/auditoria`                             Consultar auditoria conforme
                                                  permissão
  -----------------------------------------------------------------------------------

O agente deve ajustar os endpoints ao padrão efetivo da solução,
registrar contratos e evitar criar rotas redundantes.

### 15.3 Operações de prévia e confirmação

Operações que gerem múltiplas alterações devem separar: -
Simulação/prévia. - Confirmação.

A confirmação deve revalidar as condições relevantes para evitar que
alterações concorrentes invalidem uma prévia antiga. Não confiar
cegamente em dados de simulação armazenados no cliente.

## 16. Frontend Web --- Angular

### 16.1 Responsabilidades

-   Interface completa de gestão.
-   Login e controle visual de acesso.
-   Cadastros e consultas.
-   Agenda acadêmica diária, semanal e mensal.
-   Filtros combináveis.
-   Formulários de programação.
-   Prévia e confirmação de geração automática.
-   Prévia e confirmação de recálculo/reorganização.
-   Consulta de histórico.
-   Prévia e confirmação de envio manual de e-mail.
-   Mensagens claras de validação e conflito.

### 16.2 Organização sugerida

Organizar por funcionalidades/domínios, por exemplo: - `core/`:
autenticação, interceptors, guards, configuração global. - `shared/`:
componentes, pipes, diretivas e utilitários reutilizáveis. -
`features/instrutores/` - `features/cursos/` - `features/disciplinas/` -
`features/ambientes/` - `features/turmas/` - `features/agenda/` -
`features/usuarios/` - `features/auditoria/` - `features/comunicacao/`

Adaptar à estrutura existente se houver padrão estabelecido.

### 16.3 Regras de interface

-   Não duplicar regras de negócio no frontend.
-   Validar campos para melhorar experiência, mas considerar sempre a
    validação do backend como definitiva.
-   Exibir conflitos com data, horário e recurso.
-   Não confirmar alterações em lote sem prévia e confirmação explícita.
-   Não permitir que usuários sem permissão acionem operações
    protegidas.
-   A agenda deve permitir filtros combinados e navegação entre dia,
    semana e mês.
-   Interfaces responsivas e acessíveis.

## 17. Mobile --- .NET MAUI

### 17.1 Responsabilidades

-   Aplicação simplificada para coordenação e usuários autorizados.
-   Consumo exclusivo da API backend.
-   Autenticação segura.
-   Consulta e operação da agenda conforme permissões.
-   Consulta de instrutores, turmas e encontros conforme escopo
    autorizado.
-   Reorganização inteligente para usuários com permissão específica.
-   Exibição de prévias e confirmação de operações que alterem múltiplos
    encontros.

### 17.2 Arquitetura

-   Adotar MVVM.
-   Separar Views, ViewModels, serviços de API e modelos de
    apresentação.
-   Centralizar chamadas HTTP em serviços.
-   Tratar indisponibilidade de rede e expiração de sessão.
-   Não acessar MySQL diretamente.
-   Não implementar regras de conflito localmente como autoridade.
-   Não disponibilizar funções a instrutores na primeira versão.

### 17.3 Escopo pendente

O envio de e-mail no Mobile e o conjunto exato de cadastros/alterações
liberados além do escopo de agenda ainda não estão definidos. Não
assumir que todos os recursos Web estarão no Mobile.

## 18. E-mail

-   Implementar serviço de e-mail na Infrastructure.
-   O envio deve ocorrer somente após ação manual e confirmação do
    usuário.
-   Preparar a mensagem a partir dos dados atuais da programação.
-   Permitir revisão de destinatário, endereço, assunto e conteúdo antes
    do envio.
-   Registrar cada tentativa, inclusive falhas.
-   Reenvio cria novo registro.
-   Credenciais devem vir de secret manager/variáveis protegidas, nunca
    do código-fonte.
-   Implementar timeout, tratamento de falhas e logs sem segredos.
-   Não criar gatilhos automáticos de envio.

## 19. Auditoria e logging

### 19.1 Auditoria de negócio

Registrar eventos definidos na Documentação Funcional 1.4. Sempre que
aplicável: - Usuário. - Data/hora UTC. - Módulo. - Operação. - Entidade
e identificador. - Valores anteriores/novos. - Resultado. - Origem
Web/Mobile. - Correlação da requisição/operação.

### 19.2 Logging técnico

-   Utilizar logging estruturado.
-   Correlacionar logs com requisições.
-   Separar log técnico de auditoria de negócio.
-   Não registrar senhas, tokens, cookies, chaves, segredos ou conteúdo
    sensível desnecessário.
-   Definir níveis de log apropriados.
-   Registrar exceções sem expor detalhes internos ao cliente.

### 19.3 Proteção

-   Usuários comuns não podem alterar ou excluir registros de auditoria.
-   Aplicar autorização específica para consulta.
-   Garantir integridade e rastreabilidade.

## 20. Banco de dados e persistência

### 20.1 MySQL

-   Utilizar MySQL como banco relacional central.
-   Definir versão estável compatível com a versão do provedor EF Core
    escolhida.
-   Usar migrations versionadas.
-   Mapear explicitamente relacionamentos e restrições.
-   Criar índices conforme consultas reais.
-   Usar transações nas operações de geração, recálculo e reorganização.
-   Definir estratégia de backup e restauração por ambiente.

### 20.2 Entity Framework Core

-   Entidades de domínio não devem depender do EF Core.
-   Configurações de mapeamento devem ficar na Infrastructure.
-   Evitar lazy loading implícito quando puder gerar consultas
    imprevisíveis.
-   Evitar N+1.
-   Projetar consultas para DTOs quando adequado.
-   Usar concorrência otimista ou estratégia equivalente nas operações
    em que alterações simultâneas possam invalidar prévias.
-   Não executar migrations automaticamente em produção sem estratégia
    controlada.

### 20.3 Consistência transacional

Operações que devem ser atômicas: - Confirmação da geração de
programação. - Recálculo de encontros após mudança de carga horária. -
Reorganização de calendário. - Alteração em lote de encontros futuros.

A validação deve ocorrer antes da gravação definitiva ou dentro de
transação com rollback garantido. Em caso de falha, nenhuma parte da
operação pode permanecer aplicada.

## 21. Docker e ambientes

### 21.1 Serviços containerizados

Docker Compose deverá orquestrar, conforme o ambiente: - Backend API. -
Frontend Angular servido por servidor HTTP apropriado. - MySQL.

A aplicação .NET MAUI será compilada e distribuída como aplicativo
nativo, não como container. Ela consome a API.

### 21.2 Requisitos

-   Dockerfiles separados para backend e frontend.
-   Imagem oficial e suportada do MySQL.
-   Volume persistente para dados do banco.
-   Rede interna entre serviços.
-   Health checks.
-   Variáveis de ambiente.
-   `.env.example` sem segredos reais.
-   Usuário do container com privilégio mínimo sempre que possível.
-   Separação de configurações de desenvolvimento, homologação e
    produção.
-   Não publicar a porta do banco em produção sem necessidade.
-   Não armazenar dados persistentes apenas na camada efêmera do
    container.

### 21.3 Ambientes

Manter configuração distinta para: - Desenvolvimento. - Homologação. -
Produção.

Credenciais, strings de conexão, chaves e senhas devem ser fornecidas
por mecanismos seguros do ambiente.

## 22. GitHub e CI/CD

### 22.1 Repositório

-   Versionar código, documentação, migrations e arquivos de
    configuração não secretos.
-   Não versionar `.env` com credenciais.
-   Manter `.gitignore` adequado para .NET, Angular, MAUI, IDEs e
    Docker.
-   Utilizar branches e pull requests conforme política do projeto.
-   Commits no padrão Conventional Commits.

### 22.2 GitHub Actions

Criar workflows para: 1. Restore de dependências. 2. Build backend. 3.
Testes backend. 4. Instalação e build Angular. 5. Testes frontend
disponíveis. 6. Build MAUI para plataformas-alvo configuradas. 7.
Análise estática/lint quando aplicável. 8. Publicação de artefatos. 9.
Deploy para ambientes autorizados, com secrets e aprovações.

Não executar deploy de produção sem configuração explícita de ambiente,
credenciais e aprovação.

## 23. Segurança

Requisitos mínimos: - HTTPS. - Hash seguro de senhas. - Autorização no
backend. - Validação de entrada. - Proteção contra exposição de dados. -
CORS restrito aos domínios autorizados. - Segredos fora do código. -
Dependências atualizadas e verificadas. - Logs sem credenciais. - Rate
limiting em endpoints sensíveis quando apropriado. - Tratamento de erros
sem stack trace para o cliente. - Princípio do menor privilégio. -
Proteção dos endpoints de auditoria e reorganização. - Revisão de
segurança antes de produção.

## 24. Testes e qualidade

### 24.1 Testes unitários

Cobrir: - Cálculo de carga horária. - Encontro final reduzido. - Dias
selecionados. - Feriados e recessos. - Duração específica por
disciplina. - Sequência acadêmica. - Validação de aptidão. -
Disponibilidade do instrutor. - Conflitos de sobreposição. - Capacidade
e conflitos de ambiente. - Preservação de aulas realizadas. -
Reorganização e rollback.

### 24.2 Testes de integração

Cobrir: - Persistência e relacionamentos. - Migrations. - Endpoints. -
Autenticação e autorização. - Transações. - Prévia e confirmação. -
Auditoria. - Serviço de e-mail com dependência substituída/mock em
testes.

### 24.3 Testes frontend e mobile

-   Componentes e formulários.
-   Guards e permissões visuais.
-   Filtros da agenda.
-   Exibição de conflitos.
-   Fluxo de prévia e confirmação.
-   Tratamento de erros de API.
-   Responsividade Web.
-   Navegação e estados de carregamento no Mobile.

### 24.4 Testes de regressão

Toda alteração em calendário deve executar testes dos cenários
existentes de geração, conflito, alteração, recálculo e reorganização.

### 24.5 Gates de qualidade

A implementação deverá passar por: 1. Architecture Gate. 2. Business
Rules Gate. 3. Database Gate. 4. Backend Gate. 5. Frontend Gate. 6.
Mobile Gate. 7. Security Gate. 8. Performance Gate. 9. Tests Gate. 10.
Documentation Gate. 11. Deployment Gate.

Falha crítica em gate obrigatório impede considerar a entrega concluída.

## 25. Observabilidade e operação

-   Disponibilizar health checks da API e dependências essenciais.
-   Monitorar falhas de integração com MySQL e serviço de e-mail.
-   Correlacionar requisições e operações de agenda.
-   Registrar falhas de geração/reorganização com identificador de
    correlação.
-   Não expor dados pessoais desnecessários em logs.
-   Documentar procedimentos de backup, restore e recuperação.
-   Documentar configuração e inicialização local.

## 26. Preparação para múltiplas unidades

A primeira versão não implementa o módulo de unidades.

A arquitetura deve evitar decisões que impeçam: - Instrutor associado a
múltiplas unidades. - Cursos ofertados por unidade. - Disponibilidade
por unidade. - Ambientes por unidade. - Agenda filtrada por unidade.

Não criar telas ou regras operacionais de unidade sem requisito
aprovado. Se a modelagem inicial incluir pontos de extensão, documentar
o motivo e evitar complexidade prematura.

## 27. Ordem recomendada de implementação

A ordem abaixo respeita dependências funcionais e técnicas:

**Fase 0 --- Descoberta** - Inspecionar repositório. - Ler documentação
funcional e técnica. - Mapear estado atual. - Confirmar matriz de
versões. - Registrar ADRs necessários. - Identificar pendências
bloqueantes.

**Fase 1 --- Fundação** - Estrutura da solução. - Configuração de
ambientes. - Banco e migrations iniciais. - Autenticação/autorização. -
Tratamento de erros. - Logging e auditoria base. - CI inicial.

**Fase 2 --- Cadastros de base** - Usuários e permissões. - Instrutores
e qualificações. - Disponibilidade. - Cursos, módulos e disciplinas. -
Aptidão. - Ambientes. - Turmas e períodos letivos. - Feriados e
recessos.

**Fase 3 --- Agenda básica** - Programações. - Encontros individuais. -
Consultas e filtros. - Visualizações dia/semana/mês. - Alteração
individual. - Status e histórico.

**Fase 4 --- Regras avançadas** - Validação centralizada de conflitos. -
Sequência acadêmica. - Agendamento automático. - Prévia e confirmação. -
Duração variável e último encontro reduzido. - Recálculo de carga
horária.

**Fase 5 --- Reorganização** - Prévia consolidada. - Recalcular
encontros futuros. - Preservar aulas realizadas. - Transação/rollback. -
Permissão `CALENDARIO_REORGANIZAR_PERIODOS`. - Auditoria detalhada.

**Fase 6 --- Aplicações** - Completar interface Web. - Implementar
Mobile simplificado. - Garantir paridade de regras por meio da API.

**Fase 7 --- Comunicação e entrega** - Prévia e envio manual de e-mail
Web. - Histórico de tentativas. - Testes integrados. - Docker Compose. -
GitHub Actions. - Documentação de deploy.

A ordem poderá ser ajustada após análise do repositório, desde que
dependências e critérios de aceite sejam respeitados.

## 28. Critérios técnicos de conclusão

Uma funcionalidade só poderá ser considerada concluída quando: - O caso
de uso estiver implementado na camada correta. - A persistência estiver
mapeada e migrada. - A API possuir contrato consistente e autorização. -
Web/Mobile consumirem a API sem duplicar regras. - Testes aplicáveis
estiverem implementados e aprovados. - Logs e auditoria estiverem
adequados. - Documentação estiver atualizada. - Não houver segredo no
repositório. - O comportamento respeitar a Documentação Funcional 1.4.

A entrega geral exige: - Build backend aprovado. - Build Angular
aprovado. - Build MAUI para os alvos configurados aprovado. - Testes
aprovados. - Migrations verificadas. - Docker Compose validado. -
Workflows CI executados. - Gates de qualidade aprovados ou ressalvas
formalmente aceitas. - Pendências e limitações documentadas.

## 29. Pendências técnicas e funcionais

Não fechar por suposição:

  -----------------------------------------------------------------------
  ID                      Pendência               Orientação
  ----------------------- ----------------------- -----------------------
  PT-01                   Matriz numérica         Selecionar versões
                          definitiva de .NET,     estáveis compatíveis,
                          Angular, MAUI, MySQL e  registrar e fixar.
                          bibliotecas.            

  PT-02                   Unidade do intervalo    Isolar regra; aguardar
                          entre disciplinas: dias decisão funcional.
                          corridos ou dias        
                          selecionados.           

  PT-03                   Comportamento quando    Detectar insuficiência
                          período não comportar a e não truncar/estender
                          carga horária.          automaticamente.

  PT-04                   Regras para alteração   Preservar encontros
                          de horário/duração após realizados; não
                          aulas realizadas.       presumir efeitos
                                                  adicionais.

  PT-05                   Envio manual de e-mail  Não incluir como
                          pelo Mobile.            requisito obrigatório
                                                  até decisão.

  PT-06                   Escopo exato de         Implementar escopo
                          cadastros/alterações no mínimo definido e
                          Mobile.                 evoluir mediante
                                                  aprovação.

  PT-07                   Política detalhada de   Registrar proposta e
                          retenção de auditoria e submeter à decisão
                          dados pessoais.         responsável.

  PT-08                   Alvos/plataformas de    Confirmar plataformas
                          distribuição MAUI.      de publicação antes de
                                                  configurar pipeline
                                                  final.

  PT-09                   Provedor e configuração Definir por ambiente e
                          operacional do serviço  armazenar segredos de
                          de e-mail.              forma segura.

  PT-10                   Estratégia concreta de  Registrar ADR e
                          sessão/token e          garantir segurança
                          provedores futuros.     Web/Mobile.
  -----------------------------------------------------------------------

## 30. Entrega obrigatória do agente de implementação

Ao concluir cada etapa, o agente deve produzir relatório contendo:

### 30.1 Resumo

-   Objetivo implementado.
-   Escopo realizado.
-   Requisitos funcionais atendidos.

### 30.2 Análise do repositório

-   Estrutura encontrada.
-   Componentes reutilizados.
-   Divergências identificadas.
-   Decisões técnicas/ADRs.

### 30.3 Arquivos alterados

-   Arquivos criados.
-   Arquivos modificados.
-   Arquivos removidos, com justificativa.

### 30.4 Persistência e API

-   Entidades/tabelas/migrations.
-   Endpoints e contratos.
-   Permissões aplicadas.

### 30.5 Testes

-   Testes executados.
-   Resultado de build.
-   Falhas e limitações.
-   Cobertura relevante, quando disponível.

### 30.6 Qualidade e segurança

-   Gates executados e resultados.
-   Análise de segredos e dados sensíveis.
-   Riscos conhecidos.

### 30.7 Pendências

-   Decisões aguardadas.
-   Funcionalidades não implementadas.
-   Próximos passos.

O agente não deve declarar conclusão se houver falha crítica, teste
obrigatório não executado ou regra funcional implementada por suposição.

------------------------------------------------------------------------

**Fim da Especificação Técnica 2.0**
