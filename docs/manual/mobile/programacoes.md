# Programações — Manual do Usuário (Mobile)

> **Status:** Em revisão
> **Plataforma:** Mobile (.NET MAUI)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Consultar programações e seus encontros no Mobile e, quando o usuário possui permissão, executar a reorganização do período com prévia e confirmação.

## 2. Quem pode usar

- **Consulta de programações e encontros:** usuários autenticados no aplicativo.
- **Reorganizar período:** exige `CALENDARIO_REORGANIZAR_PERIODOS`. A ação **Reorganizar período** só é exibida no detalhe quando o usuário possui essa permissão.

## 3. Antes de começar

- Existirem programações cadastradas (no Web) para consulta.
- Para reorganizar: programação com encontros gerados, disciplina com duração configurada e a permissão `CALENDARIO_REORGANIZAR_PERIODOS`.

## 4. Tela

**Lista de Programações (título **Programações**):**

- Botão **Atualizar programações**.
- Cartões com: título **<Disciplina> — Turma <código>**, período (*dd/MM/aaaa a dd/MM/aaaa*), dias da semana (Seg, Ter…) e horário (*HH:mm - HH:mm*).
- Sem registros: **Nenhuma programação cadastrada.**

**Detalhes da Programação:**

- Título da página e cabeçalho com: **<Disciplina> — Turma <código>**, período, **Dias: …** e **Horário: …**.
- Botão **Reorganizar período** (exibido somente com permissão).
- Seção **Encontros** com cartões contendo data, horário, duração (min) e situação.
- Sem encontros: **Nenhum encontro gerado para esta programação.**
- Mensagens de erro em vermelho e indicador de carregamento.

**Diálogo de reorganização (alertas do aplicativo):**

- **Não é possível reorganizar**: exibido quando a prévia não cobre toda a carga horária; apresenta os erros/avisos retornados (ou **A prévia retornou inconsistências.**) e o botão **OK**.
- **Confirmar reorganização**: apresenta **Encontros removidos**, **Encontros criados**, **Encontros realizados preservados** e, se houver, **Avisos**; botões **Confirmar** e **Cancelar**.
- **Reorganização concluída**: apresenta a quantidade de encontros removidos e criados, com botão **OK**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Consultar programações e encontros

1. Abra **Programações** no menu lateral ou pelo atalho da tela Início.
2. Toque em **Atualizar programações**, se necessário, para recarregar a lista.
3. Toque em uma programação na lista.
4. Na tela de detalhes, consulte o período, os dias, o horário e a lista de encontros.

**Resultado esperado:** os detalhes da programação e seus encontros são exibidos em ordem cronológica.

### 5.2 Reorganizar o período (usuários com permissão)

1. Abra os detalhes da programação.
2. Toque em **Reorganizar período**.
3. Aguarde a geração da prévia.
4. Analise o diálogo exibido:
   - Se aparecer **Não é possível reorganizar**, leia os erros/avisos e toque em **OK**. Corrija a programação no Web antes de tentar novamente.
   - Se aparecer **Confirmar reorganização**, verifique as quantidades de encontros removidos, criados e realizados preservados, além dos avisos.
5. Toque em **Confirmar** para aplicar ou em **Cancelar** para desistir.
6. Aguarde o diálogo **Reorganização concluída** e toque em **OK**.

**Resultado esperado:** os encontros são reorganizados, os encontros realizados são preservados e a lista de encontros é atualizada. A operação é registrada na auditoria.

## 6. Campos e regras

Não há campos de formulário nestas telas.

| Aspecto | Regra |
|---|---|
| Operações no Mobile | Apenas consulta e reorganização; não há criação, edição ou exclusão de programações no aplicativo. |
| Prévia | Obrigatória; exibida antes da confirmação. |
| Confirmação | Explícita, pelos botões **Confirmar** / **Cancelar**. |
| Carga horária | Se a prévia não cobrir toda a carga horária, a reorganização não é permitida. |
| Encontros realizados | Preservados pela reorganização. |
| Permissão | `CALENDARIO_REORGANIZAR_PERIODOS`; sem ela, o botão não é exibido. |

## 7. Prévias, confirmações e efeitos

- A prévia não grava alterações; a confirmação aplica a reorganização de forma transacional e revalida as condições no backend.
- Encontros realizados não são removidos nem alterados.
- A reorganização gera registro na auditoria e histórico dos encontros.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Nenhuma programação cadastrada.” | Não há programações cadastradas. | Cadastre programações no Web. |
| “Nenhum encontro gerado para esta programação.” | A programação ainda não teve encontros gerados. | Gere os encontros no Web. |
| “Não é possível reorganizar” | A prévia não cobre toda a carga horária ou contém inconsistências. | Leia os erros/avisos e ajuste a programação no Web. |
| Mensagem da API no detalhe (ex.: permissão negada, conflito) | Operação não autorizada ou conflito detectado na prévia/confirmação. | Leia o texto e corrija os dados no Web. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Sem conexão ou API inacessível. | Verifique a rede e tente novamente. |
| “Tempo limite excedido ao comunicar com a API.” | API lenta ou indisponível. | Aguarde e tente novamente. |
| Retorno inesperado ao **Login** | Sessão expirada/inválida. | Entre novamente. |

## 9. Dicas e limitações

- O Mobile não cria nem edita programações; para ajustes de dados (datas, dias, horários, instrutor, ambiente), use o Web.
- A reorganização no Mobile equivale à do Web, porém com diálogo de confirmação nativo do aplicativo.
- Sem `CALENDARIO_REORGANIZAR_PERIODOS`, o botão **Reorganizar período** não aparece.

## 10. Referências

- Documentação Funcional 1.4 — §13, §17.
- Regras de Negócio — §15.
- [Documentação Mobile](../../mobile/documentacao-mobile.md).
- [Reorganização (Web)](../web/reorganizacao.md), [Programações (Web)](../web/programacoes.md).
- [Perfis e permissões](../comum/permissoes.md).
