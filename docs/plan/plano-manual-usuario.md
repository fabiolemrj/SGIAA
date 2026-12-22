# PLANO — MANUAL DO USUÁRIO (FRONTEND WEB E MOBILE) — SGIAA

**Versão:** 0.1 (rascunho para revisão)
**Data:** 2026-12-17
**Base normativa:**
- Documentação Funcional 1.4 (`docs/functional/documentacao-funcional-1.4.md`)
- Especificação Técnica 2.0 (`docs/techinical/especificacao-tecnica-2.0.md`)
- Regras de Negócio (`docs/business-rules/regras-negocio.md`)
- Contrato da API (`docs/api/contrato-api.md`)
- Documentação Mobile (`docs/mobile/documentacao-mobile.md`)
- Implementação real: `src/web/sgiaa-web` (Angular) e `src/mobile/SGIAA.Mobile` (.NET MAUI)

**Regra de precedência:** a Documentação Funcional 1.4 prevalece nas regras de negócio. O manual descreve a interface existente; qualquer divergência entre manual e sistema deve ser resolvida pela regra de negócio e corrigida no documento.

---

## 1. Objetivo e escopo

Produzir um **manual do usuário** em português para os módulos de **Frontend Web (Angular)** e **Mobile (.NET MAUI)** do SGIAA, orientado a tarefas, que permita a usuários autorizados (Administrador, Coordenação e Consulta) operar as telas sem depender de conhecimento técnico.

**Incluído no escopo:**
- Acesso, login, sessão e logout em cada plataforma.
- Todos os módulos navegáveis do Web e do Mobile listados na seção 4.
- Permissões de uso por perfil em cada operação sensível.
- Regras de negócio visíveis ao usuário (validações, conflitos, prévias, confirmações).
- Mensagens de erro recorrentes e como agir.
- Glossário, perguntas frequentes e limitações conhecidas.

**Fora do escopo:**
- Manual de instalação, deploy, arquitetura e operação técnica (permanecem na documentação existente).
- Manutenção de API, banco de dados e rotinas de administração de servidor.
- Uso por instrutores no Mobile (não previsto na v1).
- Funcionalidades futuras ainda não decididas (PT-06, PT-08, PF-04/PT-05).

---

## 2. Público-alvo e personas

| Persona | Acesso | Observações para o manual |
|---|---|---|
| Administrador | Web completo + Mobile | Gerencia usuários/perfis/permissões, auditoria e configurações. |
| Coordenação | Web + Mobile conforme permissões | Foco em cadastros, agenda, programações, reorganização e comunicação. |
| Consulta | Web + Mobile conforme permissões | Manual destaca visualização e bloqueios de ação. |
| Usuário do Mobile | Mobile | Acesso simplificado; sem instrutores e sem envio de e-mail na v1. |

O manual deve explicar **por que uma ação aparece desabilitada ou ausente**: a permissão vem do backend e é refletida na interface. Não depender do nome do perfil (permissões são configuráveis).

---

## 3. Estrutura proposta de diretório e arquivos

