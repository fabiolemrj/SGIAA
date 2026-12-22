# Programações — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Criar e manter programações de disciplinas para turmas, gerar os encontros da agenda com prévia e confirmação, e consultar/alterar os encontros de cada programação.

## 2. Quem pode usar

- **Consulta:** usuários autenticados com acesso à programação.
- **Criar, editar, remover, gerar e alterar encontros:** operações protegidas pelo backend e sujeitas às permissões do perfil.
- **Reorganizar período:** exige `CALENDARIO_REORGANIZAR_PERIODOS` (ver [Reorganização](./reorganizacao.md)).

## 3. Antes de começar

- Cursos, módulos, disciplinas e turmas cadastrados e ativos.
- Instrutores e ambientes cadastrados (opcionais na programação, mas, quando informados, são validados).
- Para gerar encontros, a disciplina deve ter carga horária e duração configuradas.

## 4. Tela

**Lista de Programações:**

- Título **Programações** e botão **Nova programação**.
- Colunas: **Disciplina**, **Turma**, **Instrutor**, **Período**, **Dias**, **Horário** e **Ações**.
- Em **Ações**, os botões: **Detalhes**, **Editar**, **Remover** e **Geração** (menu com **Gerar prévia**, **Confirmar geração** e **Recalcular**).
- Sem registros: **Nenhuma programação encontrada.**

**Diálogo Nova programação / Editar programação:**

- Campos: **Curso**, **Módulo**, **Disciplina**, **Turma** (somente na criação), **Instrutor (opcional)**, **Ambiente (opcional)**, **Data inicial**, **Data final**, **Hora de início**, **Hora de término** e **Dias da semana** (Segunda a Domingo).
- **Instrutor (opcional)** exibe somente instrutores ativos com aptidão **Apto** para a disciplina selecionada; sem instrutores habilitados, é exibido **Nenhum instrutor habilitado para a disciplina selecionada.**.
- Botões **Cancelar** e **Criar** (na criação) ou **Salvar** (na edição).

**Detalhes da programação:**

- Cabeçalho com disciplina, turma, período, horário e instrutor.
- Menu **Geração** com **Gerar prévia**, **Confirmar geração**, **Recalcular** e **Reorganizar período**.
- Botão **Voltar**.
- Seção **Encontros** com botão **Novo encontro** e tabela com **Data**, **Horário**, **Duração**, **Instrutor**, **Ambiente**, **Situação** e **Ações** (**Remanejar**, **Alterar situação** e **Histórico**).
- Sem encontros: **Nenhum encontro gerado.**

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar uma programação

1. Acesse **Programações** no menu lateral.
2. Clique em **Nova programação**.
3. Selecione **Curso**, depois **Módulo** e **Disciplina** (as listas são filtradas pelos itens ativos do nível anterior).
4. Selecione a **Turma**.
5. Opcionalmente, selecione **Instrutor** (somente habilitados com aptidão **Apto** para a disciplina, ou **Sem instrutor**) e **Ambiente** (ou **Sem ambiente**).
6. Informe **Data inicial**, **Data final**, **Hora de início** e **Hora de término**.
7. Marque ao menos um dia em **Dias da semana**.
8. Clique em **Criar**.

**Resultado esperado:** a programação é criada e a mensagem **Programação criada.** é exibida; a lista é atualizada.

### 5.2 Editar uma programação

1. Na lista, clique em **Editar** (ícone de lápis) na programação desejada.
2. Altere **Instrutor** (somente habilitados para a disciplina), **Ambiente**, **Data inicial**, **Data final**, horários e/ou **Dias da semana**. Curso, módulo, disciplina e turma não são alterados na edição. Se o instrutor atual não possuir habilitação, ele aparece como **&lt;nome&gt; (sem habilitação)** enquanto não for trocado.
3. Clique em **Salvar**.

**Resultado esperado:** a programação é atualizada e a mensagem **Programação atualizada.** é exibida.

### 5.3 Remover uma programação

1. Na lista, clique em **Remover** (ícone de lixeira).
2. No diálogo **Remover programação**, confirme a exclusão da programação da disciplina/turma exibida.

**Resultado esperado:** a programação é removida e a mensagem **Programação removida.** é exibida.

### 5.4 Gerar a prévia dos encontros

1. No menu **Geração** da lista ou dos detalhes, escolha **Gerar prévia** (ou use o botão **Geração > Gerar prévia**).
2. No diálogo **Prévia da geração**, verifique:
   - **Carga horária totalmente coberta pelo período.** (verde) ou **O período não comporta toda a carga horária.** (alerta);
   - a quantidade de encontros previstos;
   - a lista de datas, horários e duração em minutos de cada encontro;
   - eventuais **avisos** (alerta) e **erros** (vermelho).
