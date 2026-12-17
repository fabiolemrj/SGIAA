# Períodos Letivos — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar e inativar períodos letivos, usados opcionalmente no vínculo de turmas.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- Tenha definidos o nome e o intervalo de datas do período.

## 4. Tela

**Lista de Períodos Letivos:**

- Título **Períodos Letivos** e botão **Novo período**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Nome**, **Início**, **Fim**, **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Editar** e **Inativar** (desabilitado para períodos inativos).
- Sem registros: **Nenhum período letivo encontrado.**

**Diálogo Novo período letivo / Editar período letivo:**

- Campos: **Nome**, **Data inicial** e **Data final**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar um período letivo

1. Acesse **Períodos Letivos** no menu lateral.
2. Clique em **Novo período**.
3. Informe **Nome**, **Data inicial** e **Data final**.
4. Clique em **Criar**.

**Resultado esperado:** o período é criado e a mensagem **Período letivo criado.** é exibida.

### 5.2 Editar um período letivo

1. Na lista, clique em **Editar**.
2. Altere os dados desejados.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Período letivo atualizado.** é exibida.

### 5.3 Inativar um período letivo

1. Na lista, clique em **Inativar**.
2. No diálogo **Inativar período letivo**, confirme **Deseja inativar o período "<nome>"?**

**Resultado esperado:** o período passa para **Inativo** e a mensagem **Período letivo inativado.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome | Sim | Até 150 caracteres; erro **Informe o nome**. | 2026.1 |
| Data inicial | Sim | Data; erro **Informe a data inicial**. | 01/02/2026 |
| Data final | Sim | Igual ou posterior à inicial; erro **Informe a data final** e **A data final deve ser igual ou posterior à data inicial.** | 30/06/2026 |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação; o período não é excluído fisicamente.
- O período letivo é opcional no vínculo com turmas; a agenda **não depende** de períodos cadastrados para funcionar.
- A mudança de situação é registrada na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe a data inicial” / “Informe a data final” | Datas vazias. | Informe as datas. |
| “A data final deve ser igual ou posterior à data inicial.” | Intervalo invertido. | Corrija as datas. |
| “Não foi possível carregar os períodos letivos.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível inativar o período letivo.” | Falha na operação ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar o período letivo. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |

## 9. Dicas e limitações

- Períodos inativos não aparecem nas seleções de vínculo com turmas.
- Não há ação de reativar período nem exclusão definitiva na interface nesta versão.

## 10. Referências

- Documentação Funcional 1.4 — §12.
- Regras de Negócio — §10.
- [Turmas](./turmas.md), [Agenda](./agenda.md).
