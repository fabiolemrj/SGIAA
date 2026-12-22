# Login e Início — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.2
> **Última revisão:** 19/12/2026

## 1. Objetivo

Documentar o acesso ao aplicativo, a restauração de sessão, a tela **Início** e o encerramento da sessão.

## 2. Quem pode usar

- Usuários autorizados (coordenação e demais perfis liberados). Instrutores não utilizam o Mobile na v1.

## 3. Antes de começar

- E-mail e senha cadastrados no SGIAA.
- Aplicativo instalado e dispositivo com acesso à API.

## 4. Tela

**Login:**

- Logo do SGIAA, título **SGIAA** e subtítulo **Gestão de Instrutores e Agenda Acadêmica**.
- Campos **E-mail** e **Senha** (a senha é mascarada).
- Botão **Entrar** e indicador de carregamento durante a autenticação.
- Mensagem de erro em vermelho, quando aplicável.

**Início:**

- Logo do SGIAA, título **SGIAA** e subtítulo **Gestão de Instrutores e Agenda Acadêmica**.
- Cartão com **Olá, <nome>** (ou **Olá, Usuário** se o nome não estiver disponível), e-mail do usuário (quando existente) e a data atual por extenso em pt-BR.
- Seção **Acesso rápido** com botões: **Agenda**, **Programações**, **Instrutores** e **Turmas**.
- Rodapé informativo: **Use o menu para navegar entre os módulos. Programações abertas podem ser reorganizadas na Agenda.**

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Entrar no aplicativo

1. Abra o aplicativo **SGIAA**.
2. Informe o **E-mail** e a **Senha**.
3. Toque em **Entrar**.
4. Aguarde o carregamento da tela **Início**.

**Resultado esperado:** você é autenticado e a tela **Início** é exibida. O campo de senha é limpo após o login.

Se já existir uma sessão salva e válida, o aplicativo abre diretamente a área autenticada, sem solicitar novamente as credenciais.

### 5.2 Navegar pela tela Início

1. Toque em um dos atalhos de **Acesso rápido** (**Agenda**, **Programações**, **Instrutores** ou **Turmas**), ou abra o **menu lateral** e escolha o módulo desejado (incluindo **Sobre**).

**Resultado esperado:** o módulo escolhido é exibido.

### 5.3 Encerrar a sessão

1. Abra o **menu lateral**.
2. Toque em **Sair**.

**Resultado esperado:** a sessão é encerrada e o aplicativo retorna à tela de **Login**.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| E-mail | Sim | E-mail cadastrado no sistema. | usuario@exemplo.com |
| Senha | Sim | Senha cadastrada; exibida mascarada. | — |

## 7. Prévias, confirmações e efeitos

- O login apenas autentica o usuário; nenhum dado é alterado.
- A sessão é armazenada de forma segura no dispositivo e restaurada na abertura enquanto o token for válido.
- Se o token expirar ou for invalidado (HTTP 401), o aplicativo tenta renovar a sessão automaticamente com o refresh token. Se a renovação não for possível (refresh token ausente, expirado ou recusado), a sessão é limpa e o aplicativo retorna ao **Login**.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe e-mail e senha.” | E-mail e/ou senha em branco. | Preencha os dois campos. |
| Mensagem *detail*/*title* devolvida pela API (ex.: credenciais inválidas) | E-mail ou senha incorretos, usuário inativo ou falha de autenticação. | Confira os dados e tente novamente. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede e tente novamente. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e tente novamente. |
| “Erro inesperado: <mensagem>” | Falha não prevista. | Feche e abra o aplicativo; persista, acione o suporte. |
| Retorno inesperado ao **Login** | Sessão expirada ou invalidada sem renovação automática possível. | Entre novamente com suas credenciais. |

## 9. Dicas e limitações

- Não há autoatendimento de recuperação de senha; solicite ao administrador a alteração em **Usuários** no Web.
- O nome exibido na saudação vem do token/cadastro; se ausente, o app usa **Usuário**.
- A tela **Sobre** não possui atalho na tela **Início**: abra o **menu lateral** e toque em **Sobre**.
- Use **Sair** ao terminar o uso em dispositivos compartilhados.

## 10. Referências

- Documentação Funcional 1.4 — §4.3, §20.2.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Primeiro acesso e sessão](../comum/primeiro-acesso.md).
- [Visão geral do Mobile](./visao-geral-mobile.md).
