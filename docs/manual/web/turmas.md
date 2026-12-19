# Turmas — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.4
> **Última revisão:** 19/12/2026

## 1. Objetivo

Cadastrar, consultar, editar e cancelar turmas, vinculando-as a um curso e, opcionalmente, a um período letivo, e registrar as ocorrências observadas durante o período da turma (problemas, deficiências, casos de sucesso, observações de participantes e pontuações do instrutor).

## 2. Quem pode usar

- **Consulta da lista, dos detalhes e das ocorrências:** qualquer usuário autenticado, inclusive o perfil **Consulta**.
- **Cadastro, edição, cancelamento de turmas e gestão de ocorrências** (criar, editar e remover): perfis com a permissão `REGISTROS_GERENCIAR` (Administrador e Coordenação por padrão), validada pelo backend.

## 3. Antes de começar

- O curso da turma deve estar cadastrado.
- Opcionalmente, o período letivo deve estar cadastrado.
- Tenha em mãos o código, as datas de início/fim e a quantidade de alunos.
- Para registrar uma ocorrência, tenha a data em que ela foi observada, o tipo, a descrição e, no caso de **Pontuação do instrutor**, a pontuação (0 a 10) e o instrutor cadastrado.

## 4. Tela

**Lista de Turmas:**

- Título **Turmas** e botão **Nova turma**.
- Campo **Buscar** com o texto **Filtrar por código**.
- Colunas: **Código**, **Curso**, **Período letivo**, **Início**, **Fim**, **Alunos**, **Situação** (*Ativa*, *Concluída* ou *Cancelada*) e **Ações**.
- Em **Ações**: **Detalhes** (ícone de visualização, visível para todos os usuários autenticados), **Editar** e **Cancelar** (desabilitado para turmas canceladas; ações de escrita ocultas sem `REGISTROS_GERENCIAR`).
- Sem registros: **Nenhuma turma encontrada.**

**Detalhes da turma:**

- Cabeçalho com código, curso, período letivo, datas de início/fim, quantidade de alunos e situação (*Ativa*, *Concluída* ou *Cancelada*).
- Botões **Editar** (oculto sem `REGISTROS_GERENCIAR`) e **Voltar**.
- Seção **Ocorrências**:
  - Título **Ocorrências** e botão **Nova ocorrência** (oculto sem `REGISTROS_GERENCIAR` ou em turma cancelada).
  - Colunas: **Data**, **Tipo**, **Descrição**, **Instrutor**, **Pontuação** e **Ações**.
  - Em **Ações**: **Editar** e **Remover** (ocultos sem `REGISTROS_GERENCIAR` ou em turma cancelada).
  - Sem registros: **Nenhuma ocorrência registrada.**
  - Em turma cancelada, aviso: **Turma cancelada: as ocorrências estão disponíveis somente para consulta.**

**Diálogo Nova ocorrência / Editar ocorrência:**

- Campos: **Tipo**, **Data da ocorrência**, **Descrição**, **Pontuação** (exibida apenas para *Pontuação do instrutor*) e **Instrutor** (obrigatório para *Pontuação do instrutor*; opcional nos demais tipos, com a opção **Nenhum**).
- Botões **Cancelar** e **Criar** (nova) ou **Salvar** (edição).

**Diálogo Nova turma / Editar turma:**

- Campos: **Código**, **Curso** (desabilitado na edição), **Período letivo (opcional)** com a opção **Nenhum**, **Data inicial**, **Data final** e **Quantidade de alunos**.
- Botões **Cancelar** e **Criar** (nova) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar uma turma

1. Acesse **Turmas** no menu lateral.
2. Clique em **Nova turma**.
3. Informe **Código**, selecione o **Curso** e, se desejado, o **Período letivo**.
4. Informe **Data inicial**, **Data final** e **Quantidade de alunos**.
5. Clique em **Criar**.

**Resultado esperado:** a turma é criada e a mensagem **Turma criada.** é exibida.

### 5.2 Editar uma turma

1. Na lista ou em **Detalhes da turma**, clique em **Editar**.
2. Altere **Código**, **Período letivo**, datas e/ou **Quantidade de alunos**. O curso não pode ser alterado na edição.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Turma atualizada.** é exibida.

