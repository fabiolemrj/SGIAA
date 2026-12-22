# Matriz de rastreabilidade — Manual do Usuário SGIAA

**Versão:** 0.4
**Última atualização:** 19/12/2026

Controle de cobertura do manual: cada tela/operação deve apontar para a regra funcional, a permissão exigida, o capítulo que a documenta e as capturas de tela.

**Legenda de status:** `A documentar` · `Em redação` · `Em revisão` · `Validado` · `Bloqueado`

## Frontend Web (Angular)

| ID | Módulo / Tela | Func. 1.4 § | Regras de Negócio § | Permissão | Capítulo | Capturas | Status |
|---|---|---|---|---|---|---|---|
| W01 | Acesso — Login | §4.3 | §2 | — | [Primeiro acesso](./comum/primeiro-acesso.md) | A definir | Em revisão |
| W02 | Início — Dashboard e atalhos | §20.1 | — | Autenticado | [Início](./web/inicio.md) | A definir | Em revisão |
| W03 | Instrutores — lista, detalhes, cadastro | §5.1, §5.3, §9 | §3, §7 | Autenticado (gestão) | [Instrutores](./web/instrutores.md) | A definir | Em revisão |
| W04 | Instrutores — disponibilidade | §6 | §4 | Autenticado (gestão) | [Instrutores](./web/instrutores.md) | A definir | Em revisão |
| W05 | Instrutores — currículo e qualificações | §5.2 | §3 | Autenticado (gestão) | [Instrutores](./web/instrutores.md) | A definir | Em revisão |
| W06 | Instrutores — aptidões | §8 | §6 | `INSTRUTOR_APTIDAO_ALTERAR` | [Instrutores](./web/instrutores.md) | A definir | Em revisão |
| W07 | Cursos — lista e cadastro | §7.1 | §5 | Autenticado (gestão) | [Cursos](./web/cursos.md) | A definir | Em revisão |
| W08 | Módulos — lista e cadastro | §7.2 | §5 | Autenticado (gestão) | [Módulos](./web/modulos.md) | A definir | Em revisão |
| W09 | Disciplinas — cadastro e sequência | §7.3, §7.4 | §5 | Autenticado (gestão) | [Disciplinas](./web/disciplinas.md) | A definir | Em revisão |
| W10 | Ambientes — lista e cadastro | §10 | §8 | Autenticado (gestão) | [Ambientes](./web/ambientes.md) | A definir | Em revisão |
| W11 | Turmas — lista e cadastro | §11 | §9 | Autenticado (gestão) | [Turmas](./web/turmas.md) | A definir | Em revisão |
| W12 | Períodos Letivos — lista e cadastro | §12 | §10 | Autenticado (gestão) | [Períodos Letivos](./web/periodos-letivos.md) | A definir | Em revisão |
| W13 | Feriados/Recessos — lista, cadastro e remoção | §14.5 | §12 | Autenticado (gestão) | [Feriados/Recessos](./web/feriados-recessos.md) | A definir | Em revisão |
| W14 | Programações — lista e formulário | §13.2, §14 | §11, §12 | Autenticado (gestão) | [Programações](./web/programacoes.md) | A definir | Em revisão |
| W15 | Programações — prévia de geração e recálculo | §14, §14.6 | §12 | Autenticado (gestão) | [Programações](./web/programacoes.md) | A definir | Em revisão |
| W16 | Agenda — Dia/Semana/Mês e filtros | §13.4 | §11 | Autenticado | [Agenda](./web/agenda.md) | A definir | Em revisão |
| W17 | Encontro — detalhes, edição, situação e histórico | §13.5, §16 | §11, §14 | Autenticado (alteração: gestão) | [Agenda](./web/agenda.md) | A definir | Em revisão |
| W18 | Reorganização da programação | §17 | §15 | `CALENDARIO_REORGANIZAR_PERIODOS` | [Reorganização](./web/reorganizacao.md) | A definir | Em revisão |
| W19 | Usuários, perfis e permissões | §4 | §1 | `USUARIOS_ADMINISTRAR` | [Usuários](./web/usuarios.md) | A definir | Em revisão |
| W20 | Auditoria — lista e detalhe | §19 | §17 | `AUDITORIA_CONSULTAR` | [Auditoria](./web/auditoria.md) | A definir | Em revisão |
| W21 | Comunicação — prévia, envio e histórico de e-mail | §18 | §16 | `EMAIL_ENVIAR` | [Comunicação](./web/comunicacao.md) | A definir | Em revisão |
| W22 | Sobre o SGIAA | — | — | — | [Sobre](./web/sobre.md) | A definir | Em revisão |
| W23 | Turmas — detalhes e ocorrências (criar, editar e remover) | §11.3 | §9 | Autenticado (consulta); `REGISTROS_GERENCIAR` (escrita) | [Turmas](./web/turmas.md) | A definir | Em revisão |

## Mobile (.NET MAUI)

