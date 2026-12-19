# Sobre e licença — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.2
> **Última revisão:** 19/12/2026

## 1. Objetivo

Exibir informações do aplicativo (versão, direitos autorais e licença AGPL-3.0) e permitir a leitura offline do texto integral da licença.

## 2. Quem pode usar

- Todos os usuários autenticados (telas informativas).

## 3. Antes de começar

- Acessar **Sobre** no menu lateral do aplicativo.

## 4. Tela

**Sobre (título **Sobre**):**

- Logo do SGIAA, nome **SGIAA** e descrição **Sistema de Gestão de Instrutores e Agenda Acadêmica**.
- Indicador **Versão do app <versão>**.
- Botão **Voltar ao início**.
- Cartão **Direitos autorais**: texto, **Titular** e **Ano**.
- Cartão **Licença**: nome **GNU Affero General Public License v3.0**, **Identificador: AGPL-3.0**, resumo da licença e botões:
  - **Ver licença completa** (abre a tela de leitura offline);
  - **Abrir site oficial da licença**;
  - **Abrir código-fonte** (exibido quando o endereço está configurado);
  - se não houver endereço configurado: **Para obter o código-fonte, entre em contato com o responsável pelo sistema.**

**Licença AGPL-3.0 (título **Licença AGPL-3.0**):**

- Cabeçalho **GNU Affero General Public License v3.0** e o texto integral da licença, lido do arquivo empacotado no aplicativo (funciona offline).
- Indicador de carregamento até a leitura do arquivo.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Abra o **menu lateral** e toque em **Sobre**.
2. Consulte a versão do app, os direitos autorais e o resumo da licença.
3. Toque em **Ver licença completa** para ler o texto integral offline.
4. Use **Abrir site oficial da licença** ou **Abrir código-fonte** para abrir os links no navegador/dispositivo.
5. Toque em **Voltar ao início** para retornar à tela Início.

**Resultado esperado:** as informações são exibidas; a licença completa é aberta offline; os links externos são abertos no aplicativo padrão do dispositivo.

## 6. Campos e regras

Não há campos de formulário. As informações vêm de:

- Dados locais do aplicativo (nome, descrição, versão do app e fallback de licença/direitos).
- Consulta ao sistema (`GET /sistema/informacoes`) para atualizar licença, direitos autorais, ano, titular e link do código-fonte.

## 7. Prévias, confirmações e efeitos

- As telas são somente informativas; nenhuma ação altera dados.
- Se a consulta ao sistema falhar, o aplicativo mantém os dados locais (fallback) sem exibir erro.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Não foi possível carregar o texto da licença.” (na tela de licença) | Falha ao ler o arquivo empacotado. | Feche e abra novamente o aplicativo; se persistir, reinstale/atualize o app. |
| Link não abre | Dispositivo sem aplicativo/navegador para abrir a URL. | Acesse o endereço pelo navegador do dispositivo. |

## 9. Dicas e limitações

- O acesso à tela **Sobre** é feito exclusivamente pelo menu lateral; não há atalho na tela **Início**.
- A licença completa está empacotada no aplicativo, garantindo leitura offline.
- A versão exibida é a **versão do app** (obtida do próprio aplicativo).
- O botão **Abrir código-fonte** depende da configuração do ambiente; quando ausente, siga a orientação exibida.

## 10. Referências

- Documentação Funcional 1.4 — §20.2.
- Contrato da API — §5.3.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Sobre o SGIAA (Web)](../web/sobre.md).