```text
docs/manual/
├── README.md                     # Visão geral, público-alvo e como navegar
├── sumario.md                    # Índice geral Web + Mobile
├── comum/
│   ├── primeiro-acesso.md        # Login, sessão, logout, alteração de senha
│   ├── permissoes.md             # Perfis x módulos x ações (web e mobile)
│   ├── glossario.md              # Termos do domínio (SGIAA)
│   ├── faq.md
│   └── problemas-comuns.md       # Mensagens, conflitos e soluções
├── web/
│   ├── visao-geral-web.md        # Navegação, menu lateral, layout responsivo
│   ├── inicio.md                 # Dashboard/atalhos
│   ├── instrutores.md            # Cadastro, disponibilidade, currículo, qualificações/aptidões
│   ├── cursos.md
│   ├── modulos.md
│   ├── disciplinas.md
│   ├── ambientes.md
│   ├── turmas.md
│   ├── periodos-letivos.md
│   ├── feriados-recessos.md
│   ├── programacoes.md           # Formulário, prévia de geração e recálculo
│   ├── agenda.md                 # Dia/Semana/Mês, filtros, encontro, situação, histórico
│   ├── reorganizacao.md          # Prévia e confirmação (permissão especial)
│   ├── usuarios.md               # Usuários, perfis, permissões, vínculos
│   ├── auditoria.md
│   ├── comunicacao.md            # E-mail manual (revisão e envio)
│   └── sobre.md
├── mobile/
│   ├── visao-geral-mobile.md     # Instalação, menu lateral, limitações
│   ├── login-e-inicio.md
│   ├── agenda.md                 # Calendário (Mês/Semana/Dia), Lista, filtros, evento
│   ├── programacoes.md           # Consulta, detalhes, reorganização
│   ├── cadastros-consulta.md     # Instrutores e Turmas (somente leitura, com filtros)
│   ├── sobre-e-licenca.md
│   └── solucao-problemas.md      # Rede, sessão expirada, HTTPS
└── assets/
    ├── web/                      # Capturas Web (nomes: web-<modulo>-<tela>-<nn>.png)
    └── mobile/                   # Capturas Mobile (nomes: mob-<tela>-<nn>.png)
```

---

## 4. Inventário de módulos e telas (base real do código)

### 4.1 Web (Angular)

Fonte: `src/web/sgiaa-web/src/app/app.routes.ts` e `core/layout/shell.component.ts`.

| Módulo | Telas/componentes principais | Ações esperadas |
|---|---|---|
| Acesso | Login | Autenticar, exibir erro, redirecionar. |
| Início | Dashboard | Atalhos e indicadores conforme permissão. |
| Instrutores | Lista, detalhes, formulário, disponibilidade, currículo, qualificações/aptidões | CRUD e avaliação de aptidão. |
| Cursos | Lista e formulário | CRUD. |
| Módulos | Lista e formulário | CRUD e vínculo com curso. |
| Disciplinas | Lista e formulário | CRUD, ordem/sequência quando aplicável. |
| Ambientes | Lista e formulário | CRUD. |
| Turmas | Lista e formulário | CRUD e vínculo de disciplinas/alunos conforme regra. |
| Períodos Letivos | Lista e formulário | CRUD e datas. |
| Feriados/Recessos | Lista e formulário | CRUD e remoção com confirmação. |
| Programações | Lista, formulário, prévia de geração, prévia de recálculo | Criar, gerar encontros, recalcular, abrir detalhes. |
| Agenda | Visualizações Dia/Semana/Mês, filtros, detalhes do encontro, edição, situação, histórico | Consultar, filtrar, alterar encontro, mudar situação. |
| Reorganização | Diálogo de prévia e confirmação | Somente com `CALENDARIO_REORGANIZAR_PERIODOS`. |
| Usuários | Usuários, perfis, permissões, vínculos, trocar senha | CRUD de usuários/perfis e atribuição de permissões. |
| Auditoria | Lista e detalhe | Consultar eventos e dados mínimos. |
| Comunicação | Tela de comunicação | Prévia, revisão e envio manual de e-mail (Sistema/Coordenação). |
| Sobre | Sobre o SGIAA | Versão, licença AGPL-3.0 e informações do sistema. |

### 4.2 Mobile (.NET MAUI)

Fonte: `src/mobile/SGIAA.Mobile/Views`, `AppShell.xaml` e `docs/mobile/documentacao-mobile.md`.

