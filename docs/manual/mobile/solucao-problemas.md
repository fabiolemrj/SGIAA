# Solução de problemas no Mobile — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.2
> **Última revisão:** 19/12/2026

## 1. Objetivo

Reunir as situações mais comuns no uso do aplicativo e como resolvê-las.

## 2. Conteúdo previsto

- Problemas de login e sessão.
- Falha de conexão com a API.
- Ação de reorganização ausente.
- Listas vazias e filtros.
- Mensagens de erro da API.

## 3. Erros e mensagens

| Mensagem exibida | Onde ocorre | Causa provável | Como agir |
|---|---|---|---|
| “Informe e-mail e senha.” | Login | Campos em branco. | Preencha e-mail e senha. |
| Mensagem de credenciais inválidas devolvida pela API | Login | E-mail/senha incorretos ou usuário inativo. | Confira os dados; se necessário, peça ao administrador para redefinir a senha. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Qualquer tela | Sem conexão ou API inacessível. | Verifique Wi‑Fi/dados móveis, a rede local e se a API está em execução; toque em **Tentar novamente**/**Atualizar**. |
| “Tempo limite excedido ao comunicar com a API.” | Qualquer tela | API lenta ou indisponível. | Aguarde e tente novamente. |
| “Erro inesperado: <mensagem>” | Qualquer tela | Falha não prevista. | Feche e abra o aplicativo; persista, acione o suporte. |
| Retorno inesperado à tela de **Login** | Qualquer tela | Sessão expirada ou invalidada (HTTP 401) e renovação automática não foi possível. | Entre novamente com suas credenciais. |
| Mensagem da API (ex.: permissão negada, conflito, validação) | Agenda, Programações, Instrutores, Turmas | Operação não autorizada ou regra de negócio violada. | Leia o texto exibido; ajuste o contexto no Web ou solicite a permissão ao administrador. |
| “Nenhum encontro encontrado.” | Agenda | Sem encontros no dia/período ou filtros restritivos. | Troque o dia/período, toque em **Hoje** ou limpe os filtros. |
| “A data final não pode ser anterior à data inicial.” | Agenda (Lista) | Intervalo invertido. | Corrija **Início** e **Fim**. |
| “Nenhuma programação cadastrada.” / “Nenhum encontro gerado para esta programação.” | Programações | Sem dados cadastrados/gerados ou filtros restritivos. | Limpe ou ajuste os filtros; cadastre/gere os encontros no Web. |
| “Não é possível reorganizar” | Programações | Prévia não cobre a carga horária ou contém inconsistências. | Leia os erros/avisos e corrija a programação no Web. |
| “Nenhum instrutor encontrado.” / “Nenhuma turma encontrada.” | Instrutores / Turmas | Cadastros inexistentes ou filtros restritivos. | Limpe ou ajuste os filtros; se necessário, cadastre no Web. |
| “Não foi possível carregar o texto da licença.” | Licença | Falha ao ler o arquivo empacotado. | Reabra o app; se persistir, reinstale/atualize. |

Em **Instrutores**, **Programações** e **Turmas**, se a lista aparecer vazia, verifique o resumo de filtros no topo da tela e toque em **Limpar** (ou abra **Filtros > Limpar filtros**).

## 4. Sem ação de reorganização?

- A ação **Reorganizar período** só é exibida nos **Detalhes da Programação** quando o usuário possui a permissão `CALENDARIO_REORGANIZAR_PERIODOS`.
- Confirme com o administrador se a permissão está vinculada ao seu perfil (o mesmo vale para o Web).
- Sem a permissão, a consulta de programações e encontros continua disponível.

## 5. Sem acesso à API em desenvolvimento

- Emulador Android: a API deve estar acessível por `http://10.0.2.2:5116/api/v1/` (mapeamento do host da máquina de desenvolvimento) e ouvindo em `http://localhost:5116`.
- Windows / simulador iOS: `http://localhost:5116/api/v1/`.
- O Android em desenvolvimento permite tráfego HTTP local (`usesCleartextTraffic=true`); em produção, configure a API em HTTPS.
- A forma de distribuição/assinatura do aplicativo está na pendência PT-08.

## 6. Referências

- [Login e Início](./login-e-inicio.md).
- [Agenda](./agenda.md), [Programações](./programacoes.md).
- [Perfis e permissões](../comum/permissoes.md).
- [Problemas comuns (Web e Mobile)](../comum/problemas-comuns.md).
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
