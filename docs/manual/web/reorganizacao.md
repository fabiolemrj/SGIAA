# Reorganização da programação — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Reorganizar uma programação (encurtar, ampliar, antecipar ou prorrogar o período e reorganizar os encontros subsequentes) com prévia obrigatória e confirmação explícita.

## 2. Quem pode usar

- Exige a permissão `CALENDARIO_REORGANIZAR_PERIODOS`.
- A ação **Reorganizar período** aparece no menu **Geração** da tela **Detalhes da programação**.
- No Web, a ação é exibida a todos os usuários autenticados; a autorização efetiva é feita pelo backend. Sem a permissão, a operação é recusada e a mensagem de erro da API é exibida.
- Também disponível no Mobile, com a mesma permissão (ver [Programações (Mobile)](../mobile/programacoes.md)).

## 3. Antes de começar

- A programação deve existir e possuir encontros gerados.
- A disciplina deve ter carga horária e duração configuradas.
- É necessário possuir a permissão `CALENDARIO_REORGANIZAR_PERIODOS` (solicite ao administrador caso não a possua).

## 4. Tela

**Detalhes da programação:**

- Menu **Geração** com as opções **Gerar prévia**, **Confirmar geração**, **Recalcular** e **Reorganizar período**.
- Seção **Encontros** com a tabela de encontros da programação.

**Diálogo Reorganizar período:**

- Título **Reorganizar período**.
- Indicador de carregamento enquanto a prévia é gerada.
- Mensagem **A reorganização cobre toda a carga horária.** (verde) ou **O período não comporta toda a carga horária.** (alerta).
- Resumo no formato **N encontro(s) a remover · N a criar · N realizado(s) preservado(s).**
- Lista de **avisos** (alerta) e **erros** (vermelho).
- Botões **Cancelar** e **Confirmar**.

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

1. Acesse **Programações** e clique em **Detalhes** na programação desejada.
2. No menu **Geração**, clique em **Reorganizar período**.
3. Aguarde o carregamento da prévia.
4. Analise:
   - se a reorganização cobre toda a carga horária;
   - a quantidade de encontros a remover, a criar e de realizados preservados;
   - os avisos e possíveis erros.
5. Se houver **erros**, o botão **Confirmar** fica desabilitado; clique em **Cancelar** e corrija os dados da programação.
6. Sem erros, clique em **Confirmar**.
7. Aguarde a mensagem **Reorganização confirmada.** e a atualização dos encontros.

**Resultado esperado:** os encontros são recalculados e reorganizados conforme a prévia, os encontros realizados são preservados, a programação é atualizada e a operação é registrada na auditoria.

## 6. Campos e regras

A reorganização não possui campos de formulário próprios: utiliza os dados da programação e da disciplina.

| Aspecto | Regra |
|---|---|
| Operações permitidas | Encurtar, ampliar, antecipar ou prorrogar o período e reorganizar os encontros subsequentes. |
| Recálculo | Recalcula os encontros, não apenas os desloca. |
| Carga horária | Preserva a carga prevista, salvo autorização específica. |
| Sequência | Respeita a sequência de disciplinas definida no curso. |
| Encontros realizados | Preservados; nunca são removidos ou alterados. |
| Validação | Revalida disponibilidade, aptidão, conflitos de instrutor/ambiente e capacidade. |
| Transação | A confirmação é aplicada de forma transacional: ou tudo é gravado, ou nada é alterado. |
| Prévia | Obrigatória; não grava dados. |
| Erros na prévia | Impedem a confirmação (**Confirmar** desabilitado). |

## 7. Prévias, confirmações e efeitos

- A prévia é calculada a partir do estado atual da programação e da disciplina.
- A confirmação revalida as condições antes de gravar; alterações concorrentes podem fazer a confirmação falhar.
- A operação registra auditoria e histórico dos encontros envolvidos.
- Encontros realizados são mantidos; encontros futuros são substituídos conforme a nova organização.

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Não foi possível gerar a prévia da reorganização.” (ou *detail* da API) | Falha no cálculo, permissão insuficiente ou dados incompletos. | Verifique a permissão `CALENDARIO_REORGANIZAR_PERIODOS`, a duração da disciplina e os dados da programação. |
| “Não foi possível confirmar a reorganização.” (ou *detail* da API) | Conflito detectado na revalidação, alteração concorrente ou permissão insuficiente. | Feche o diálogo, revise a programação e gere nova prévia. |
| “O período não comporta toda a carga horária.” | A carga prevista não cabe no período configurado. | Ajuste datas, dias semanais ou carga/duração. |
| “A disciplina não possui duração de encontro configurada.” | Disciplina sem duração padrão/específica válida. | Configure a duração na disciplina. |

## 9. Dicas e limitações

- Sempre revise a prévia antes de confirmar; a confirmação altera vários encontros.
- Não use a reorganização para ajustes pontuais de um único encontro; para isso, use **Remanejar** na programação ou na agenda.
- No Web a ação não é ocultada pela permissão; a recusa ocorre no backend.
- No Mobile a ação só é exibida quando o usuário possui a permissão.

## 10. Referências

- Documentação Funcional 1.4 — §17.
- Regras de Negócio — §15.
- [Perfis e permissões](../comum/permissoes.md).
- [Programações](./programacoes.md), [Agenda](./agenda.md).
- [Programações (Mobile)](../mobile/programacoes.md).
