# Módulos — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar e inativar módulos, que agrupam disciplinas dentro de um curso.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- O curso ao qual o módulo pertence deve estar cadastrado.

## 4. Tela

**Lista de Módulos:**

- Título **Módulos** e botão **Novo módulo**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Ordem**, **Nome**, **Curso**, **Descrição**, **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Editar** e **Inativar** (desabilitado para módulos inativos).
- Sem registros: **Nenhum módulo encontrado.**

**Diálogo Novo módulo / Editar módulo:**

- Campos: **Curso**, **Nome**, **Ordem**, **Descrição**.
- Na edição, o campo **Curso** fica desabilitado.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar um módulo

1. Acesse **Módulos** no menu lateral.
2. Clique em **Novo módulo**.
3. Selecione o **Curso**, informe **Nome**, **Ordem** e, opcionalmente, **Descrição**.
4. Clique em **Criar**.

**Resultado esperado:** o módulo é criado e a mensagem **Módulo criado.** é exibida.

### 5.2 Editar um módulo

1. Na lista, clique em **Editar**.
2. Altere **Nome**, **Ordem** e/ou **Descrição**. O curso não pode ser alterado na edição.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Módulo atualizado.** é exibida.

### 5.3 Inativar um módulo

1. Na lista, clique em **Inativar**.
2. No diálogo **Inativar módulo**, confirme **Deseja inativar o módulo "<nome>"?**

**Resultado esperado:** o módulo passa para **Inativo** e a mensagem **Módulo inativado.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Curso | Sim | Obrigatório na criação; não editável depois; erro **Selecione o curso**. | Técnico em Informática |
| Nome | Sim | Até 200 caracteres; erro **Informe o nome**. | Módulo Básico |
| Ordem | Sim | Inteiro maior que zero; erros **Informe a ordem** e **A ordem deve ser maior que zero**. | 1 |
| Descrição | Não | Até 1000 caracteres. | — |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação; o módulo não é excluído fisicamente.
- A **Ordem** do módulo é considerada na ordenação da geração automática quando não há ordem personalizada.
- Módulos inativos não aparecem nas seleções de novas programações.
- A mudança de situação é registrada na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Selecione o curso” | Curso não selecionado. | Selecione o curso. |
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe a ordem” | Ordem vazia. | Informe a ordem. |
| “A ordem deve ser maior que zero” | Ordem igual a zero ou negativa. | Informe valor maior que zero. |
| “Não foi possível carregar os módulos.” | Falha ao listar. | Recarregue ou tente novamente. |
| “Não foi possível inativar o módulo.” | Falha na operação ou permissão insuficiente. | Leia o detalhe e tente novamente. |
| “Não foi possível salvar o módulo. Tente novamente.” (ou *detail* da API) | Falha de validação ou gravação. | Corrija conforme o detalhe. |

## 9. Dicas e limitações

- O curso do módulo não pode ser trocado na edição; para mudar o vínculo, é necessário criar um novo módulo.
- Não há ação de reativar módulo nem exclusão definitiva na interface nesta versão.

## 10. Referências

- Documentação Funcional 1.4 — §7.2.
- Regras de Negócio — §5.
- [Cursos](./cursos.md), [Disciplinas](./disciplinas.md).
