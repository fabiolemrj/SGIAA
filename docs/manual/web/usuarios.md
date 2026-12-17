# Usuários, perfis e permissões — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Administrar usuários, perfis e permissões de acesso ao sistema, além de vincular perfis aos usuários e redefinir senhas.

## 2. Quem pode usar

- Exige a permissão `USUARIOS_ADMINISTRAR` (perfil Administrador, por padrão).
- O perfil **Coordenação** não possui essa permissão na configuração inicial.

## 3. Antes de começar

- Ter conhecimento dos perfis e permissões que serão atribuídos.
- Definir nome, e-mail e senha inicial de cada novo usuário.
- E-mails devem ser únicos e válidos.

## 4. Tela

**Página Usuários e permissões**, com duas abas: **Usuários** e **Perfis e permissões**.

**Aba Usuários:**

- Campo **Buscar** com o texto **Nome ou e-mail** e botão **Novo usuário**.
- Colunas: **Nome**, **E-mail**, **Situação** (*Ativo*/*Inativo*) e **Ações**.
- Em **Ações**: **Perfis** (ícone de crachá), **Alterar senha** (chave), **Editar** (lápis), **Inativar** (para ativos) ou **Ativar** (para inativos).
- Sem registros: **Nenhum usuário encontrado.**

**Diálogo Novo usuário / Editar usuário:**

- Campos: **Nome**, **E-mail** e, somente na criação, **Senha**.
- Botões **Cancelar** e **Criar** (novo) ou **Salvar** (edição).

**Diálogo Perfis de <nome>:**

- Lista de perfis em caixas de seleção; a marcação é salva imediatamente.
- Sem perfis: **Nenhum perfil cadastrado.** Botão **Fechar**.

**Diálogo Trocar senha de <nome>:**

- Campo **Nova senha**; botões **Cancelar** e **Salvar**.

**Aba Perfis e permissões:**

- Botão **Novo perfil**.
- Colunas: **Nome**, **Descrição** e **Ações** (**Permissões**, **Editar**, **Remover**).
- Sem registros: **Nenhum perfil encontrado.**

**Diálogo Novo perfil / Editar perfil:**

- Campos **Nome** e **Descrição**; botões **Cancelar** e **Criar**/**Salvar**.

**Diálogo Permissões de <perfil>:**

- Lista de permissões em caixas de seleção, com nome e descrição; a marcação é salva imediatamente.
- Sem permissões: **Nenhuma permissão cadastrada.** Botão **Fechar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Criar um usuário

1. Acesse **Usuários** no menu lateral.
2. Clique em **Novo usuário**.
3. Informe **Nome**, **E-mail** e **Senha**.
4. Clique em **Criar**.

**Resultado esperado:** o usuário é criado e a mensagem **Usuário criado.** é exibida.

### 5.2 Editar um usuário

1. Na aba **Usuários**, clique em **Editar**.
2. Altere **Nome** e/ou **E-mail**. A senha é alterada pela ação específica **Alterar senha**.
3. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Usuário atualizado.** é exibida.

### 5.3 Vincular perfis a um usuário

1. Na ação **Perfis** do usuário, abra **Perfis de <nome>**.
2. Marque ou desmarque os perfis desejados; cada alteração é salva no momento da marcação.
3. Clique em **Fechar**.

**Resultado esperado:** o vínculo é atualizado. Sem perfil vinculado, o usuário não recebe as permissões associadas aos perfis.

### 5.4 Alterar a senha de um usuário

1. Na ação **Alterar senha**, informe a **Nova senha**.
2. Clique em **Salvar**.

**Resultado esperado:** a mensagem **Senha alterada.** é exibida.

### 5.5 Ativar ou inativar um usuário

1. Na ação **Inativar**, confirme no diálogo **Inativar usuário** a pergunta **Deseja inativar o usuário "<nome>"?**
2. Para reativar, clique em **Ativar**.

**Resultado esperado:** as mensagens **Usuário inativado.** / **Usuário ativado.** são exibidas.

### 5.6 Criar ou editar um perfil

1. Na aba **Perfis e permissões**, clique em **Novo perfil** (ou **Editar** em um perfil existente).
2. Informe **Nome** e, opcionalmente, **Descrição**.
3. Clique em **Criar** (**Salvar** na edição).

**Resultado esperado:** as mensagens **Perfil criado.** ou **Perfil atualizado.** são exibidas.

### 5.7 Configurar as permissões de um perfil

1. Na ação **Permissões** do perfil, abra **Permissões de <perfil>**.
2. Marque ou desmarque cada permissão; a alteração é salva imediatamente.
3. Clique em **Fechar**.

**Resultado esperado:** as permissões do perfil são atualizadas. As permissões disponíveis são: `CALENDARIO_REORGANIZAR_PERIODOS`, `USUARIOS_ADMINISTRAR`, `INSTRUTOR_APTIDAO_ALTERAR`, `EMAIL_ENVIAR` e `AUDITORIA_CONSULTAR`.

### 5.8 Remover um perfil

1. Na ação **Remover**, confirme no diálogo **Remover perfil** a pergunta **Deseja remover o perfil "<nome>"?**

**Resultado esperado:** a mensagem **Perfil removido.** é exibida.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Nome (usuário) | Sim | Até 200 caracteres; erro **Informe o nome**. | Maria Silva |
| E-mail (usuário) | Sim | Até 200 caracteres; formato válido; erros **Informe o e-mail** e **Informe um e-mail válido**. | maria@escola.com |
| Senha (novo usuário) | Sim | Somente na criação; erro **Informe a senha**. | — |
| Nova senha | Sim | Erro **Informe a nova senha**. | — |
| Nome (perfil) | Sim | Até 150 caracteres; erro **Informe o nome**. | Coordenação |
| Descrição (perfil) | Não | Até 500 caracteres. | Acesso de coordenação |

## 7. Prévias, confirmações e efeitos

- **Inativar usuário** e **Remover perfil** exigem confirmação; **Remover perfil** pode afetar usuários vinculados.
- Marcar/desmarcar perfis e permissões grava imediatamente, sem botão de salvar.
- Alterações de perfis e permissões são registradas na auditoria.
- Usuários sem perfil não recebem permissões; se o usuário estiver autenticado, as mudanças de permissão podem exigir novo login para refletir o novo conjunto de permissões.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” | Nome vazio. | Preencha o nome. |
| “Informe o e-mail” / “Informe um e-mail válido” | E-mail vazio ou inválido. | Informe um e-mail válido. |
| “Informe a senha” | Senha vazia na criação. | Informe a senha inicial. |
| “Informe a nova senha” | Nova senha vazia. | Informe a nova senha. |
| “Nenhum perfil cadastrado.” | Não há perfis no sistema. | Crie um perfil na aba **Perfis e permissões**. |
| “Nenhuma permissão cadastrada.” | Não há permissões cadastradas. | Verifique a configuração do sistema. |
| “Não foi possível carregar os usuários.” / “Não foi possível carregar os perfis.” / “Não foi possível carregar as permissões.” | Falha de consulta ou permissão insuficiente. | Verifique a permissão e tente novamente. |
| “Não foi possível atualizar os perfis.” / “Não foi possível atualizar as permissões.” | Falha ao salvar o vínculo. | A marcação é revertida; tente novamente. |
| “Não foi possível inativar/ativar/remover o usuário/perfil.” | Falha na operação ou permissão insuficiente. | Leia o detalhe exibido e tente novamente. |
| “Não foi possível alterar a senha.” | Falha ao salvar a nova senha. | Leia o detalhe e tente novamente. |

## 9. Dicas e limitações

- Não há autoatendimento de senha: a redefinição é feita por um administrador nesta tela.
- A senha não é exibida na edição do usuário; use **Alterar senha**.
- Perfis e permissões são configuráveis; o nome do perfil não define permissões.
- A remoção de perfil não diferencia perfis em uso pela interface; verifique o vínculo dos usuários antes de remover.

## 10. Referências

- Documentação Funcional 1.4 — §4.
- Regras de Negócio — §1.
- [Perfis e permissões](../comum/permissoes.md).
- [Primeiro acesso e sessão](../comum/primeiro-acesso.md).
