# Consulta de instrutores e turmas — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.2
> **Última revisão:** 19/12/2026

## 1. Objetivo

Consultar, no Mobile, a lista de instrutores e a lista de turmas cadastradas, em modo somente leitura.

## 2. Quem pode usar

- Usuários autenticados no aplicativo, conforme permissões validadas pelo backend.

## 3. Antes de começar

- Existirem instrutores e turmas cadastrados (no Web).
- Acesso de rede à API.

## 4. Tela

**Instrutores (título **Instrutores**):**

- Botão **Filtros**, resumo dos filtros ativos (ex.: **Busca: … · Situação: Ativo** ou **Sem filtros**) e botão **Limpar** (exibido quando há filtros ativos).
- Botão **Atualizar instrutores**.
- Cartões com: **Nome completo**, resumo de contato (e-mails e telefones cadastrados), **Escolaridade**, habilitações (**Habilitações: …** ou **Sem habilitações**) e situação (**Ativo**/*Inativo*).
- As habilitações exibidas são as disciplinas com aptidão **Apto** cadastradas no Web.
- Sem registros: **Nenhum instrutor encontrado.**
- Indicador de carregamento e mensagem de erro, quando aplicável.

**Filtros de instrutores (tela modal, título **Filtros**):**

- Título **Filtros de instrutores** e botão **Cancelar**.
- Campo **Busca** (placeholder **Nome, e-mail ou telefone**).
- Campo **Situação** com as opções **Todas**, **Ativo** e **Inativo**.
- Campo **Disciplina habilitada** com a opção **Todas** e as disciplinas cadastradas; exibe somente instrutores habilitados (aptidão **Apto**) na disciplina selecionada.
- Botões **Limpar filtros** e **Aplicar filtros**.

**Turmas (título **Turmas**):**

- Botão **Filtros**, resumo dos filtros ativos (ex.: **Busca: … · Curso: … · Situação: Ativa** ou **Sem filtros**) e botão **Limpar** (exibido quando há filtros ativos).
- Botão **Atualizar turmas**.
- Cartões com: **<Código> — <Curso>**, período (*dd/MM/aaaa a dd/MM/aaaa*), quantidade de alunos (**N aluno(s)**) e situação (**Ativa**, **Concluída** ou **Cancelada**).
- Sem registros: **Nenhuma turma encontrada.**
- Indicador de carregamento e mensagem de erro, quando aplicável.

**Filtros de turmas (tela modal, título **Filtros**):**

- Título **Filtros de turmas** e botão **Cancelar**.
- Campo **Busca** (placeholder **Código ou curso**).
- Campo **Curso** com a opção **Todos** e os cursos cadastrados.
- Campo **Situação** com as opções **Todas**, **Ativa**, **Concluída** e **Cancelada**.
- Botões **Limpar filtros** e **Aplicar filtros**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Consultar instrutores

1. Abra **Instrutores** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Atualizar instrutores** para recarregar a lista.
3. Opcionalmente, toque em **Filtros** para refinar a lista (ver 5.3).
4. Percorra a lista ordenada por nome.

**Resultado esperado:** os instrutores são exibidos em cartões com nome, contatos, escolaridade, habilitações (disciplinas com aptidão **Apto**) e situação.

### 5.2 Consultar turmas

1. Abra **Turmas** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Atualizar turmas** para recarregar a lista.
3. Opcionalmente, toque em **Filtros** para refinar a lista (ver 5.4).
4. Percorra a lista ordenada por código.

**Resultado esperado:** as turmas são exibidas em cartões com código, curso, período, quantidade de alunos e situação.

### 5.3 Filtrar instrutores

1. Na tela **Instrutores**, toque em **Filtros**.
2. Preencha **Busca** (parte do nome, e-mail ou telefone), selecione **Situação** (**Todas**, **Ativo** ou **Inativo**) e/ou **Disciplina habilitada** (**Todas** ou uma disciplina cadastrada).
3. Toque em **Aplicar filtros**.

**Resultado esperado:** a lista exibe apenas os instrutores compatíveis com os filtros e o resumo dos filtros aparece no topo da tela. Para remover todos os filtros, toque em **Limpar** na tela **Instrutores** ou em **Limpar filtros** na tela de filtros. **Cancelar** fecha a tela de filtros sem aplicar alterações.

### 5.4 Filtrar turmas

1. Na tela **Turmas**, toque em **Filtros**.
2. Preencha **Busca** (parte do código ou do nome do curso) e/ou selecione **Curso** e/ou **Situação** (**Todas**, **Ativa**, **Concluída** ou **Cancelada**).
3. Toque em **Aplicar filtros**.

**Resultado esperado:** a lista exibe apenas as turmas compatíveis com os filtros e o resumo dos filtros aparece no topo da tela. Para remover todos os filtros, toque em **Limpar** na tela **Turmas** ou em **Limpar filtros** na tela de filtros. **Cancelar** fecha a tela de filtros sem aplicar alterações.

## 6. Campos e regras

O conteúdo exibido vem dos cadastros mantidos no Frontend Web. Os filtros são aplicados localmente sobre os dados já carregados.

| Tela | Campo | Obrigatório | Regra |
|---|---|---|---|
| Instrutores | Busca | Não | Trecho do nome, e-mail corporativo/pessoal ou telefone pessoal/adicional; ignora maiúsculas/minúsculas e acentos. |
| Instrutores | Situação | Não | **Todas**, **Ativo** ou **Inativo**. |
| Instrutores | Disciplina habilitada | Não | **Todas** ou uma disciplina cadastrada; mantém somente instrutores com aptidão **Apto** na disciplina. |
| Turmas | Busca | Não | Trecho do código da turma ou do nome do curso; ignora maiúsculas/minúsculas e acentos. |
| Turmas | Curso | Não | **Todos** ou um curso cadastrado. |
| Turmas | Situação | Não | **Todas**, **Ativa**, **Concluída** ou **Cancelada**. |

Os filtros de cada tela podem ser combinados; a opção padrão (**Todas**/**Todos**) não restringe o resultado. Os filtros permanecem aplicados ao tocar em **Atualizar**.

