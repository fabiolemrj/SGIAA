# Feriados/Recessos — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, editar e remover feriados e recessos (datas sem aula) que são considerados no cálculo da agenda.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- Tenha em mãos o nome, a data ou o período (data inicial e final) e, se desejado, uma descrição.

## 4. Tela

**Lista de Feriados e Recessos:**

- Título **Feriados e Recessos** (no menu lateral, item **Feriados/Recessos**) e botão **Novo feriado/recesso**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Nome**, **Início**, **Fim**, **Descrição** e **Ações**.
- Em **Ações**: **Editar** e **Remover**.
- Sem registros: **Nenhum feriado/recesso encontrado.**

**Diálogo Novo feriado/recesso / Editar feriado/recesso:**

- Campos: **Nome**, **Data inicial**, **Data final (opcional)** e **Descrição**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Cadastrar um feriado/recesso

1. Acesse **Feriados/Recessos** no menu lateral.
2. Clique em **Novo feriado/recesso**.
3. Informe **Nome** e **Data inicial**. Se for um período, informe também **Data final (opcional)**.
4. Opcionalmente, preencha **Descrição**.
5. Clique em **Criar**.

**Resultado esperado:** o registro é criado e a mensagem **Feriado/recesso criado.** é exibida.

### 5.2 Editar um feriado/recesso

1. Na lista, clique em **Editar**.
2. Altere os dados desejados.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Feriado/recesso atualizado.** é exibida.

### 5.3 Remover um feriado/recesso

1. Na lista, clique em **Remover**.
2. No diálogo **Remover feriado/recesso**, confirme **Deseja remover "<nome>"? Esta ação não poderá ser desfeita.**
3. Confirme a remoção.

**Resultado esperado:** o registro é removido e a mensagem **Feriado/recesso removido.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome | Sim | Até 150 caracteres; erro **Informe o nome**. | Natal |
| Data inicial | Sim | Data; erro **Informe a data inicial**. | 25/12/2026 |
| Data final (opcional) | Não | Igual ou posterior à data inicial; erro **A data final deve ser igual ou posterior à data inicial.** | 01/01/2027 |
| Descrição | Não | Até 500 caracteres. | Recesso de fim de ano. |

## 7. Prévias, confirmações e efeitos

- **Remover** exige confirmação e não pode ser desfeito.
- As datas cadastradas (da **Data inicial** até a **Data final**, quando informada) são ignoradas no cálculo de geração, recálculo e reorganização de encontros; o sistema avança para a próxima data selecionada disponível, preservando a carga horária prevista.
- O cadastro não altera automaticamente encontros já gerados; para ajustar a agenda existente após incluir/remover uma data, gere nova prévia e utilize o recálculo ou a reorganização da programação.
- Alterações são registradas na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe a data inicial” | Data inicial vazia. | Informe a data. |
| “A data final deve ser igual ou posterior à data inicial.” | Período invertido. | Corrija as datas. |
| “Não foi possível carregar feriados e recessos.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível remover o feriado/recesso.” | Falha na remoção ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar o feriado/recesso. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |

## 9. Dicas e limitações

- O cadastro não possui campo de **tipo** (feriado x recesso); o nome/descrição livre identifica o evento.
- A remoção é definitiva e exige confirmação.
- Para intervalos longos, informe **Data final**; para um único dia, deixe-a em branco.

## 10. Referências

- Documentação Funcional 1.4 — §14.5.
- Regras de Negócio — §12, §13.
- [Programações](./programacoes.md), [Agenda](./agenda.md), [Reorganização](./reorganizacao.md).
