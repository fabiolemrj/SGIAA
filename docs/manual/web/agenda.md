# Agenda — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Consultar a agenda acadêmica nas exibições **Calendário** e **Lista**, combinar filtros e abrir os detalhes de um encontro para consultar a programação, o histórico, alterar a situação ou remanejar o encontro.

## 2. Quem pode usar

- **Consulta:** todos os usuários autenticados.
- **Alterar situação e remanejar:** operações protegidas pelo backend; dependem das permissões do perfil. Sem permissão, a ação é recusada com mensagem de erro.
- Encontros já **Realizados** são preservados pelas operações em lote e de reorganização.

## 3. Antes de começar

- Ter acesso à **Agenda** no menu lateral.
- Para que os filtros tenham opções, é necessário que cursos, disciplinas, instrutores e turmas estejam cadastrados.
- Para haver encontros, é necessário que existam programações com encontros gerados.

## 4. Tela

**1. Cabeçalho:**

- Título **Agenda**.
- Alternância **Calendário | Lista**.
- No modo **Calendário:** alternância **Dia | Semana | Mês**, botões ‹ (**Anterior**) e › (**Próximo**), rótulo do período exibido e botão **Hoje**.

**2. Filtros:**

- **Curso** (opção **Todos**), **Disciplina** (opção **Todas**), **Instrutor** (opção **Todos**) e **Turma** (opção **Todas**).
- Botão **Limpar filtros**.
- No modo **Lista**, também os campos **Início** e **Fim** e os botões **Hoje**, **Semana**, **Mês** e **Filtrar**.

**3. Visualização Calendário:**

- **Mês:** grade com colunas de segunda a domingo (**Seg, Ter, Qua, Qui, Sex, Sáb, Dom**), dia atual destacado e dias de outros meses esmaecidos. Cada dia mostra até 3 encontros; quando houver mais, aparece o botão **+N** (clique para abrir o dia).
- **Semana:** sete colunas (segunda a domingo), com os encontros de cada dia; o dia atual fica destacado.
- **Dia:** lista dos encontros do dia selecionado.
- Os encontros aparecem ordenados por horário de início; encontros **Realizada** e **Cancelada** têm destaque visual próprio.

**4. Visualização Lista:**

- Tabela com as colunas **Data**, **Horário**, **Curso**, **Disciplina**, **Turma**, **Instrutor**, **Ambiente** e **Situação**.

**5. Detalhes do encontro (ao clicar em um encontro):**

- Título com a disciplina; data e horário; curso, turma, instrutor, ambiente e situação.
- Ações: **Programação**, **Histórico**, **Situação** e **Remanejar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Alternar entre Calendário e Lista

1. Clique em **Calendário** ou **Lista** no topo da tela.

**Resultado esperado:** a visualização muda e os encontros são recarregados para o período correspondente, mantendo os filtros selecionados.

### 5.2 Navegar no Calendário

1. Escolha **Dia**, **Semana** ou **Mês**.
2. Use **‹** (Anterior) e **›** (Próximo) para avançar ou retroceder um dia, uma semana ou um mês conforme o modo.
3. Clique em **Hoje** para voltar à data atual.
4. No modo **Mês**, clique no botão **+N** de um dia para abrir a visualização **Dia** daquela data.

**Resultado esperado:** o rótulo do período é atualizado e os encontros do período são exibidos.

### 5.3 Consultar a Lista

1. Escolha a exibição **Lista**.
2. Informe **Início** e **Fim**, ou use os atalhos **Hoje**, **Semana** ou **Mês**.
3. Clique em **Filtrar**.

**Resultado esperado:** a tabela exibe os encontros do período em ordem cronológica.

### 5.4 Aplicar e limpar filtros

1. Selecione **Curso**, **Disciplina**, **Instrutor** e/ou **Turma**.
2. Os filtros são aplicados automaticamente ao selecionar cada campo.
3. Para remover todos os filtros, clique em **Limpar filtros**.

**Resultado esperado:** apenas os encontros compatíveis com os filtros são exibidos. Ao alternar entre **Calendário** e **Lista**, os filtros permanecem selecionados.

### 5.5 Abrir os detalhes de um encontro

1. Clique em um encontro no Calendário ou em um item na Lista.
2. No diálogo, consulte data, horário, curso, turma, instrutor, ambiente e situação.
3. Use as ações disponíveis:
   - **Programação:** fecha o diálogo e abre os **Detalhes da programação**.
   - **Histórico:** exibe o histórico do encontro.
   - **Situação:** abre o diálogo **Alterar situação**.
   - **Remanejar:** abre o diálogo **Remanejar encontro**.

### 5.6 Alterar a situação do encontro

1. Nos detalhes do encontro, clique em **Situação**.
2. No diálogo **Alterar situação**, selecione uma das opções: **Programada**, **Realizada**, **Cancelada**, **Remarcada** ou **Pendente**.
3. Clique em **Salvar**.

**Resultado esperado:** a situação é atualizada, o diálogo fecha e a agenda é recarregada. A alteração é registrada na auditoria e no histórico do encontro.

> **Cancelamento:** ao selecionar **Cancelada**, o diálogo exibe um aviso e, ao salvar, o sistema cancela o encontro e **reorganiza automaticamente** a programação e as disciplinas subsequentes da turma, na mesma operação (ver [Reorganização](./reorganizacao.md) — seção 7). Se o encontro não for o último encontro ativo da disciplina, a carga é reposta nos encontros seguintes; se for o último, o período da disciplina é reduzido e as disciplinas seguintes são antecipadas.