### 5.3 Cancelar uma turma

1. Na lista, clique em **Cancelar** (ícone de bloqueio).
2. No diálogo **Cancelar turma**, confirme **Deseja cancelar a turma "<código>"?**

**Resultado esperado:** a situação passa para **Cancelada** e a mensagem **Turma cancelada.** é exibida.

### 5.4 Consultar os detalhes e as ocorrências de uma turma

1. Acesse **Turmas** no menu lateral.
2. Na coluna **Ações**, clique em **Detalhes** (ícone de visualização).
3. Consulte os dados da turma e a seção **Ocorrências**, ordenada da ocorrência mais recente para a mais antiga.

**Resultado esperado:** a página **Detalhes da turma** exibe o cabeçalho com os dados da turma e a tabela de ocorrências (ou **Nenhuma ocorrência registrada.**). Para voltar, clique em **Voltar**.

### 5.5 Registrar uma ocorrência

1. Em **Detalhes da turma**, na seção **Ocorrências**, clique em **Nova ocorrência**.
2. Selecione o **Tipo**.
3. Informe a **Data da ocorrência** (dentro do período da turma).
4. Preencha a **Descrição**.
5. Se o tipo for **Pontuação do instrutor**, informe a **Pontuação** (0 a 10) e selecione o **Instrutor**.
6. Nos demais tipos, opcionalmente selecione um **Instrutor** ou mantenha **Nenhum**.
7. Clique em **Criar**.

**Resultado esperado:** a ocorrência é incluída na lista e a mensagem **Ocorrência criada.** é exibida.

### 5.6 Editar uma ocorrência

1. Em **Detalhes da turma**, na linha da ocorrência, clique em **Editar**.
2. Altere **Tipo**, **Data da ocorrência**, **Descrição**, **Pontuação** e/ou **Instrutor** conforme as regras do tipo.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Ocorrência atualizada.** é exibida e a lista é recarregada.

### 5.7 Remover uma ocorrência

1. Em **Detalhes da turma**, na linha da ocorrência, clique em **Remover**.
2. No diálogo **Remover ocorrência**, confirme a mensagem **Deseja remover a ocorrência "<tipo>" de <data>?**
3. Confirme a remoção.

**Resultado esperado:** a ocorrência é removida da lista e a mensagem **Ocorrência removida.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Código | Sim | Até 50 caracteres; erro **Informe o código**. | T2026-1 |
| Curso | Sim | Obrigatório na criação; não editável depois; erro **Selecione o curso**. | Técnico em Informática |
| Período letivo (opcional) | Não | Opção **Nenhum** remove o vínculo. | 2026.1 |
| Data inicial | Sim | Data; erro **Informe a data inicial**. | 01/02/2026 |
| Data final | Sim | Igual ou posterior à data inicial; erro **Informe a data final** e **A data final deve ser igual ou posterior à data inicial.** | 30/06/2026 |
| Quantidade de alunos | Sim | Inteiro não negativo; erros **Informe a quantidade de alunos** e **A quantidade não pode ser negativa**. | 35 |

**Ocorrências da turma:**

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Tipo | Sim | **Problema**, **Deficiência**, **Caso de sucesso**, **Observação de participante** ou **Pontuação do instrutor**; erro **Selecione o tipo**. | Caso de sucesso |
| Data da ocorrência | Sim | Data dentro do período da turma; erros **Informe a data da ocorrência** e **A data deve estar entre a data inicial e a data final da turma.** | 19/12/2026 |
| Descrição | Sim | Texto livre não vazio, até 2.000 caracteres; erros **Informe a descrição** e **A descrição deve ter no máximo 2000 caracteres**. | Turma concluiu o módulo com bom desempenho. |
| Pontuação | Somente para **Pontuação do instrutor** | Inteiro de 0 a 10; erros **Informe a pontuação** e **A pontuação deve estar entre 0 e 10**. Nos demais tipos deve ficar nula. | 9 |
| Instrutor | Obrigatório para **Pontuação do instrutor**; opcional nos demais | Deve ser um instrutor cadastrado; opção **Nenhum** nos demais tipos; erro **Selecione o instrutor**. | Maria Silva |

