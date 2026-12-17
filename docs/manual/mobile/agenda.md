# Agenda — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Consultar a agenda acadêmica no Mobile nas exibições **Calendário** (Mês, Semana e Dia) e **Lista**, aplicar filtros combináveis e abrir os detalhes de um encontro.

## 2. Quem pode usar

- Usuários autenticados no aplicativo.
- A tela é somente de consulta; a única ação que altera dados no Mobile é a reorganização em **Programações**.

## 3. Antes de começar

- Existirem programações com encontros gerados.
- Para os filtros, é necessário que cursos, disciplinas, instrutores e turmas estejam cadastrados.
- Dispositivo com acesso à API.

## 4. Tela

**Cabeçalho da Agenda (título **Agenda**):**

- Alternância **Calendário | Lista**.
- No modo **Calendário**: alternância **Mês | Semana | Dia**, botões **‹** e **›**, rótulo do período e botão **Hoje**.
- Botão **Filtros** e resumo dos filtros ativos (ex.: **Curso: … · Turma: …** ou **Sem filtros**).
- Botão **Limpar** (exibido quando há filtros ativos).
- Em caso de erro: mensagem, **Atualizar** e **Tentar novamente**.

**Modo Calendário:**

- **Mês:** grade de 6 semanas, de segunda a domingo (**Seg, Ter, Qua, Qui, Sex, Sáb, Dom**), com o dia atual destacado, dias de outros meses diferenciados e indicador de quantidade de encontros por dia (acima de 9 exibe **9+**). Ao tocar em um dia, os encontros dele são listados abaixo.
- **Semana:** sete colunas (segunda a domingo) com indicadores por dia.
- **Dia:** exibe o dia selecionado e a lista de encontros correspondente.
- Título da lista: **Encontros de dd/MM/aaaa** (Calendário) ou **Encontros de dd/MM/aaaa a dd/MM/aaaa** (Lista).
- Sem resultados: **Nenhum encontro encontrado.**

**Modo Lista:**

- Campos de data **Início** e **Fim**.
- Atalhos **Hoje**, **Semana**, **Mês** e botão **Aplicar**.

**Itens de encontro (Calendário e Lista):**

- Horário, disciplina, curso (quando disponível), resumo local (**Turma … · Instrutor … · Ambiente …**) e situação.

**Filtros da agenda (tela modal, título **Filtros**):**

- Título **Filtros da agenda** e botão **Cancelar**.
- Seletores: **Curso** (padrão **Todos**), **Disciplina** (padrão **Todas**), **Instrutor** (padrão **Todos**) e **Turma** (padrão **Todas**).
- Botões **Limpar filtros** e **Aplicar filtros**.

**Detalhes do Encontro (título **Encontro**):**

- Título com a disciplina; cartão com data, horário, duração (min), **Curso**, **Turma**, **Instrutor**, **Ambiente** e **Situação** (com cor por situação).
- Botão **Ver programação**, que abre os **Detalhes da Programação**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Alternar entre Calendário e Lista

1. Abra **Agenda** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Calendário** ou **Lista**.

**Resultado esperado:** a exibição muda e os encontros do período correspondente são recarregados, mantendo os filtros aplicados.

### 5.2 Navegar no Calendário

1. Selecione **Mês**, **Semana** ou **Dia**.
2. Use **‹** e **›** para navegar (um mês, uma semana ou um dia, conforme o modo).
3. Toque em **Hoje** para voltar à data atual.
4. Toque em um dia da grade para exibir os encontros abaixo.

**Resultado esperado:** o rótulo do período é atualizado e os encontros do dia selecionado são listados.

### 5.3 Consultar pela Lista

1. Selecione **Lista**.
2. Informe **Início** e **Fim**, ou use os atalhos **Hoje**, **Semana** ou **Mês**.
3. Toque em **Aplicar**.

**Resultado esperado:** os encontros do período são exibidos em ordem cronológica. Se a data final for anterior à inicial, o aplicativo exibe **A data final não pode ser anterior à data inicial.**

### 5.4 Aplicar e limpar filtros

1. Toque em **Filtros**.
2. Selecione **Curso**, **Disciplina**, **Instrutor** e/ou **Turma**.
3. Toque em **Aplicar filtros**.

**Resultado esperado:** o resumo dos filtros é exibido na Agenda e os encontros são recarregados. O botão **Limpar** remove os filtros ativos; na tela de filtros, **Limpar filtros** também limpa e aplica. **Cancelar** fecha os filtros sem aplicar alterações. Os filtros permanecem ao alternar entre Calendário e Lista.

### 5.5 Abrir os detalhes do encontro

1. Toque em um encontro na lista.
2. Consulte data, horário, duração, curso, turma, instrutor, ambiente e situação.
3. Toque em **Ver programação** para abrir os **Detalhes da Programação**.

**Resultado esperado:** a tela **Encontro** é aberta; **Ver programação** navega para a programação correspondente.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Início / Fim (Lista) | Não | Período da lista; a data final não pode ser anterior à inicial. | 01/12/2026 |
| Curso / Disciplina / Instrutor / Turma (Filtros) | Não | Filtros combináveis; opção padrão “Todos/Todas”. Cursos e disciplinas exibem apenas registros ativos. | — |

## 7. Prévias, confirmações e efeitos

- A Agenda é somente de consulta; nenhuma alteração é feita nos encontros por esta tela.
- As cores de situação diferenciam **Realizada** (verde), **Cancelada** (vermelho) e as demais (azul/primária).
- Ao alterar período, filtros ou modo, a consulta anterior é cancelada e substituída.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhum encontro encontrado.” | Não há encontros para o dia/período e filtros atuais. | Selecione outra data, aplique um período maior ou limpe os filtros. |
| “A data final não pode ser anterior à data inicial.” | Intervalo invertido na Lista. | Corrija as datas. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede e use **Tentar novamente**. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e tente novamente. |
| Mensagem da API (ex.: permissão negada) | Falha de consulta ou acesso. | Leia o texto exibido e tente novamente. |
| Retorno inesperado ao **Login** | Sessão expirada/inválida. | Entre novamente. |

## 9. Dicas e limitações

- No modo **Mês**, o indicador mostra a quantidade de encontros do dia (até **9+**); toque no dia para ver a lista completa.
- A semana começa na segunda-feira.
- Os filtros de cursos e disciplinas consideram apenas registros ativos; instrutores e turmas são listados conforme o cadastro.
- A Agenda do Mobile não permite alterar, remanejar ou mudar a situação de encontros; use o Web para isso.

## 10. Referências

- Documentação Funcional 1.4 — §13.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Programações](./programacoes.md).
- [Perfis e permissões](../comum/permissoes.md).
