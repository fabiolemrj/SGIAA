# Ambientes — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar e inativar ambientes (salas e espaços) que podem ser associados opcionalmente a programações e encontros.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- Tenha em mãos o nome, a capacidade máxima e, se desejado, a descrição do ambiente.

## 4. Tela

**Lista de Ambientes:**

- Título **Ambientes** e botão **Novo ambiente**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Nome**, **Descrição**, **Capacidade**, **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Editar** e **Inativar** (desabilitado para ambientes inativos).
- Sem registros: **Nenhum ambiente encontrado.**

**Diálogo Novo ambiente / Editar ambiente:**

- Campos: **Nome**, **Capacidade máxima** e **Descrição**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar um ambiente

1. Acesse **Ambientes** no menu lateral.
2. Clique em **Novo ambiente**.
3. Informe **Nome**, **Capacidade máxima** e, opcionalmente, **Descrição**.
4. Clique em **Criar**.

**Resultado esperado:** o ambiente é criado e a mensagem **Ambiente criado.** é exibida.

### 5.2 Editar um ambiente

1. Na lista, clique em **Editar**.
2. Altere os dados desejados.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Ambiente atualizado.** é exibida.

### 5.3 Inativar um ambiente

1. Na lista, clique em **Inativar**.
2. No diálogo **Inativar ambiente**, confirme **Deseja inativar o ambiente "<nome>"?**

**Resultado esperado:** o ambiente passa para **Inativo** e a mensagem **Ambiente inativado.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome | Sim | Até 150 caracteres; erro **Informe o nome**. | Sala 101 |
| Capacidade máxima | Sim | Maior que zero; erros **Informe a capacidade** e **A capacidade deve ser maior que zero**. | 40 |
| Descrição | Não | Até 500 caracteres. | Sala com projetor. |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação; o ambiente não é excluído fisicamente.
- Ambientes inativos não aparecem nas seleções de programação.
- Quando o ambiente é informado em uma programação/encontro, o backend valida: ambiente ativo, disponível em todas as ocorrências, sem sobreposição de horário e com capacidade suficiente para a turma.
- Sem ambiente informado, não são validadas ocupação nem capacidade.
- Conflitos de ambiente e de instrutor são independentes.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe a capacidade” / “A capacidade deve ser maior que zero” | Capacidade vazia ou inválida. | Informe valor maior que zero. |
| “Não foi possível carregar os ambientes.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível inativar o ambiente.” | Falha na operação ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar o ambiente. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |
| Mensagem de conflito ao gerar/remanejar | Ambiente indisponível, sobreposto ou com capacidade insuficiente. | Escolha outro ambiente ou ajuste horários/capacidade. |

## 9. Dicas e limitações

- A versão atual do formulário possui **Nome**, **Capacidade máxima** e **Descrição**; o campo de **recursos** previsto na regra funcional não está disponível nesta tela.
- Não há ação de reativar ambiente nem exclusão definitiva na interface.

## 10. Referências

- Documentação Funcional 1.4 — §10.
- Regras de Negócio — §8, §13.
- [Programações](./programacoes.md), [Agenda](./agenda.md), [Turmas](./turmas.md).
