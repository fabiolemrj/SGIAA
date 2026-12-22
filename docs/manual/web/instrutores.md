# Instrutores — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar e consultar instrutores e manter suas informações complementares: qualificações, formações, cursos, certificações, experiências, disponibilidade e aptidões por disciplina.

## 2. Quem pode usar

- **Consulta e gestão:** perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.
- **Alterar/avaliar aptidão:** exige a permissão `INSTRUTOR_APTIDAO_ALTERAR`.
- Sem permissão, a operação é recusada e a mensagem da API é exibida.

## 3. Antes de começar

- Para cadastrar aptidões, é necessário que existam disciplinas ativas.
- Para registrar qualificações, disponibilidade e aptidões, o instrutor deve existir previamente.
- Tenha em mãos os dados pessoais, contatos, escolaridade e informações curriculares do instrutor.

## 4. Tela

**Lista de Instrutores:**

- Título **Instrutores** e botão **Novo instrutor**.
- Campo **Buscar** com o texto **Filtrar por nome ou e-mail**.
- Colunas: **Nome**, **E-mail** (corporativo ou pessoal), **Telefone**, **Escolaridade**, **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Detalhes**, **Editar**, **Inativar** (para instrutores ativos) ou **Ativar** (para inativos).
- Sem registros: **Nenhum instrutor encontrado.**

**Diálogo Novo instrutor / Editar instrutor:**

- Campos: **Nome completo**, **E-mail corporativo**, **E-mail pessoal**, **Telefone pessoal**, **Telefone adicional**, **Escolaridade**, caixa **Possui certificações** e, para perfis com `INSTRUTOR_APTIDAO_ALTERAR`, o campo de seleção múltipla **Disciplinas habilitadas** (somente disciplinas ativas).
- O campo **Disciplinas habilitadas** representa a habilitação do instrutor (aptidão **Apto**): marcar cria/avalia a aptidão como **Apto**; desmarcar avalia a aptidão existente como **Não apto**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

**Detalhes do instrutor:**

- Cabeçalho com nome, e-mail, telefone, escolaridade e situação; botões **Editar** e **Voltar**.
- Abas: **Qualificações**, **Formações**, **Cursos**, **Certificações**, **Experiências**, **Disponibilidade** e **Aptidões**.
- Instrutor inexistente: **Instrutor não encontrado.** e link **Voltar para instrutores**.

**Abas de currículo (Qualificações, Formações, Cursos, Certificações, Experiências):**