3. Clique em **Fechar**.

**Resultado esperado:** a prévia é apenas uma simulação; nenhum encontro é gravado.

### 5.5 Confirmar a geração dos encontros

1. No menu **Geração**, escolha **Confirmar geração**.
2. No diálogo **Confirmar geração**, confirme a pergunta **Gerar e persistir os encontros desta programação?**
3. Aguarde a mensagem **N encontro(s) gerado(s).**

**Resultado esperado:** os encontros são persistidos e exibidos em **Detalhes da programação**. A confirmação é recusada se houver conflitos, se o período for insuficiente ou se a programação já possuir encontros gerados.

### 5.6 Recalcular (prévia do recálculo)

1. No menu **Geração**, escolha **Recalcular**.
2. No diálogo **Prévia do recálculo**, verifique:
   - **Carga horária totalmente coberta.** ou **O período não comporta toda a carga horária.**;
   - a quantidade de encontros realizados preservados e de futuros substituídos;
   - a lista dos encontros futuros previstos, avisos e erros.
3. Clique em **Fechar**.

**Resultado esperado:** a prévia é exibida. Nesta versão, o Web não possui ação de confirmação do recálculo; a prévia é informativa. Para efetivar mudanças de período com prévia e confirmação, utilize a **Reorganização** (ver [Reorganização](./reorganizacao.md)).

### 5.7 Consultar os detalhes e os encontros da programação

1. Na lista, clique em **Detalhes** (ícone de olho) ou no item.
2. No cabeçalho, consulte disciplina, turma, período, horário e instrutor.
3. Na tabela **Encontros**, consulte data, horário, duração, instrutor, ambiente e situação.
4. Use as ações de cada encontro (**Remanejar**, **Alterar situação**, **Histórico**) ou clique em **Novo encontro** para incluir um encontro manualmente.

**Resultado esperado:** os dados da programação e seus encontros são exibidos.

### 5.8 Criar um encontro manualmente

1. Em **Detalhes da programação**, clique em **Novo encontro**.
2. No diálogo **Novo encontro**, preencha **Data**, **Hora de início**, **Hora de término**, **Duração (minutos)**, e opcionalmente **Instrutor** (somente habilitados para a disciplina da programação) e **Ambiente** (previamente preenchidos com os dados da programação).
3. Clique em **Criar**.

**Resultado esperado:** o encontro é criado e a mensagem **Encontro criado.** é exibida.

### 5.9 Remanejar, alterar situação ou consultar histórico

- **Remanejar** (lápis no calendário): abre **Remanejar encontro** com **Data**, **Hora de início**, **Hora de término**, **Instrutor (opcional)** e **Ambiente (opcional)**; clique em **Salvar**. Resultado: **Encontro remanejado.** Ao alterar data ou horário, o encontro fica **Fixado** na nova data (selo **Fixado** na tabela) e o restante da disciplina e as disciplinas subsequentes da turma são reorganizados automaticamente; encontros conflitantes são remanejados.
- **Alterar situação** (ícone de regra): abre **Alterar situação** com as opções **Programada**, **Realizada**, **Cancelada**, **Remarcada** e **Pendente**; clique em **Salvar**. Resultado: **Situação atualizada.** Ao escolher **Cancelada**, a programação e as disciplinas subsequentes da turma são reorganizadas automaticamente (ver [Reorganização](./reorganizacao.md)).
- **Histórico** (ícone de relógio): abre **Histórico do encontro**; clique em **Fechar**. Sem registros: **Sem registros de histórico.**

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Curso | Sim (criação) | Lista apenas cursos ativos. | — |
| Módulo | Sim (criação) | Filtrado pelo curso selecionado; apenas módulos ativos. | — |
| Disciplina | Sim (criação) | Filtrada pelo módulo selecionado; apenas disciplinas ativas. | — |
| Turma | Sim (criação) | Lista apenas turmas ativas. | — |
| Instrutor (opcional) | Não | Lista apenas instrutores ativos com aptidão **Apto** para a disciplina; “Sem instrutor” é permitido. | — |
| Ambiente (opcional) | Não | Lista apenas ambientes ativos; “Sem ambiente” é permitido. | — |
| Data inicial / Data final | Sim | Período da programação; erro **Obrigatória** se vazio. | 01/12/2026 |
| Hora de início / Hora de término | Sim | A hora de início deve ser anterior à de término. | 19:00 / 21:00 |
| Dias da semana | Sim | Ao menos um dia entre Segunda e Domingo; erro **Selecione ao menos um dia da semana**. | Segunda, Quarta |
| Duração (minutos) | Sim (novo encontro) | Maior que zero; erro **Informe a duração** / **Deve ser maior que zero**. | 60 |
| Data / horários (encontro) | Sim | Obrigatórios no remanejamento e na criação. | — |