## 7. Prévias, confirmações e efeitos

- As telas são **somente leitura**: não há inclusão, alteração nem exclusão de instrutores ou turmas no Mobile.
- O vínculo instrutor × disciplina (habilitação/aptidão **Apto**) é mantido no Web: no Mobile ele é apenas consultado e usado no filtro **Disciplina habilitada**; a alocação de instrutores em programações e encontros também ocorre somente no Web e exige habilitação.
- Nenhuma ação altera dados.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhum instrutor encontrado.” | Não há instrutores cadastrados ou nenhum instrutor corresponde aos filtros ativos. | Ajuste ou limpe os filtros; se necessário, cadastre instrutores no Web. |
| “Nenhuma turma encontrada.” | Não há turmas cadastradas ou nenhuma turma corresponde aos filtros ativos. | Ajuste ou limpe os filtros; se necessário, cadastre turmas no Web. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede e toque em **Atualizar**. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e tente novamente. |
| Mensagem da API (ex.: permissão negada) | Falha de consulta ou acesso. | Leia o texto exibido e tente novamente. |
| Retorno inesperado ao **Login** | Sessão expirada/inválida. | Entre novamente. |

## 9. Dicas e limitações

- **Somente leitura** na v1 (pendência PT-06/PF-05): para cadastrar ou alterar dados, use o Frontend Web.
- As listas são ordenadas por nome (instrutores) e por código (turmas).
- Os filtros de **Instrutores** e **Turmas** ficam visíveis no resumo da tela e podem ser removidos rapidamente pelo botão **Limpar**.
- As habilitações dos instrutores vêm do cadastro do Web; instrutores sem aptidão **Apto** exibem **Sem habilitações** e não aparecem ao filtrar por uma disciplina.
- O aplicativo faz cache em memória das consultas de apoio; **Atualizar** força a recarga dos dados da tela e reaplica os filtros ativos.

## 10. Referências

- Documentação Funcional 1.4 — §9, §11, §20.2.
- Especificação Técnica 2.0 — §17.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Instrutores (Web)](../web/instrutores.md), [Turmas (Web)](../web/turmas.md).
