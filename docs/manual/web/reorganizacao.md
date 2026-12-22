# Reorganização da programação — Manual do Usuário (Web)

> **Status:** Atualizado
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.2
> **Última revisão:** 22/12/2026

## 1. Objetivo

Reorganizar a programação acadêmica da turma — encurtar, ampliar, antecipar ou prorrogar o período e **remanejar todos os encontros subsequentes da turma** (disciplina atual e disciplinas seguintes, na ordem da sequência curricular) — com prévia obrigatória e confirmação explícita.

A reorganização também acontece **automaticamente** em duas situações:

- **Cancelamento de encontro**: ao alterar a situação de um encontro para **Cancelada**, a programação e as disciplinas subsequentes da turma são reorganizadas na mesma operação.
- **Remanejamento manual de encontro**: ao alterar a data ou o horário de um encontro, ele é **fixado** na nova data e o restante da disciplina e as disciplinas subsequentes são reorganizados.

## 2. Quem pode usar

- Exige a permissão `CALENDARIO_REORGANIZAR_PERIODOS`.
- A ação **Reorganizar período** aparece no menu **Geração** da tela **Detalhes da programação**.
- No Web, a ação é exibida a todos os usuários autenticados; a autorização efetiva é feita pelo backend. Sem a permissão, a operação é recusada e a mensagem de erro da API é exibida.
- Também disponível no Mobile, com a mesma permissão (ver [Programações (Mobile)](../mobile/programacoes.md)).

## 3. Antes de começar

- A programação deve existir e possuir encontros gerados.
- A disciplina deve ter carga horária e duração configuradas.
- É necessário possuir a permissão `CALENDARIO_REORGANIZAR_PERIODOS` (solicite ao administrador caso não a possua).
- As disciplinas devem estar na sequência curricular do curso (`DisciplinaSequencia`) para que a cadeia seja respeitada na ordem configurada.

## 4. Tela

**Detalhes da programação:**

- Menu **Geração** com as opções **Gerar prévia**, **Confirmar geração**, **Recalcular** e **Reorganizar período**.
- Seção **Encontros** com a tabela de encontros da programação; encontros remanejados manualmente aparecem com o selo **Fixado**.
- Ações por encontro: **Remanejar** (data, horário, instrutor e ambiente) e **Alterar situação**.

**Diálogo Reorganizar período:**

