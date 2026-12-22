# Visão geral do Mobile — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.2
> **Última revisão:** 19/12/2026

## 1. Objetivo

Apresentar o aplicativo **SGIAA Mobile**, seu menu lateral, o escopo disponível na versão e as limitações em relação ao Frontend Web.

## 2. Quem pode usar

- **Coordenação e usuários autorizados** do sistema.
- **Não destinado a instrutores** na v1.
- O aplicativo consome exclusivamente a API REST do SGIAA; não acessa banco de dados e não redefine regras de negócio.

## 3. Antes de começar

- Ter um usuário e senha válidos no SGIAA.
- Ter o aplicativo instalado no dispositivo (a forma de distribuição/assinatura está definida na pendência PT-08).
- O dispositivo deve ter acesso de rede à API configurada para o ambiente.
- Em desenvolvimento, o endereço da API é `http://10.0.2.2:5116/api/v1/` no emulador Android e `http://localhost:5116/api/v1/` nas demais plataformas; em produção, deve ser usada uma URL HTTPS.

## 4. Tela

**Menu lateral (gaveta):**

| Item | Conteúdo |
|---|---|
| **Início** | Tela principal com saudação, data e atalhos para Agenda, Programações, Instrutores e Turmas. |
| **Agenda** | Calendário/Lista, filtros e encontros. |
| **Programações** | Consulta de programações e encontros com filtros por curso, disciplina, instrutor e turma; reorganização conforme permissão. |
| **Instrutores** | Consulta somente leitura com filtros de busca (nome, e-mail ou telefone) e situação (Ativo/Inativo). |
| **Turmas** | Consulta somente leitura com filtros de busca (código ou curso), curso e situação (Ativa/Concluída/Cancelada). |
| **Sobre** | Versão do app, direitos autorais e licença. Acesso exclusivamente pelo menu lateral. |
| **Sair** | Encerra a sessão e retorna ao Login. |

**Escopo disponível na v1:** login, Início, Agenda (Calendário Mês/Semana/Dia e Lista), Filtros da Agenda, Detalhes do Encontro, Programações com filtros, Detalhes da Programação, Reorganização (com `CALENDARIO_REORGANIZAR_PERIODOS`), consulta de Instrutores e Turmas com filtros, Sobre (no menu lateral) e Licença AGPL-3.0.

**Fora do escopo da v1:** cadastros completos (instrutores, cursos, módulos, disciplinas, ambientes, turmas, períodos letivos, feriados/recessos), usuários/permissões, auditoria e envio de e-mail.

**Identidade visual:** logo do SGIAA na tela de Login, na tela Início, no Sobre e na abertura do aplicativo; cor primária `#3F51B5`.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Abra o aplicativo SGIAA e autentique-se (ver [Login e Início](./login-e-inicio.md)).
2. Toque no ícone de menu (canto superior esquerdo) para abrir o **menu lateral**.
3. Escolha o módulo desejado: **Início**, **Agenda**, **Programações**, **Instrutores**, **Turmas** ou **Sobre**.
4. A tela **Sobre** é aberta pelo item **Sobre** do menu lateral (não há atalho para ela na tela Início).
5. Para encerrar, toque em **Sair** no menu lateral.

**Resultado esperado:** o módulo selecionado é exibido e o menu lateral fecha. Ao escolher **Sair**, o aplicativo retorna à tela de **Login**.

## 6. Campos e regras

Não há campos de formulário nesta visão geral.

## 7. Prévias, confirmações e efeitos

- A navegação não altera dados.
- A única operação de alteração disponível no Mobile é a **reorganização** de uma programação, sempre com prévia e confirmação e apenas para usuários com `CALENDARIO_REORGANIZAR_PERIODOS`.
- As demais telas são de consulta.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede/Wi‑Fi e tente novamente. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e toque em **Atualizar**/**Tentar novamente**. |
| Retorno inesperado à tela de **Login** | Sessão expirada ou invalidada sem renovação automática possível. | Entre novamente com suas credenciais. |
| Mensagem de erro devolvida pela API (ex.: permissão negada) | Operação não autorizada ou dado inválido. | Leia o texto exibido; persista, procure o administrador. |

## 9. Dicas e limitações

- **Sem envio de e-mail** no Mobile (pendência PF-04/PT-05).
- **Sem cadastros completos**: Instrutores e Turmas são somente leitura (pendência PT-06/PF-05).
- Se o token expirar ou ficar inválido, o aplicativo tenta renovar a sessão automaticamente com o refresh token; quando a renovação não é possível, o usuário volta ao Login.
- As ações disponíveis dependem das permissões validadas no backend; no Mobile a ação de reorganização só é exibida quando o usuário possui a permissão específica.
- As listas de Instrutores, Programações e Turmas possuem filtros locais aplicados sobre os dados carregados da API.
- Em desenvolvimento, o Android permite tráfego HTTP local; em produção, exige-se HTTPS.

## 10. Referências

- Documentação Funcional 1.4 — §20.2.
- Especificação Técnica 2.0 — §17.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Login e Início](./login-e-inicio.md), [Agenda](./agenda.md), [Programações](./programacoes.md).
- [Perfis e permissões](../comum/permissoes.md).