- Botão **Nova <qualificação/formação/curso/certificação/experiência>**.
- Tabela com as colunas **Nome** ou **Título** (conforme o tipo), **Instituição**, **Carga horária**, **Conclusão** e **Ações** (**Editar**, **Remover**).
- Diálogo de cadastro: **Nome** ou **Título**, **Instituição**, **Carga horária (horas)**, **Data de conclusão** e **Descrição**; botões **Cancelar** e **Criar**/**Salvar**.

**Aba Disponibilidade:**

- Botão **Nova disponibilidade**.
- Tabela: **Dia**, **Período**, **Início**, **Fim** e **Ações**.
- Diálogo **Nova disponibilidade / Editar disponibilidade**: **Dia da semana** (Segunda a Domingo), **Período** (Manhã, Tarde, Noite), **Hora de início** e **Hora de término**.

**Aba Aptidões:**

- Botão **Nova aptidão**.
- Tabela: **Disciplina**, **Status** (*Pendente*, *Apto*, *Não apto*) e **Ações** (**Avaliar**, **Remover**).
- Diálogo **Nova aptidão**: campo **Disciplina** (somente disciplinas ativas) e botão **Criar**.
- Diálogo **Avaliar aptidão**: opções **Pendente**, **Apto** e **Não apto**; botões **Cancelar** e **Salvar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Cadastrar um instrutor

1. Acesse **Instrutores** no menu lateral.
2. Clique em **Novo instrutor**.
3. Preencha **Nome completo** e os demais dados desejados (e-mails, telefones, escolaridade).
4. Marque **Possui certificações** se aplicável.
5. Se possuir a permissão `INSTRUTOR_APTIDAO_ALTERAR`, selecione em **Disciplinas habilitadas** as disciplinas para as quais o instrutor está habilitado (aptidão **Apto**).
6. Clique em **Criar**.

**Resultado esperado:** o instrutor é criado e a mensagem **Instrutor criado.** é exibida; a lista é atualizada.

### 5.2 Editar um instrutor

1. Na lista, clique em **Editar** (ícone de lápis) ou abra os **Detalhes** e clique em **Editar**.
2. Altere os dados desejados e, se tiver `INSTRUTOR_APTIDAO_ALTERAR`, ajuste **Disciplinas habilitadas**.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Instrutor atualizado.** é exibida e os dados são atualizados.

### 5.3 Inativar ou ativar um instrutor

1. Na lista, clique em **Inativar** (ícone de lixeira) em um instrutor ativo e confirme no diálogo **Inativar instrutor**.
2. Para reativar, clique em **Ativar** (ícone de confirmação) em um instrutor inativo.

**Resultado esperado:** a situação muda e as mensagens **Instrutor inativado.** ou **Instrutor ativado.** são exibidas. Instrutores inativos não podem ser alocados em novos agendamentos, mas o histórico é preservado.

### 5.4 Abrir os detalhes e manter o currículo

1. Na lista, clique em **Detalhes** (ícone de olho).
2. Selecione a aba desejada (**Qualificações**, **Formações**, **Cursos**, **Certificações** ou **Experiências**).
3. Clique em **Nova <tipo>**, preencha os campos e clique em **Criar**.
4. Para alterar, clique em **Editar** no item e depois em **Salvar**.
5. Para excluir, clique em **Remover** e confirme no diálogo **Remover <tipo>**.

**Resultado esperado:** os itens são incluídos/alterados/removidos e as mensagens **Item criado.**, **Item atualizado.** ou **Item removido.** são exibidas. A remoção pergunta **Deseja remover "<título>"?**.

### 5.5 Cadastrar disponibilidade

1. Nos detalhes do instrutor, abra a aba **Disponibilidade**.
2. Clique em **Nova disponibilidade**.
3. Selecione **Dia da semana** e **Período**, informe **Hora de início** e **Hora de término**.
4. Clique em **Criar**.

**Resultado esperado:** a mensagem **Disponibilidade criada.** é exibida. Múltiplas faixas no mesmo dia são permitidas, desde que consistentes. Use **Editar**/**Remover** nos itens existentes (**Disponibilidade atualizada.** / **Disponibilidade removida.**).

### 5.6 Cadastrar e avaliar aptidões

1. Nos detalhes do instrutor, abra a aba **Aptidões**.
2. Clique em **Nova aptidão**, selecione a **Disciplina** e clique em **Criar**.
3. Na lista, clique em **Avaliar** (ícone de regra) no item desejado.
4. No diálogo **Avaliar aptidão**, selecione **Pendente**, **Apto** ou **Não apto** e clique em **Salvar**.

