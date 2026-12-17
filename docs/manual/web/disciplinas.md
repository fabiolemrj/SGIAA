# Disciplinas — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar e inativar disciplinas, com carga horária, duração padrão e duração específica dos encontros.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- O módulo ao qual a disciplina pertence deve estar cadastrado.

## 4. Tela

**Lista de Disciplinas:**

- Título **Disciplinas** e botão **Nova disciplina**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Nome**, **Módulo**, **Carga horária** (em horas), **Duração padrão** (em minutos), **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Editar** e **Inativar** (desabilitado para disciplinas inativas).
- Sem registros: **Nenhuma disciplina encontrada.**

**Diálogo Nova disciplina / Editar disciplina:**

- Campos: **Módulo**, **Nome**, **Carga horária (horas)**, **Duração padrão (minutos, opcional)**, **Duração específica (minutos, opcional)** e **Descrição**.
- Na edição, o campo **Módulo** fica desabilitado.
- Botões **Cancelar** e **Criar** (nova) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar uma disciplina

1. Acesse **Disciplinas** no menu lateral.
2. Clique em **Nova disciplina**.
3. Selecione o **Módulo**, informe **Nome** e **Carga horária (horas)**.
4. Opcionalmente, informe **Duração padrão (minutos)**, **Duração específica (minutos)** e **Descrição**.
5. Clique em **Criar**.

**Resultado esperado:** a disciplina é criada e a mensagem **Disciplina criada.** é exibida.

### 5.2 Editar uma disciplina

1. Na lista, clique em **Editar**.
2. Altere **Nome**, **Carga horária**, durações e/ou **Descrição**. O módulo não pode ser alterado na edição.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Disciplina atualizada.** é exibida.

### 5.3 Inativar uma disciplina

1. Na lista, clique em **Inativar**.
2. No diálogo **Inativar disciplina**, confirme **Deseja inativar a disciplina "<nome>"?**

**Resultado esperado:** a disciplina passa para **Inativo** e a mensagem **Disciplina inativada.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Módulo | Sim | Obrigatório na criação; não editável depois; erro **Selecione o módulo**. | Módulo Básico |
| Nome | Sim | Até 200 caracteres; erro **Informe o nome**. | Lógica de Programação |
| Carga horária (horas) | Sim | Maior que zero; erros **Informe a carga horária** e **A carga horária deve ser maior que zero**. | 80 |
| Duração padrão (minutos, opcional) | Não | Duração usual de cada encontro. | 60 |
| Duração específica (minutos, opcional) | Não | Quando definida, prevalece sobre a duração padrão. | 90 |
| Descrição | Não | Até 1000 caracteres. | — |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação; a disciplina não é excluída fisicamente.
- Disciplinas inativas não aparecem nas seleções de novas programações nem na criação de aptidões.
- Alterações de carga horária após a geração de encontros exigem recálculo/reorganização com prévia e confirmação.
- A disciplina precisa ter duração configurada (padrão ou específica) para permitir a geração de encontros.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Selecione o módulo” | Módulo não selecionado. | Selecione o módulo. |
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe a carga horária” / “A carga horária deve ser maior que zero” | Carga horária vazia ou inválida. | Informe valor maior que zero. |
| “A disciplina não possui duração de encontro configurada.” (ao gerar/recalcular) | Sem duração padrão nem específica. | Configure a duração da disciplina. |
| “Não foi possível carregar as disciplinas.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível inativar a disciplina.” | Falha na operação ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar a disciplina. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |

## 9. Dicas e limitações

- O módulo da disciplina não pode ser trocado na edição.
- Não há tela nesta versão para configurar a **sequência de disciplinas** dentro do curso (regra funcional §7.4); a sequência não é editável pela interface.
- Não há ação de reativar disciplina nem exclusão definitiva na interface.

## 10. Referências

- Documentação Funcional 1.4 — §7.3, §7.4.
- Regras de Negócio — §5, §12.
- [Módulos](./modulos.md), [Programações](./programacoes.md), [Instrutores](./instrutores.md).
