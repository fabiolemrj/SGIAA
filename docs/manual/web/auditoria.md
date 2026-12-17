# Auditoria — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Consultar os eventos de auditoria registrados pelo sistema, filtrar os registros e visualizar os detalhes (valores anteriores e novos).

## 2. Quem pode usar

- Exige a permissão `AUDITORIA_CONSULTAR`.

## 3. Antes de começar

- Ter acesso ao menu **Auditoria**.
- Para filtros por usuário/registro, conhecer o ID correspondente.

## 4. Tela

**Filtros:**

- **Módulo**, **Operação**, **Usuário (ID)**, **Entidade**, **Registro (ID)**, **Resultado** (campos de texto).
- **Origem**: **Todas**, **Web** ou **Mobile**.
- **Data/hora inicial** e **Data/hora final** (`dd/mm/aaaa hh:mm`).
- Botões **Filtrar** e **Limpar**.

**Tabela de eventos:**

- Colunas: **Data/hora**, **Usuário** (ID), **Módulo**, **Operação**, **Entidade** (com `#registro` quando houver), **Resultado**, **Origem** e **Ações** (**Ver detalhes**).
- Sem registros: **Nenhum evento de auditoria encontrado.**
- Paginação na parte inferior, com opções de 10, 20, 50 e 100 itens por página (padrão 20).

**Diálogo Detalhe da auditoria:**

- Campos: **Data/hora (UTC)**, **Módulo**, **Operação**, **Usuário**, **Entidade**, **Resultado**, **Origem** e **Correlação**.
- Se existirem, exibe as seções **Valores anteriores** e **Valores novos**.
- Botão **Fechar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Consultar e filtrar eventos

1. Acesse **Auditoria** no menu lateral.
2. Preencha os filtros desejados (**Módulo**, **Operação**, **Usuário (ID)**, **Entidade**, **Registro (ID)**, **Resultado**, **Origem**, período).
3. Clique em **Filtrar**.
4. Use os controles de paginação para navegar entre os resultados.
5. Para remover os filtros, clique em **Limpar**.

**Resultado esperado:** a tabela exibe os eventos correspondentes aos filtros e retorna à primeira página ao filtrar ou limpar.

### 5.2 Ver os detalhes de um evento

1. Na coluna **Ações**, clique em **Ver detalhes** (ícone de olho).
2. No diálogo **Detalhe da auditoria**, consulte os campos e, quando disponíveis, **Valores anteriores** e **Valores novos**.
3. Clique em **Fechar**.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Módulo | Não | Texto livre. | Agenda |
| Operação | Não | Texto livre. | Reorganizar |
| Usuário (ID) | Não | Número inteiro positivo. | 3 |
| Entidade | Não | Texto livre. | Encontro |
| Registro (ID) | Não | Texto livre. | 120 |
| Resultado | Não | Texto livre. | Sucesso |
| Origem | Não | Todas, Web ou Mobile. | Web |
| Data/hora inicial / final | Não | Convertidas para UTC antes do envio; período invertido é recusado pela API (400). | 01/12/2026 08:00 |

## 7. Prévias, confirmações e efeitos

- A consulta é somente leitura; registros de auditoria não podem ser alterados nem excluídos por esta tela.
- A tela exibe a data/hora em **UTC**, tanto na lista quanto no detalhe.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhum evento de auditoria encontrado.” | Nenhum registro para os filtros aplicados. | Ajuste ou limpe os filtros. |
| “Não foi possível carregar a auditoria.” (ou *detail* da API) | Falha de consulta, permissão insuficiente ou período inválido. | Revise os filtros (especialmente as datas) e a permissão `AUDITORIA_CONSULTAR`. |

## 9. Dicas e limitações

- Os filtros de texto são comparados pela API conforme os valores informados; use os nomes de módulo/operação conforme aparecem na lista.
- A paginação consulta a API a cada mudança de página ou de tamanho.
- A data/hora é exibida em UTC (não convertida para o fuso local).

## 10. Referências

- Documentação Funcional 1.4 — §19.
- Regras de Negócio — §17.
- Contrato da API — §5.2.
- [Perfis e permissões](../comum/permissoes.md).
