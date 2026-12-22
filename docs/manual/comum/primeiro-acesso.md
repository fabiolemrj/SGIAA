# Primeiro acesso e sessão — Manual do Usuário SGIAA

> **Status:** Em revisão
> **Plataforma:** Web e Mobile
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Orientar o usuário a acessar o SGIAA pela primeira vez, manter a sessão ativa com segurança e encerrá-la corretamente.

## 2. Quem pode usar

- **Web:** todos os usuários cadastrados (Administrador, Coordenação e Consulta).
- **Mobile:** usuários autorizados (coordenação e demais perfis liberados). Instrutores não utilizam o Mobile na v1.
- Não existe autoatendimento de recuperação de senha: se esquecer a senha, solicite ao administrador a alteração em **Usuários > Trocar senha**.

## 3. Antes de começar

- E-mail e senha fornecidos pelo administrador.
- **Web:** endereço de acesso do sistema em um navegador atualizado.
- **Mobile:** aplicativo SGIAA instalado no dispositivo e acesso à rede da API.

## 4. Tela

**Web — Login**

- Cartão com o título **SGIAA**, subtítulo **Entre com suas credenciais** e a logo do sistema.
- Campos **E-mail** e **Senha** e botão **Entrar**.

**Mobile — Login**

- Logo SGIAA, campos de e-mail e senha e botão de entrada. Após autenticar, o aplicativo abre a tela **Início**.
- Se houver uma sessão salva e válida, o aplicativo restaura a sessão ao ser aberto.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Entrar no Web

1. Abra o endereço do SGIAA no navegador.
2. No campo **E-mail**, informe o seu e-mail cadastrado.
3. No campo **Senha**, informe a sua senha.
4. Clique em **Entrar**.
5. Aguarde o carregamento da tela **Início**.

**Resultado esperado:** você é autenticado e direcionado para a tela **Início** do sistema.

### 5.2 Entrar no Mobile

1. Abra o aplicativo **SGIAA**.
2. Informe o **E-mail** e a **Senha** cadastrados.
3. Confirme a entrada.
4. Aguarde o carregamento da tela **Início**.

**Resultado esperado:** você é autenticado e visualiza a tela **Início** com a saudação ao seu nome e os atalhos do aplicativo.

### 5.3 Encerrar a sessão

- **Web:** clique em **Sair** na barra superior direita.
- **Mobile:** abra o menu lateral e toque em **Sair**.

**Resultado esperado:** a sessão é encerrada e o sistema retorna à tela de login.

## 6. Campos e regras

| Campo | Obrigatório | Regra exibida | Exemplo |
|---|---|---|---|
| E-mail | Sim | Deve ser um e-mail válido e cadastrado no sistema. | usuario@exemplo.com |
| Senha | Sim | Deve corresponder à senha cadastrada. | — |

## 7. Prévias, confirmações e efeitos

- O login apenas autentica o usuário; nenhum dado do sistema é alterado.
- As permissões do usuário são carregadas na autenticação e refletem as ações que o backend autorizará.
- Se o token expirar ou for considerado inválido, o sistema tenta renovar a sessão automaticamente com o refresh token. Se a renovação não for possível (refresh token ausente, expirado ou recusado), a sessão é encerrada e o sistema retorna ao login. No Web o redirecionamento é automático; no Mobile o aplicativo volta à tela de login.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o e-mail” | Campo **E-mail** vazio. | Preencha o e-mail cadastrado. |
| “E-mail inválido” | Formato de e-mail incorreto. | Corrija o e-mail (ex.: nome@dominio.com). |
| “Informe a senha” | Campo **Senha** vazio. | Preencha a senha. |
| “Não foi possível entrar. Verifique suas credenciais.” (ou a mensagem *detail* devolvida pela API) | E-mail ou senha incorretos, usuário inativo ou falha na autenticação. | Confira os dados e tente novamente. Persistindo, procure o administrador. |
| Redirecionamento inesperado para o login | Sessão expirada ou invalidada. | Entre novamente com suas credenciais. No Mobile, verifique também a conexão com a API. |
| Falha ao conectar com a API (Mobile) | Rede indisponível ou endereço da API inacessível no dispositivo. | Verifique a conexão e tente novamente; se persistir, acione o suporte técnico. |

## 9. Dicas e limitações

- Guarde a senha com segurança e não compartilhe credenciais.
- Sempre utilize **Sair** ao terminar o uso em computadores compartilhados.
- Em telas pequenas, no Web o menu lateral fica recolhido e pode ser aberto pelo botão **Alternar menu**.
- A recuperação de senha não é feita pelo próprio usuário; o administrador pode redefini-la em **Usuários**.

## 10. Referências

- Documentação Funcional 1.4 — §4.3 (Autenticação).
- Regras de Negócio — §2.
- [Perfis e permissões](./permissoes.md).
- [Visão geral do Web](../web/visao-geral-web.md).
- [Login e Início (Mobile)](../mobile/login-e-inicio.md).
