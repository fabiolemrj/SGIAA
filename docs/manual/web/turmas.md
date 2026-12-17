# Turmas — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar, editar e cancelar turmas, vinculando-as a um curso e, opcionalmente, a um período letivo.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- O curso da turma deve estar cadastrado.
- Opcionalmente, o período letivo deve estar cadastrado.
- Tenha em mãos o código, as datas de início/fim e a quantidade de alunos.

## 4. Tela

**Lista de Turmas:**

- Título **Turmas** e botão **Nova turma**.
- Campo **Buscar** com o texto **Filtrar por código**.
- Colunas: **Código**, **Curso**, **Período letivo**, **Início**, **Fim**, **Alunos**, **Situação** (*Ativa*, *Concluída* ou *Cancelada*) e **Ações**.
- Em **Ações**: **Editar** e **Cancelar** (desabilitado para turmas canceladas).
- Sem registros: **Nenhuma turma encontrada.**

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

1. Na lista, clique em **Editar**.
2. Altere **Código**, **Período letivo**, datas e/ou **Quantidade de alunos**. O curso não pode ser alterado na edição.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Turma atualizada.** é exibida.

### 5.3 Cancelar uma turma

1. Na lista, clique em **Cancelar** (ícone de bloqueio).
2. No diálogo **Cancelar turma**, confirme **Deseja cancelar a turma "<código>"?**

**Resultado esperado:** a situação passa para **Cancelada** e a mensagem **Turma cancelada.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Código | Sim | Até 50 caracteres; erro **Informe o código**. | T2026-1 |
| Curso | Sim | Obrigatório na criação; não editável depois; erro **Selecione o curso**. | Técnico em Informática |
| Período letivo (opcional) | Não | Opção **Nenhum** remove o vínculo. | 2026.1 |
| Data inicial | Sim | Data; erro **Informe a data inicial**. | 01/02/2026 |
| Data final | Sim | Igual ou posterior à data inicial; erro **Informe a data final** e **A data final deve ser igual ou posterior à data inicial.** | 30/06/2026 |
| Quantidade de alunos | Sim | Inteiro não negativo; erros **Informe a quantidade de alunos** e **A quantidade não pode ser negativa**. | 35 |

## 7. Prévias, confirmações e efeitos

- **Cancelar** exige confirmação; a turma cancelada não pode ser cancelada novamente pela tela.
- A turma é usada nas programações e na agenda; a quantidade de alunos é considerada na validação de capacidade do ambiente.
- Não há cadastro individual de alunos.
- Cada disciplina de uma turma tem um único instrutor responsável na v1.
- A mudança de situação é registrada na auditoria.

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

## 9. Dicas e limitações

- O curso da turma não pode ser trocado na edição.
- A situação é alterada apenas pela ação **Cancelar**; não há ação na tela para marcar como **Concluída** nem para reativar turma cancelada nesta versão.
- A situação **Concluída** pode ser exibida na lista quando definida pelos dados retornados pela API.

## 10. Referências

- Documentação Funcional 1.4 — §11.
- Regras de Negócio — §9.
- [Cursos](./cursos.md), [Períodos Letivos](./periodos-letivos.md), [Ambientes](./ambientes.md), [Programações](./programacoes.md).
