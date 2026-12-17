# Sobre o SGIAA — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Exibir informações do sistema: nome, descrição, versão do frontend, direitos autorais e licença AGPL-3.0, com links para a licença, o site oficial e o código-fonte.

## 2. Quem pode usar

- Todos os usuários autenticados (tela informativa).

## 3. Antes de começar

- Acessar **Sobre** no menu lateral (também acessível pelo atalho **Sobre o SGIAA** na tela **Início**).

## 4. Tela

**Cabeçalho:**

- Selo **Sobre o sistema**, nome **SGIAA** e descrição **Sistema de Gestão de Instrutores e Agenda Acadêmica**.
- Indicadores **Versão do frontend <versão>** e **Licença AGPL-3.0**.
- Botão **Voltar ao início**.

**Cartão Direitos autorais:**

- Texto de direitos autorais, **Titular** e **Ano**.

**Cartão Licença:**

- Nome **GNU Affero General Public License v3.0** e resumo da licença.
- Botões **Ver licença completa** (abre o arquivo da licença em nova aba), **Site oficial** (abre o site da licença) e **Código-fonte** (exibido quando o endereço está configurado).
- Sem endereço de código-fonte configurado: exibe **Para obter o código-fonte, entre em contato com o responsável pelo sistema.**

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Acesse **Sobre** no menu lateral ou o atalho **Sobre o SGIAA** na tela **Início**.
2. Consulte as informações de versão, direitos autorais e licença.
3. Clique em **Ver licença completa**, **Site oficial** ou **Código-fonte** para abrir os respectivos conteúdos em uma nova aba.
4. Clique em **Voltar ao início** para retornar ao painel.

**Resultado esperado:** as informações são exibidas; os links externos abrem em nova aba do navegador.

## 6. Campos e regras

Não há campos de entrada nesta tela. As informações exibidas vêm de:

- Configuração local do frontend (nome, descrição, versão e dados de licença).
- Consulta ao sistema (`GET /sistema/informacoes`) para atualizar licença, direitos autorais, ano, titular e link do código-fonte.

## 7. Prévias, confirmações e efeitos

- A tela é somente informativa; nenhuma ação altera dados.
- Se a consulta às informações do sistema falhar, a tela utiliza os dados locais (fallback) sem exibir erro ao usuário.

## 8. Erros e mensagens

Não há mensagens de erro bloqueantes na tela. Em caso de indisponibilidade da API, as informações locais padrão permanecem visíveis.

## 9. Dicas e limitações

- A versão exibida no indicador é a **versão do frontend**; a versão da API aparece apenas se disponibilizada nas informações do sistema.
- O botão **Código-fonte** depende de configuração do ambiente; quando ausente, siga a orientação exibida na tela.

## 10. Referências

- Documentação Funcional 1.4 — §20.1.
- Contrato da API — §5.3.
- [Sobre e licença (Mobile)](../mobile/sobre-e-licenca.md).
