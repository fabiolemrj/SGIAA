# Visão geral do Frontend Web — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.4
> **Última revisão:** 19/12/2026

## 1. Objetivo

Apresentar o layout do SGIAA Web, o menu lateral, a barra superior e a formatação responsiva para uso em computadores e telas menores.

## 2. Quem pode usar

- Todos os usuários autenticados.
- Os itens do menu são exibidos na navegação, mas as operações são autorizadas pelo backend conforme as permissões do perfil. Uma ação sem permissão é recusada e a mensagem retornada é exibida na tela.
- Ações de adicionar, editar, remover e ativar/inativar ficam ocultas quando o usuário não possui a permissão correspondente (por exemplo, o perfil **Consulta** não tem permissão de escrita e não pode adicionar, editar ou apagar nenhum registro).

## 3. Antes de começar

- Ter um usuário cadastrado e e-mail/senha válidos.

## 4. Tela

**Estrutura geral:**

1. **Menu lateral (esquerda):** logo SGIAA e itens de navegação.
2. **Barra superior:** botão **Alternar menu** (em telas menores), logo, o título **Sistema de Gestão de Instrutores e Agenda Acadêmica** e o botão **Sair** à direita.
3. **Área de conteúdo:** exibe o módulo selecionado.

**Itens do menu lateral, na ordem exibida:**

| Item | Destino |
|---|---|
| Início | Painel de gestão acadêmica |
| Instrutores | Cadastro e consulta de instrutores |
| Cursos | Cadastro de cursos |
| Módulos | Cadastro de módulos |
| Disciplinas | Cadastro de disciplinas |
| Ambientes | Cadastro de ambientes/salas |
| Turmas | Cadastro de turmas e ocorrências |
| Períodos Letivos | Cadastro de períodos letivos |
| Feriados/Recessos | Datas sem aula |
| Programações | Programação de disciplinas/turmas e geração de encontros |
| Agenda | Calendário acadêmico |
| Usuários | Usuários, perfis e permissões |
| Auditoria | Consulta de eventos |
| Comunicação | Envio manual de e-mail |
| Sobre | Informações do sistema e licença |

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Após fazer login, você é levado à tela **Início**.
2. Para navegar, clique em um item do **menu lateral**.
3. Em telas menores, clique no botão **Alternar menu** (ícone de menu) para abrir ou recolher o menu lateral.
4. Para sair, clique em **Sair** na barra superior.

**Resultado esperado:** o módulo selecionado é carregado na área de conteúdo e o item ativo fica destacado no menu.

## 6. Campos e regras

Não há campos de entrada nesta estrutura. A navegação não altera dados.

## 7. Prévias, confirmações e efeitos

- A navegação entre módulos não grava informações.
- Mensagens de erro de carregamento ou de operação são exibidas como avisos temporários na parte inferior da tela ou em diálogos, conforme o módulo.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| Redirecionamento para o **Login** | Sessão expirada ou inválida e sem renovação automática possível. | Entre novamente. |
| Mensagem de erro específica do módulo (ex.: “Não foi possível consultar a agenda.”) | Falha na API, permissão insuficiente ou dado inválido. | Leia o detalhe exibido, ajuste os dados e tente novamente. Se persistir, acione o administrador. |

## 9. Dicas e limitações

- O menu não oculta itens conforme a permissão; a autorização efetiva ocorre no backend.
- Use o botão **Sair** ao terminar, especialmente em computadores compartilhados.
- A interface é responsiva: em telas estreitas o menu lateral assume o modo sobreposto.

## 10. Referências

- Documentação Funcional 1.4 — §4 e §20.1.
- Especificação Técnica 2.0 — §16.
- [Perfis e permissões](../comum/permissoes.md).
- [Primeiro acesso e sessão](../comum/primeiro-acesso.md).
- [Início](./inicio.md).