- Título **Reorganizar período**.
- Indicador de carregamento enquanto a prévia é gerada.
- Mensagem **A reorganização cobre toda a carga horária das disciplinas da cadeia.** (verde) ou **A reorganização não cobre toda a carga horária das disciplinas.** (alerta).
- Um bloco por disciplina da cadeia (**Disciplina #N · Programação #N**) com:
  - **N encontro(s) a reorganizar · N a criar · N realizado(s) preservado(s) · N cancelado(s) preservado(s) · N fixado(s) preservado(s)**;
  - **Novo período: dd/MM/aaaa a dd/MM/aaaa**;
  - avisos (alerta) e erros (vermelho) daquela disciplina.
- Lista consolidada de **erros** da cadeia (vermelho).
- Botões **Cancelar** e **Confirmar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Acesse **Programações** e clique em **Detalhes** na programação desejada.
2. No menu **Geração**, clique em **Reorganizar período**.
3. Aguarde o carregamento da prévia.
4. Analise, para cada disciplina da cadeia:
   - se a reorganização cobre toda a carga horária;
   - a quantidade de encontros a reorganizar, a criar e de realizados, cancelados e fixados preservados;
   - o novo período calculado;
   - os avisos e possíveis erros.
5. Se houver **erros** (ou a prévia não estiver completa), o botão **Confirmar** fica desabilitado; clique em **Cancelar** e corrija os dados da programação.
6. Sem erros, clique em **Confirmar**.
7. Aguarde a mensagem **Reorganização confirmada.** e a atualização dos encontros.

**Resultado esperado:** todas as disciplinas da cadeia são recalculadas e reorganizadas conforme a prévia (a disciplina atual e as subsequentes da mesma turma, na ordem da sequência curricular), os encontros realizados, cancelados e fixados são preservados, o período das programações é atualizado e a operação é registrada na auditoria.

## 6. Campos e regras

A reorganização não possui campos de formulário próprios: utiliza os dados da programação e da disciplina.

| Aspecto | Regra |
|---|---|
| Operações permitidas | Encurtar, ampliar, antecipar ou prorrogar o período e reorganizar os encontros subsequentes. |
| Escopo | A programação informada **e todas as disciplinas subsequentes da mesma turma** (ordem da sequência curricular do curso). |
| Recálculo | Recalcula os encontros de cada disciplina da cadeia; não apenas desloca datas. |
| Posicionamento em cadeia | Cada disciplina subsequente inicia no primeiro dia disponível após o término da anterior, respeitando os dias da semana configurados. |
| Carga horária | Preserva a carga prevista, salvo cancelamento do último encontro ativo (ver seção 7). |
| Sequência | Respeita a sequência de disciplinas do curso; a geração de encontros recusa disciplina que iniciaria antes do término previsto da anterior. |
| Encontros realizados | Preservados; nunca são removidos ou alterados. |
| Encontros cancelados | Preservados com a situação **Cancelada** e histórico; a data do encontro cancelado não é reutilizada. |
| Encontros fixados | Encontros remanejados manualmente ficam **fixos** na data escolhida e não são recalculados. |
| Dias e horários | Mantém os dias da semana, horário de início e duração configurados na programação. |
| Feriados e recessos | Datas cadastradas em **Feriados e recessos** são evitadas no cálculo e no recálculo. |
| Validação | Revalida disponibilidade, aptidão, conflitos de instrutor/ambiente e capacidade. |
| Transação | A operação é transacional (tudo ou nada), incluindo o cancelamento e o registro de auditoria. |
| Concorrência | Alterações simultâneas na mesma programação são recusadas com `409 Conflito`. |
| Idempotência | O cliente pode enviar o cabeçalho `Idempotency-Key`; a repetição da mesma chave é recusada com `409`. |
| Prévia | Obrigatória; não grava dados. |
| Erros na prévia | Impedem a confirmação (**Confirmar** desabilitado). |

## 7. Prévias, confirmações e efeitos

- A prévia é calculada a partir do estado atual de todas as programações da cadeia.
- A confirmação revalida as condições antes de gravar; alterações concorrentes podem fazer a confirmação falhar.
- A operação registra auditoria (uma por programação reorganizada) e histórico dos encontros remanejados.
- Encontros realizados, cancelados e fixados são mantidos; os demais encontros futuros são reposicionados conforme a nova organização.

**Cancelamento de encontro (automático):**

- Cancelar um encontro **não é o último encontro ativo** da disciplina: a carga é **reposta** — os encontros seguintes da disciplina são reorganizados (a data cancelada fica bloqueada) e as disciplinas subsequentes são reposicionadas.
- Cancelar o **último encontro ativo** da disciplina: não há reposição — o período da disciplina é reduzido e as disciplinas subsequentes são **antecipadas** para as primeiras datas disponíveis.
- O encontro cancelado e seu histórico permanecem consultáveis; a operação é transacional (se a reorganização falhar, o cancelamento é desfeito).

**Remanejamento manual de encontro:**

- Alterar data/horário de um encontro o marca como **Fixado**; o encontro permanece na data escolhida e o restante da disciplina e as disciplinas subsequentes são reorganizados.
- Se a data escolhida coincidir com outro encontro da disciplina (ou da cadeia), o encontro conflitante é remanejado automaticamente para a próxima data livre.
- Dois encontros **fixados** no mesmo horário da mesma programação são recusados (`409`).
- Alterar apenas instrutor/ambiente (sem mudar data/horário) não fixa o encontro nem dispara reorganização.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Não foi possível gerar a prévia da reorganização.” (ou *detail* da API) | Falha no cálculo, permissão insuficiente ou dados incompletos. | Verifique a permissão `CALENDARIO_REORGANIZAR_PERIODOS`, a duração da disciplina e os dados da programação. |
| “Não foi possível confirmar a reorganização.” (ou *detail* da API) | Conflito detectado na revalidação, alteração concorrente ou permissão insuficiente. | Feche o diálogo, revise a programação e gere nova prévia. |
| “A reorganização não pode ser confirmada: …” | Conflito de instrutor/ambiente, indisponibilidade, sequência curricular, encontro fixado sobreposto ou anterior ao término da disciplina anterior. | Corrija os dados indicados na mensagem e gere nova prévia. |
| “O registro foi alterado por outra operação. Recarregue os dados e tente novamente.” | Duas operações simultâneas sobre a mesma programação. | Recarregue a tela e tente novamente. |
| “Requisição já processada para esta chave de idempotência.” | Reenvio da mesma requisição com o mesmo `Idempotency-Key`. | Recarregue a tela para ver o resultado já aplicado. |
| “O período não comporta toda a carga horária.” | A carga prevista não cabe no período configurado. | Ajuste datas, dias semanais ou carga/duração. |
| “A disciplina não possui duração de encontro configurada.” | Disciplina sem duração padrão/específica válida. | Configure a duração na disciplina. |

## 9. Dicas e limitações

- Sempre revise a prévia antes de confirmar; a confirmação altera encontros de várias disciplinas.
- Para ajustes pontuais de um único encontro, use **Remanejar**; o encontro ficará fixo e o restante será reorganizado a partir dele.
- Um encontro **fixado** não é movido pelas reorganizações seguintes; para liberá-lo, cancele o encontro ou ajuste a programação.
- Disciplinas sem encontros gerados não participam da cadeia (não são criadas automaticamente).
- No Web a ação não é ocultada pela permissão; a recusa ocorre no backend.
- No Mobile a ação só é exibida quando o usuário possui a permissão.

## 10. Referências

- Documentação Funcional 1.4 — §17.
- Regras de Negócio — §15.
- [Perfis e permissões](../comum/permissoes.md).
- [Programações](./programacoes.md), [Agenda](./agenda.md).
- [Programações (Mobile)](../mobile/programacoes.md).