| ID | Tela | Func. 1.4 § | Regras de Negócio § | Permissão | Capítulo | Capturas | Status |
|---|---|---|---|---|---|---|---|
| M01 | Login | §4.3 | §2 | — | [Login e Início](./mobile/login-e-inicio.md) | A definir | Em revisão |
| M02 | Início | §20.2 | — | Autenticado | [Login e Início](./mobile/login-e-inicio.md) | A definir | Em revisão |
| M03 | Agenda — Calendário (Mês/Semana/Dia), Lista e filtros | §13.4 | §11 | Autenticado | [Agenda](./mobile/agenda.md) | A definir | Em revisão |
| M04 | Detalhes do Encontro | §13 | §11 | Autenticado | [Agenda](./mobile/agenda.md) | A definir | Em revisão |
| M05 | Programações — lista com filtros (curso, disciplina, instrutor e turma) e Detalhes da Programação | §13, §17 | §11 | Autenticado | [Programações](./mobile/programacoes.md) | A definir | Em revisão |
| M06 | Reorganização (prévia e confirmação) | §17 | §15 | `CALENDARIO_REORGANIZAR_PERIODOS` | [Programações](./mobile/programacoes.md) | A definir | Em revisão |
| M07 | Instrutores (consulta com filtros de busca e situação) | §9, §17.1 | §7 | Autenticado | [Consulta de cadastros](./mobile/cadastros-consulta.md) | A definir | Em revisão |
| M08 | Turmas (consulta com filtros de busca, curso e situação) | §11, §17.1 | §9 | Autenticado | [Consulta de cadastros](./mobile/cadastros-consulta.md) | A definir | Em revisão |
| M09 | Sobre e Licença AGPL-3.0 (acesso pelo menu lateral) | — | — | — | [Sobre e licença](./mobile/sobre-e-licenca.md) | A definir | Em revisão |
| M10 | Sair | §4.3 | §2 | Autenticado | [Login e Início](./mobile/login-e-inicio.md) | A definir | Em revisão |

## Constatações da Fase 1 (código x documentação)

| # | Constatação | Impacto no manual |
|---|---|---|
| 1 | No Web, os itens de menu não são ocultados por permissão; as ações de escrita (adicionar, editar, remover, ativar/inativar) e **Reorganizar período** ficam ocultas sem a permissão correspondente, e o backend recusa a operação. | Documentar que o perfil Consulta é somente visualização, que as ações de escrita ficam ocultas e que o backend valida as permissões. |
| 2 | No Mobile, a ação de reorganização só é exibida com `CALENDARIO_REORGANIZAR_PERIODOS`. | Documentar a diferença Web x Mobile. |
| 3 | Mobile não possui cadastros completos, usuários, auditoria nem envio de e-mail na v1. | Limitar o manual Mobile ao escopo existente e registrar a limitação. |
| 4 | Renovação automática de token via refresh token implementada no Web e no Mobile; quando a renovação não é possível (refresh ausente, expirado ou recusado), a sessão é encerrada e o usuário volta ao login. | Documentar que o usuário deve refazer o login apenas quando a renovação automática falhar. |
| 5 | Mobile consulta instrutores e turmas somente em leitura (PF-05/PT-06). | Registrar como limitação e não prometer edição. |
| 6 | Perfil **Coordenação** não recebe `USUARIOS_ADMINISTRAR` no seed inicial. | Explicar a diferença entre perfis iniciais na página de permissões. |
| 7 | No Web, **Recalcular** exibe apenas a prévia do recálculo, sem ação de confirmação na interface. | Documentar como limitação e orientar o uso da **Reorganização** para efetivar mudanças de período. |
| 8 | A edição de encontros no Web é individual; não há ação de “alterar todos os futuros” na interface. | Documentar que alterações em lote são feitas por recálculo/reorganização. |
| 9 | Não há tela no Web para configurar a sequência de disciplinas no curso (§7.4). | Registrar como limitação no capítulo de Disciplinas. |
| 10 | O formulário de Ambientes não possui o campo de **recursos**; possui Nome, Capacidade máxima e Descrição. | Documentar apenas os campos existentes. |
| 11 | Cursos, módulos, disciplinas, ambientes e períodos letivos só oferecem **Inativar** (sem reativar/excluir na UI); Turmas só oferecem **Cancelar**; Feriados/Recessos oferecem **Remover**. | Registrar as ações disponíveis como limitações da versão. |
| 12 | Operações de escrita em cadastros, programações e encontros exigem `REGISTROS_GERENCIAR` (ou permissão específica, como `INSTRUTOR_APTIDAO_ALTERAR`). | Explicar em Permissões e FAQ que o perfil Consulta não adiciona, edita nem apaga registros. |

## Pendências que afetam o manual

| Pendência | Efeito |
|---|---|
| PF-04/PT-05 — e-mail no Mobile | Não documentar envio de e-mail no Mobile. |
| PF-05/PT-06 — cadastros adicionais no Mobile | Revisar o capítulo Mobile quando o escopo for definido. |
| PT-08 — distribuição/assinatura MAUI | Instruções de instalação genéricas até definição. |
| PF-01/PF-02 — intervalo entre disciplinas e período insuficiente | Não detalhar regras como definitivas; citar apenas o comportamento visível. |
| Interface em evolução | Revalidar capturas e textos a cada release. |
