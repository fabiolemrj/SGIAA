# Consulta de instrutores e turmas — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Consultar, no Mobile, a lista de instrutores e a lista de turmas cadastradas, em modo somente leitura.

## 2. Quem pode usar

- Usuários autenticados no aplicativo, conforme permissões validadas pelo backend.

## 3. Antes de começar

- Existirem instrutores e turmas cadastrados (no Web).
- Acesso de rede à API.

## 4. Tela

**Instrutores (título **Instrutores**):**

- Botão **Atualizar instrutores**.
- Cartões com: **Nome completo**, resumo de contato (e-mails e telefones cadastrados), **Escolaridade** e situação (**Ativo**/*Inativo*).
- Sem registros: **Nenhum instrutor encontrado.**
- Indicador de carregamento e mensagem de erro, quando aplicável.

**Turmas (título **Turmas**):**

- Botão **Atualizar turmas**.
- Cartões com: **<Código> — <Curso>**, período (*dd/MM/aaaa a dd/MM/aaaa*), quantidade de alunos (**N aluno(s)**) e situação (**Ativa**, **Concluída** ou **Cancelada**).
- Sem registros: **Nenhuma turma encontrada.**
- Indicador de carregamento e mensagem de erro, quando aplicável.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Consultar instrutores

1. Abra **Instrutores** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Atualizar instrutores** para recarregar a lista.
3. Percorra a lista ordenada por nome.

**Resultado esperado:** os instrutores são exibidos em cartões com nome, contatos, escolaridade e situação.

### 5.2 Consultar turmas

1. Abra **Turmas** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Atualizar turmas** para recarregar a lista.
3. Percorra a lista ordenada por código.

**Resultado esperado:** as turmas são exibidas em cartões com código, curso, período, quantidade de alunos e situação.

## 6. Campos e regras

Não há campos de formulário nestas telas. O conteúdo exibido vem dos cadastros mantidos no Frontend Web.

## 7. Prévias, confirmações e efeitos

- As telas são **somente leitura**: não há inclusão, alteração nem exclusão de instrutores ou turmas no Mobile.
- Nenhuma ação altera dados.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhum instrutor encontrado.” | Não há instrutores cadastrados. | Cadastre instrutores no Web. |
| “Nenhuma turma encontrada.” | Não há turmas cadastradas. | Cadastre turmas no Web. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede e toque em **Atualizar**. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e tente novamente. |
| Mensagem da API (ex.: permissão negada) | Falha de consulta ou acesso. | Leia o texto exibido e tente novamente. |
| Retorno inesperado ao **Login** | Sessão expirada/inválida. | Entre novamente. |

## 9. Dicas e limitações

- **Somente leitura** na v1 (pendência PT-06/PF-05): para cadastrar ou alterar dados, use o Frontend Web.
- As listas são ordenadas por nome (instrutores) e por código (turmas).
- O aplicativo faz cache em memória das consultas de apoio; **Atualizar** força a recarga dos dados da tela.

## 10. Referências

- Documentação Funcional 1.4 — §9, §11, §20.2.
- Especificação Técnica 2.0 — §17.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Instrutores (Web)](../web/instrutores.md), [Turmas (Web)](../web/turmas.md).