### 5.7 Remanejar o encontro

1. Nos detalhes do encontro, clique em **Remanejar**.
2. No diálogo **Remanejar encontro**, altere **Data**, **Hora de início**, **Hora de término**, **Instrutor (opcional)** e/ou **Ambiente (opcional)**. A lista de **Instrutor** exibe somente instrutores ativos habilitados (aptidão **Apto**) para a disciplina da programação.
3. Clique em **Salvar**.

**Resultado esperado:** o encontro é atualizado, o diálogo fecha e a agenda é recarregada. Conflitos de disponibilidade, aptidão, sobreposição ou capacidade impedem o salvamento e exibem o motivo.

> **Remanejamento manual com reorganização:** ao alterar **Data** ou **Horário**, o encontro é marcado como **Fixado** na nova data e o sistema **reorganiza automaticamente** o restante da disciplina e as disciplinas subsequentes da turma. Se a nova data coincidir com outro encontro da disciplina, o encontro conflitante é remanejado automaticamente para a próxima data livre. Alterar apenas instrutor/ambiente não fixa o encontro nem dispara reorganização.

### 5.8 Consultar o histórico do encontro

1. Nos detalhes do encontro, clique em **Histórico**.
2. No diálogo **Histórico do encontro**, consulte a lista de registros, em ordem cronológica, com data/hora, descrição e origem (**Web** ou **Mobile**). Sem registros, é exibido **Sem registros de histórico.**
3. Clique em **Fechar**.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Início / Fim | Não | Período da Lista; os atalhos preenchem o intervalo. | 01/12/2026 |
| Curso / Disciplina / Instrutor / Turma | Não | Filtros combináveis; opção padrão “Todos/Todas”. | — |
| Data | Sim (remanejar) | Data do encontro. | 10/12/2026 |
| Hora de início / Hora de término | Sim | A hora de início deve ser anterior à hora de término. | 19:00 / 21:00 |
| Instrutor (opcional) | Não | “Sem instrutor” mantém o encontro sem instrutor. São listados somente instrutores ativos com aptidão **Apto** para a disciplina da programação. | — |
| Ambiente (opcional) | Não | “Sem ambiente” mantém o encontro sem ambiente. Ambientes inativos não são listados. | — |
| Situação | Sim | Programada, Realizada, Cancelada, Remarcada ou Pendente. | Programada |

## 7. Prévias, confirmações e efeitos

- Alterar situação e remanejar são registrados no histórico do encontro e na auditoria.
- **Cancelar** um encontro (`Situação = Cancelada`) reorganiza automaticamente a programação e as disciplinas subsequentes da turma, na mesma transação; o encontro cancelado e seu histórico são preservados e a data cancelada não é reutilizada.
- Alterar **data/horário** no **Remanejar** fixa o encontro na nova data e reorganiza o restante da disciplina e as disciplinas subsequentes; alterar apenas instrutor/ambiente não altera os demais encontros.
- Demais alterações de situação (Programada, Realizada, Remarcada, Pendente) aplicam-se somente ao encontro selecionado.
- Encontros com situação **Realizada**, **Cancelada** ou **Fixado** são preservados pela reorganização e pelo recálculo.
- Se a agenda abrir sem encontros no período atual na primeira carga, o sistema procura a data do primeiro encontro existente e posiciona o calendário nesse período.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhum encontro no período exibido. Navegue com ‹ › ou ajuste os filtros.” | Não há encontros no período selecionado. | Navegue com **‹**/**›**, use **Hoje** ou remova filtros. |
| “Nenhum encontro neste dia.” | O dia selecionado não tem encontros. | Escolha outra data ou verifique os filtros. |
| “Nenhum encontro encontrado.” | A Lista não reteve resultados para o período/filtros. | Ajuste o período ou os filtros. |
| “Não foi possível consultar a agenda.” (ou o *detail* da API) | Falha na consulta ou permissão insuficiente. | Tente novamente; se persistir, verifique a conexão ou solicite acesso. |
| “Não foi possível carregar os filtros da agenda.” | Falha ao carregar cursos, disciplinas, instrutores ou turmas. | Recarregue a página. |
| “Não foi possível carregar o encontro.” | O encontro não pôde ser obtido. | Feche a mensagem e tente abrir novamente. |
| “Não foi possível alterar a situação.” | Falha ao gravar a nova situação ou permissão insuficiente. | Verifique a permissão e tente novamente. |
| “Não foi possível salvar o encontro. Tente novamente.” ou mensagem de conflito da API | Dados inválidos, conflito de instrutor/ambiente ou falha de gravação. | Corrija conforme o detalhe exibido (data, horário, recurso) e tente novamente. |

## 9. Dicas e limitações

- No modo **Mês**, cada dia exibe no máximo 3 encontros; os demais são acessíveis pelo botão **+N** ou pela visão **Dia**.
- A Lista não possui ordenação configurável na interface; os itens são exibidos conforme retorno da API.
- Nesta versão, a edição é feita encontro a encontro; alterações em lote devem ser tratadas pelo **recálculo** e pela **reorganização** da programação.
- O histórico exibe data/hora no formato local do navegador.

## 10. Referências

- Documentação Funcional 1.4 — §13, §15, §16.
- Regras de Negócio — §11, §13, §14.
- [Programações](./programacoes.md), [Reorganização](./reorganizacao.md).
- [Perfis e permissões](../comum/permissoes.md).