## 7. Prévias, confirmações e efeitos

- **Cancelar** exige confirmação; a turma cancelada não pode ser cancelada novamente pela tela.
- A turma cancelada permite apenas consultar os detalhes e as ocorrências; as ações **Nova ocorrência**, **Editar** e **Remover** ficam ocultas e o backend recusa a escrita.
- **Remover ocorrência** exige confirmação; a remoção é física e registrada na auditoria, assim como a inclusão e a alteração.
- A turma é usada nas programações e na agenda; a quantidade de alunos é considerada na validação de capacidade do ambiente.
- Não há cadastro individual de alunos.
- Cada disciplina de uma turma tem um único instrutor responsável na v1.
- A mudança de situação é registrada na auditoria.
- As ocorrências não alteram a situação da turma nem geram encontros na agenda.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o código” | Código vazio. | Preencha o código. |
| “Selecione o curso” | Curso não selecionado. | Selecione o curso. |
| “Informe a data inicial” / “Informe a data final” | Datas vazias. | Informe as datas. |
| “A data final deve ser igual ou posterior à data inicial.” | Intervalo invertido. | Corrija as datas. |
| “Informe a quantidade de alunos” / “A quantidade não pode ser negativa” | Quantidade vazia ou negativa. | Informe um número igual ou maior que zero. |
| “Não foi possível carregar as turmas.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível cancelar a turma.” | Falha na operação ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar a turma. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |
| “Não foi possível carregar as ocorrências.” | Falha ao listar as ocorrências da turma. | Recarregue a página ou tente novamente. |
| “A data deve estar entre a data inicial e a data final da turma.” | Data da ocorrência fora do período da turma. | Informe uma data dentro do período da turma. |
| “A pontuação deve estar entre 0 e 10” / “Informe a pontuação” | Pontuação ausente ou fora da faixa para **Pontuação do instrutor**. | Informe um inteiro de 0 a 10. |
| “Selecione o instrutor” / “Instrutor informado não encontrado.” | Instrutor ausente na pontuação ou vínculo inválido. | Selecione um instrutor cadastrado. |
| “Não é possível alterar ocorrências de uma turma cancelada.” | Tentativa de escrita em turma cancelada (inclusive chamada direta à API). | Consulte somente; para alterar, use uma turma ativa ou concluída. |
| “Não foi possível salvar a ocorrência. Tente novamente.” (ou *detail* da API) | Falha de validação, permissão ou gravação. | Leia o detalhe, corrija os dados ou solicite a permissão `REGISTROS_GERENCIAR`. |
| “Não foi possível remover a ocorrência.” | Falha ao remover ou permissão insuficiente. | Leia o detalhe e tente novamente. |

## 9. Dicas e limitações

- O curso da turma não pode ser trocado na edição.
- A situação é alterada apenas pela ação **Cancelar**; não há ação na tela para marcar como **Concluída** nem para reativar turma cancelada nesta versão.
- A situação **Concluída** pode ser exibida na lista quando definida pelos dados retornados pela API.
- As ocorrências da turma estão disponíveis apenas no Web nesta versão; o Mobile continua com a consulta de turmas sem a sublista.
- A sublista não possui filtros nem upload de anexos na v1; a ordenação é sempre da ocorrência mais recente para a mais antiga.
- Evite registrar dados pessoais desnecessários na descrição das ocorrências; a descrição é exibida em texto puro e fica disponível a todos os usuários autenticados, inclusive ao perfil Consulta.
- O perfil **Consulta** visualiza ocorrências, mas não visualiza nem executa **Nova ocorrência**, **Editar** ou **Remover**; chamadas diretas de escrita à API retornam HTTP 403.

## 10. Referências

- Documentação Funcional 1.4 — §11.
- Regras de Negócio — §9.
- [Cursos](./cursos.md), [Períodos Letivos](./periodos-letivos.md), [Ambientes](./ambientes.md), [Programações](./programacoes.md).