## 7. Prévias, confirmações e efeitos

- **Gerar prévia** não grava dados; **Confirmar geração** grava os encontros e revalida as condições.
- A confirmação é recusada quando: a programação já possui encontros gerados; há conflitos de instrutor ou ambiente; o período é insuficiente para a carga horária; a disciplina iniciaria antes do término previsto da disciplina anterior da sequência curricular; ou nenhum encontro foi gerado.
- Encontros remanejados manualmente (data/horário) ficam marcados como **Fixado** e são preservados nas reorganizações seguintes; encontros cancelados também são preservados (situação **Cancelada** e histórico).
- A carga não divisível resulta no último encontro com duração reduzida; feriados e recessos são ignorados no cálculo, preservando a carga horária prevista.
- **Recalcular** exibe apenas a prévia nesta versão.
- **Remover** exclui a programação definida no diálogo de confirmação; a ação não é desfeita pela mensagem de sucesso exibida.
- Alterações de encontros e geração são registradas na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Selecione o curso” / “Selecione o módulo” / “Selecione a disciplina” / “Selecione a turma” | Campo obrigatório não selecionado. | Selecione o item indicado. |
| “Obrigatória” (em datas e horários) | Campo obrigatório em branco. | Informe a data ou o horário. |
| “Selecione ao menos um dia da semana” | Nenhum dia marcado. | Marque pelo menos um dia. |
| “A hora de início deve ser anterior à hora de término.” | Horários invertidos ou iguais. | Ajuste os horários. |
| “Não foi possível salvar a programação. Tente novamente.” (ou *detail* da API) | Erro de validação/conflito ou falha de gravação. | Leia o detalhe, corrija os dados e tente novamente. |
| “Não foi possível carregar os dados de referência.” | Falha ao carregar cursos, módulos, disciplinas, turmas, instrutores ou ambientes. | Feche o diálogo e tente novamente. |
| “Não foi possível gerar a prévia.” / “Não foi possível recalcular a prévia.” / “Não foi possível recalcular.” | Falha na simulação ou permissão insuficiente. | Verifique disciplina/carga/duração e tente novamente. |
| “Esta programação já possui encontros gerados. Use o recálculo ou a reorganização para alterar a agenda.” | Tentativa de gerar novamente uma programação que já tem encontros. | Utilize os detalhes, o recálculo ou a reorganização. |
| “A geração não pode ser confirmada com conflitos: …” | Conflitos de instrutor/ambiente/aptidão/disponibilidade nos encontros previstos. | Corrija os dados/conflitos indicados e gere nova prévia. |
| “A geração não pode ser confirmada: o período é insuficiente para a carga horária.” | Período menor que a carga horária. | Amplie o período ou ajuste a carga/duração. |
| “A disciplina não possui duração de encontro configurada.” | Disciplina sem duração padrão/específica válida. | Configure a duração na disciplina. |
| “Nenhum encontro foi gerado para confirmação.” | Nenhuma data válida no período (dias selecionados/feriados). | Ajuste datas, dias ou feriados/recessos. |
| “Não foi possível remover a programação.” | Falha ao excluir ou permissão insuficiente. | Tente novamente ou verifique a permissão. |

## 9. Dicas e limitações

- As opções de curso, módulo, disciplina, turma, instrutor e ambiente exibidas nos formulários consideram apenas registros ativos; instrutores também precisam estar habilitados (aptidão **Apto**) para a disciplina.
- Na edição, os vínculos de curso, módulo, disciplina e turma não são alterados; para trocar esses dados, crie outra programação.
- A geração não escolhe instrutor, ambiente nem horário: esses dados precisam ser informados na programação.
- A prévia de recálculo é apenas informativa nesta versão.

## 10. Referências

- Documentação Funcional 1.4 — §13, §14, §15, §16.
- Regras de Negócio — §11, §12, §13, §14.
- [Agenda](./agenda.md), [Reorganização](./reorganizacao.md).
- [Disciplinas](./disciplinas.md), [Turmas](./turmas.md), [Instrutores](./instrutores.md), [Ambientes](./ambientes.md), [Feriados/Recessos](./feriados-recessos.md).
