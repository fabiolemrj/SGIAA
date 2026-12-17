# Cursos — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Cadastrar, consultar e inativar cursos, primeiro nível da estrutura acadêmica.

## 2. Quem pode usar

- Perfis com acesso de gestão (Administrador, Coordenação), conforme permissões validadas pelo backend.

## 3. Antes de começar

- Acessar **Cursos** no menu lateral.
- Ter definidos o nome, a carga horária total e a descrição do curso.

## 4. Tela

**Lista de Cursos:**

- Título **Cursos** e botão **Novo curso**.
- Campo **Buscar** com o texto **Filtrar por nome**.
- Colunas: **Nome**, **Descrição**, **Carga horária** (em horas), **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Editar** e **Inativar** (desabilitado para cursos já inativos).
- Sem registros: **Nenhum curso encontrado.**

**Diálogo Novo curso / Editar curso:**

- Campos: **Nome**, **Carga horária total (horas)** e **Descrição**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar um curso

1. Acesse **Cursos** no menu lateral.
2. Clique em **Novo curso**.
3. Informe **Nome**, **Carga horária total (horas)** e, opcionalmente, **Descrição**.
4. Clique em **Criar**.

**Resultado esperado:** o curso é criado e a mensagem **Curso criado.** é exibida; a lista é atualizada.

### 5.2 Editar um curso

1. Na lista, clique em **Editar** (ícone de lápis) no curso desejado.
2. Altere **Nome**, **Carga horária total** e/ou **Descrição**.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Curso atualizado.** é exibida e os dados são atualizados.

### 5.3 Inativar um curso

1. Na lista, clique em **Inativar** (ícone de lixeira) no curso desejado.
2. No diálogo **Inativar curso**, confirme a pergunta **Deseja inativar o curso "<nome>"?**

**Resultado esperado:** o curso passa para **Inativo** e a mensagem **Curso inativado.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome | Sim | Até 150 caracteres; erro **Informe o nome**. | Técnico em Informática |
| Carga horária total (horas) | Sim | Maior que zero; erros **Informe a carga horária** e **A carga horária deve ser maior que zero**. | 1200 |
| Descrição | Não | Até 500 caracteres. | Formação técnica… |

## 7. Prévias, confirmações e efeitos

- **Inativar** exige confirmação e não exclui o curso fisicamente.
- Cursos inativos não são listados nas seleções de novas programações (apenas cursos ativos).
- A mudança de situação é registrada na auditoria.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” | Campo **Nome** vazio. | Preencha o nome do curso. |
| “Informe a carga horária” | Campo de carga horária vazio. | Informe a carga horária. |
| “A carga horária deve ser maior que zero” | Valor igual a zero ou negativo. | Informe um valor maior que zero. |
| “Não foi possível carregar os cursos.” | Falha ao listar os cursos. | Recarregue a página ou tente novamente. |
| “Não foi possível inativar o curso.” | Falha na operação ou permissão insuficiente. | Leia o detalhe exibido e tente novamente. |
| “Não foi possível salvar o curso. Tente novamente.” (ou *detail* da API) | Erro de validação/unição ou falha de gravação. | Corrija conforme o detalhe e tente novamente. |

## 9. Dicas e limitações

- Não há exclusão definitiva na interface; a ação disponível é **Inativar**, que não pode ser revertida pela própria tela nesta versão.
- O formulário não possui campo de situação; a situação é controlada pela ação **Inativar**.

## 10. Referências

- Documentação Funcional 1.4 — §7.1.
- Regras de Negócio — §5.
- [Módulos](./modulos.md), [Disciplinas](./disciplinas.md), [Turmas](./turmas.md), [Programações](./programacoes.md).