| Tela | Descrição para o manual |
|---|---|
| Login | Autenticação com e-mail/senha; restauração de sessão. |
| Início | Saudação, data atual e atalhos para Agenda, Programações, Instrutores e Turmas. |
| Agenda | Alternância Calendário/Lista, visões Mês/Semana/Dia, filtros e encontros. |
| Filtros da Agenda | Seleção de curso, disciplina, instrutor e turma; Limpar/Aplicar. |
| Detalhes do Encontro | Dados e acesso à programação. |
| Programações / Detalhes | Consulta com filtros (curso, disciplina, instrutor e turma) e reorganização conforme permissão. |
| Filtros de Programações | Seleção de curso, disciplina, instrutor e turma; Limpar/Aplicar. |
| Instrutores | Consulta somente leitura com filtros de busca e situação. |
| Filtros de Instrutores | Busca (nome, e-mail ou telefone) e situação (Ativo/Inativo); Limpar/Aplicar. |
| Turmas | Consulta somente leitura com filtros de busca, curso e situação. |
| Filtros de Turmas | Busca (código ou curso), curso e situação (Ativa/Concluída/Cancelada); Limpar/Aplicar. |
| Sobre / Licença AGPL-3.0 | Versão, direitos, licença e créditos; acesso pelo menu lateral. |
| Sair | Encerramento da sessão. |

**Diferenças que o manual deve deixar explícitas:**
- Mobile não possui cadastros completos nem envio de e-mail na v1.
- Mobile não atende instrutores.
- Renovação automática de token implementada: ao expirar/invalidar, o sistema tenta renovar via refresh token; se a renovação falhar, o usuário volta ao login.
- Funcionalidades dependem de permissão resolvida pelo backend; o app apenas exibe ou oculta ações.

---

## 5. Template padrão de cada seção do manual

Cada módulo deve seguir o mesmo roteiro:

1. **Título e objetivo** — o que o usuário consegue fazer.
2. **Quem pode usar** — permissões/perfis e restrições.
3. **Antes de começar** — pré-requisitos (cadastros necessários, permissão).
4. **Tela** — captura anotada com legenda numerada.
5. **Passo a passo** — etapas numeradas, verbos no imperativo, resultado esperado.
6. **Campos e regras** — tabela `Campo | Obrigatório | Regra exibida | Exemplo`.
7. **Prévias, confirmações e efeitos** — explicar o que muda após salvar/excluir/reorganizar.
8. **Erros e mensagens** — mensagem exibida → causa provável → ação.
9. **Dicas e limitações**.
10. **Referências** — links para regras de negócio e documentação técnica relacionadas.

---

## 6. Convenções editoriais

- Língua portuguesa (pt-BR), tom direto, sem jargão de implementação; explicar termos técnicos no glossário.
- Referir-se às telas com os nomes exatos exibidos na interface (ex.: **Programações**, **Feriados/Recessos**).
- Instruções no imperativo: “Clique em **Salvar**”, “Selecione a turma”.
- Destacar nomes de botões, menus e campos em **negrito**; caminhos de navegação como `Agenda > Filtros`.
- Não documentar detalhes internos (endpoints, tabelas, nomes de classes) no corpo do manual; no máximo em “Referências”.
- Mensagens do sistema reproduzidas literalmente, entre aspas ou blocos de código curtos.
- Capturas de tela com dados fictícios; nunca usar dados reais de usuários/instrutores.
- Toda imagem deve ter texto alternativo (acessibilidade) e legenda numerada.
- Datas em `dd/mm/aaaa`, horários em `HH:mm`.
- Numeração de versão do manual alinhada à versão do sistema documentado.

---

## 7. Plano de capturas de tela

- Produzir capturas apenas após a interface estar estável para a versão documentada.
- Padrão de nomes: `web-<modulo>-<tela>-<nn>.png` e `mob-<tela>-<nn>.png`.
- Resoluções: Web em 1440×900 (desktop) e uma captura responsiva por módulo principal; Mobile em retrato de dispositivo comum (ex.: 1080×2400) e, quando útil, paisagem/paisagem de tablet.
- Mascarar nomes/e-mails reais; usar massa de dados de demonstração.
- Checklist mínimo: Login, Início, cada lista, cada formulário, diálogos de confirmação/prévia/reorganização, estados vazios, estados de erro, telas de permissão negada e telas Sobre.
- Revisar capturas a cada release; registrar data da captura em `assets/README` ou na legenda.

---

## 8. Matriz de rastreabilidade

Criar uma tabela de controle no início da redação (pode ficar em `docs/manual/README.md` ou em planilha de trabalho):