**Resultado esperado:** as mensagens **Aptidão criada.** e **Aptidão avaliada.** são exibidas. Somente instrutores com aptidão **Apto** podem ser alocados em novos agendamentos. Para excluir, clique em **Remover** e confirme **Deseja remover a aptidão em "<disciplina>"?** (**Aptidão removida.**).

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome completo | Sim | Até 200 caracteres; erro **Informe o nome completo**. | Maria Silva |
| E-mail corporativo / E-mail pessoal | Não | Formato de e-mail válido; erro **E-mail inválido**. | maria@escola.com |
| Telefone pessoal / Telefone adicional | Não | Até 20 caracteres. | (19) 99999-0000 |
| Escolaridade | Não | Até 100 caracteres. | Superior completo |
| Possui certificações | Não | Caixa de seleção. | — |
| Disciplinas habilitadas | Não | Somente disciplinas ativas; exige `INSTRUTOR_APTIDAO_ALTERAR`. Marcar cria/avalia a aptidão como **Apto**; desmarcar avalia como **Não apto**. | Algoritmos |
| Nome/Título (currículo) | Sim | Até 200 caracteres; erro **Informe o nome/título**. | Formação em Docência |
| Instituição (currículo) | Não | Até 200 caracteres. | Universidade X |
| Carga horária (currículo) | Não | Maior que zero; erro **A carga horária deve ser maior que zero**. | 40 |
| Data de conclusão (currículo) | Não | Data. | 10/12/2025 |
| Descrição (currículo) | Não | Até 1000 caracteres. | — |
| Dia da semana (disponibilidade) | Sim | Segunda a Domingo. | Segunda |
| Período (disponibilidade) | Sim | Manhã, Tarde ou Noite. | Noite |
| Hora de início / término (disponibilidade) | Sim | Horários exatos da faixa. | 19:00 / 22:00 |
| Disciplina (aptidão) | Sim | Somente disciplinas ativas. | Algoritmos |
| Status (aptidão) | Sim | Pendente, Apto ou Não apto. | Apto |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação; o instrutor inativo não pode ser alocado em novos agendamentos e seu histórico é preservado.
- **Ativar** devolve o instrutor à situação ativa.
- Alterações de disponibilidade não apagam o histórico.
- Formações e certificações **não** concedem aptidão automaticamente; a decisão de aptidão é humana e registrada.
- Somente **Apto** habilita novos agendamentos: nas programações e encontros, a lista de instrutores exibe apenas instrutores habilitados para a disciplina.
- No cadastro do instrutor, **Disciplinas habilitadas** sincroniza a aptidão: marcar cria/avalia como **Apto** e desmarcar avalia a aptidão existente como **Não apto**.
- As alterações são registradas na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome completo” | Campo **Nome completo** vazio. | Preencha o nome. |
| “E-mail inválido” | Formato de e-mail incorreto em um dos campos de e-mail. | Corrija o endereço. |
| “Informe o nome” / “Informe o título” | Campo principal do item de currículo vazio. | Preencha o campo. |
| “A carga horária deve ser maior que zero” | Carga horária igual a zero ou negativa. | Informe um valor maior que zero. |
| “Selecione o dia da semana” / “Selecione o período” | Campo obrigatório de disponibilidade não selecionado. | Selecione o item. |
| “Informe a hora de início” / “Informe a hora de término” | Horário de disponibilidade vazio. | Informe o horário. |
| “Selecione a disciplina” | Disciplina não selecionada na nova aptidão. | Selecione a disciplina. |
| “Nenhuma disciplina ativa disponível para vínculo.” | Não há disciplinas ativas cadastradas. | Cadastre/ative disciplinas antes de criar aptidões. |
| “Não foi possível criar/atualizar/remover/aprovar…” (ou *detail* da API) | Falha de validação, conflito, permissão insuficiente ou erro de gravação. | Leia o detalhe exibido e ajuste os dados. |
| “Não foi possível carregar o instrutor.” | Falha ao obter os dados. | Volte à lista e tente novamente. |

## 9. Dicas e limitações

- A busca da lista filtra por nome ou e-mail.
- O currículo possui abas distintas por natureza; o rótulo principal é **Nome** (qualificações, cursos, certificações) ou **Título** (formações, experiências).
- A disponibilidade usa os horários exatos de início/término; o nome do período (Manhã/Tarde/Noite) não substitui os horários.
- A avaliação de aptidão exige a permissão `INSTRUTOR_APTIDAO_ALTERAR`.
- A ordem/sequência de disciplinas no curso não é configurada nesta tela nesta versão.

## 10. Referências

- Documentação Funcional 1.4 — §5, §6, §8, §9.
- Regras de Negócio — §3, §4, §6, §7.
- [Perfis e permissões](../comum/permissoes.md).
- [Disciplinas](./disciplinas.md), [Programações](./programacoes.md), [Agenda](./agenda.md).
