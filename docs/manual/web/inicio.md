# Início (Dashboard) — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Apresentar o painel inicial do SGIAA com saudação, data atual, indicadores, próximos encontros e atalhos para os módulos principais.

## 2. Quem pode usar

- Todos os usuários autenticados.

## 3. Antes de começar

- Ter feito login no sistema.
- Para que os indicadores e a lista de encontros apareçam completos, é necessário que os cadastros e a agenda estejam acessíveis pela API e que o usuário tenha permissão de consulta.

## 4. Tela

**1. Cabeçalho (hero):**

- Selo **Painel de gestão acadêmica**.
- Saudação com o primeiro nome do usuário (**Bom dia**, **Boa tarde** ou **Boa noite**, conforme o horário) e a data atual por extenso.
- Botões **Abrir agenda**, **Programações** e **Atualizar**.
- Cartão com o dia, mês e dia da semana, além da logo do sistema.

**2. Indicadores (KPI):**

| Indicador | O que mostra | Ao clicar |
|---|---|---|
| **Próximos 7 dias** | Total de encontros dos próximos 7 dias e quantos ocorrem hoje. | Abre a **Agenda**. |
| **Instrutores ativos** | Quantidade de instrutores ativos e total de cadastrados. | Abre **Instrutores**. |
| **Turmas ativas** | Quantidade de turmas ativas e total de cadastradas. | Abre **Turmas**. |
| **Cursos ativos** | Quantidade de cursos ativos e total de cadastrados. | Abre **Cursos**. |

**3. Painel “Próximos encontros”:**

- Subtítulo **Agenda dos próximos 7 dias** e link **Ver agenda**.
- Lista ordenada por data e horário, com até 5 encontros. Cada item exibe data, disciplina, situação, horário, turma, instrutor e curso.
- Clicar em um encontro abre os **Detalhes da programação** correspondente.
- Sem encontros: exibe **Nenhum encontro programado** e o texto **Não há encontros na agenda para os próximos 7 dias.**, com o link **Ir para a agenda**.

**4. Painel “Acesso rápido”:**

- Atalhos para **Agenda**, **Programações**, **Instrutores**, **Turmas**, **Cursos**, **Usuários** e **Sobre o SGIAA**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Faça login no sistema; a tela **Início** é aberta automaticamente.
2. Clique em **Atualizar** para recarregar os indicadores e a lista de próximos encontros.
3. Clique em um indicador, em um atalho de **Acesso rápido** ou em um dos botões do cabeçalho para abrir o módulo desejado.
4. Na lista de encontros, clique em um item para abrir os detalhes da programação.

**Resultado esperado:** os módulos são abertos na área de conteúdo e os indicadores refletem os dados atuais carregados da API.

## 6. Campos e regras

Não há campos de formulário nesta tela. Os indicadores são calculados a partir dos cadastros e da agenda:

| Indicador | Regra |
|---|---|
| Próximos 7 dias | Conta os encontros no período atual + 6 dias; “encontros hoje” considera a data atual. |
| Instrutores ativos | Considera instrutores com situação **Ativo**. |
| Turmas ativas | Considera turmas com situação **Ativa**. |
| Cursos ativos | Considera cursos com situação **Ativo**. |

## 7. Prévias, confirmações e efeitos

- A tela é somente informativa; nenhuma ação altera dados.
- Clicar em um encontro navega para os detalhes da programação; não altera o encontro.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Alguns dados não puderam ser carregados. Verifique a conexão com a API.” | Falha ao obter um ou mais conjuntos de dados. | Clique em **Tentar novamente** ou em **Atualizar**. Se persistir, verifique a conexão com o servidor. |
| “Nenhum encontro programado” | Não há encontros nos próximos 7 dias. | Use **Ir para a agenda** ou ajuste os filtros na Agenda. |

## 9. Dicas e limitações

- Os indicadores consideram todos os dados acessíveis ao usuário; a exibição de módulos não garante permissão de alteração.
- Se o carregamento de uma fonte falhar, os demais dados continuam sendo exibidos e o aviso de erro aparece no topo.

## 10. Referências

- Documentação Funcional 1.4 — §20.1.
- [Agenda](./agenda.md), [Programações](./programacoes.md), [Instrutores](./instrutores.md), [Turmas](./turmas.md), [Cursos](./cursos.md), [Usuários](./usuarios.md), [Sobre](./sobre.md).