| Módulo/Tela | Documento funcional (§) | Regra de negócio | Permissão exigida | Capítulo do manual | Capturas | Status |
|---|---|---|---|---|---|---|

Status sugeridos: `A documentar`, `Em redação`, `Em revisão`, `Validado`, `Bloqueado por pendência`.

Permissões a mapear com atenção especial:
- `CALENDARIO_REORGANIZAR_PERIODOS` (reorganização Web e Mobile).
- Operações de cadastro, exclusão, geração/recalculo de programação, alteração de encontro/situação.
- Gestão de usuários, perfis e permissões.
- Consulta de auditoria.
- Envio manual de e-mail (Web).

---

## 9. Fases de execução

| Fase | Entregável | Critério de saída |
|---|---|---|
| 1. Descoberta e inventário | Inventário validado de telas, ações, permissões e mensagens (seção 4 + matriz) | 100% das rotas/telas Web e Mobile mapeadas |
| 2. Estrutura e template | `docs/manual/` criado, `README.md`, `sumario.md`, template de seção e glossário inicial | Template aprovado |
| 3. Manual Web | `comum/*` e `web/*` completos | Revisão funcional concluída |
| 4. Manual Mobile | `mobile/*` completo, destacando diferenças e limitações | Revisão funcional concluída |
| 5. Revisão e validação | Revisão de negócio, revisão de UX/redação, validação de links e terminologia, checklist de aceite | Checklist 100% atendido |
| 6. Publicação e manutenção | Formato de publicação definido, processo de atualização por release e registro de versão | Manual publicado e vinculado no `README` do projeto |

**Sugestão de validação por perfil:** executar o passo a passo com um usuário de cada perfil (Administrador, Coordenação, Consulta) em ambiente de teste, confirmando que o que o manual afirma corresponde à interface e às permissões.

---

## 10. Critérios de aceite do manual

- [ ] Todo módulo navegável do Web e do Mobile tem seção própria.
- [ ] Cada seção contém objetivo, permissão, passo a passo, resultado e erros comuns.
- [ ] Ações protegidas indicam claramente a permissão necessária.
- [ ] Diferenças Web × Mobile estão explícitas.
- [ ] Prévia e confirmação de geração, recálculo e reorganização estão documentadas.
- [ ] Nenhum termo técnico interno aparece sem explicação no glossário.
- [ ] Capturas atuais, com dados fictícios e texto alternativo.
- [ ] Sumário navegável e links internos válidos.
- [ ] Revisão funcional e de UX registradas.
- [ ] Manual versionado e atualizado junto às mudanças de interface.

---

## 11. Riscos e pendências

| Item | Impacto no manual | Tratamento |
|---|---|---|
| PT-06/PF-05 — cadastros adicionais no Mobile | Pode alterar escopo do manual Mobile | Documentar apenas o implementado; indicar como “previsto para evolução” quando citado. |
| PT-08 — distribuição/assinatura Mobile | Instruções de instalação podem mudar | Usar instruções genéricas até definição. |
| PF-04/PT-05 — e-mail no Mobile | Manual Mobile não deve prometer envio | Registrar limitação na seção de Comunicação. |
| Renovação automática de token | Sessão expirada tenta renovar via refresh token | Documentar que o logout ocorre apenas quando a renovação não é possível, e como refazer login. |
| Interface em evolução | Capturas e passos desatualizam | Definir revisão do manual a cada release; registrar data/versão. |
| Divergência UI × documentação funcional | Informação incorreta | Escalar como bug de interface ou de documentação; não mascarar. |

---

## 12. Entregáveis

1. Estrutura `docs/manual/` conforme seção 3.
2. `README.md` e `sumario.md` do manual.
3. Seções `comum/`, `web/` e `mobile/`.
4. Glossário, FAQ e problemas comuns.
5. Conjunto de capturas em `docs/manual/assets/`.
6. Matriz de rastreabilidade preenchida.
7. Registro de revisão e aceite.
8. Definição do formato de publicação (ex.: site de documentação, HTML ou PDF) e do processo de atualização.
