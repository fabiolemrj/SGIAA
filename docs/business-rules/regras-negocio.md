# Regras de Negócio — SGIAA (consolidadas para o agente)

**Versão:** 1.0
**Fonte de verdade:** Documentação Funcional 1.4 (seções indicadas entre parênteses)
**Status:** Consolidação para implementação. Itens pendentes NÃO podem ser presumidos.

> Em caso de divergência entre esta consolidação e a Documentação Funcional 1.4, prevalece a Documentação Funcional.

---

## 1. Perfis, usuários e permissões (Func. §4)

- Perfis iniciais: **Administrador** (acesso completo), **Coordenação** (gestão funcional + envio de e-mail conforme permissão), **Consulta** (somente visualização; não pode adicionar, editar ou apagar registros).
- Permissões configuráveis; não depender do nome do perfil.
- Backend valida permissões em toda operação protegida.
- Operações de escrita em registros (adicionar, editar, ativar/inativar, remover) exigem `REGISTROS_GERENCIAR` ou a permissão específica da operação.
- Permissão especial: `CALENDARIO_REORGANIZAR_PERIODOS`.
- Envio de e-mail exige autorização específica.
- Mobile: somente coordenação/usuários autorizados; não disponível a instrutores na v1.

## 2. Autenticação (Func. §4.3)

- Login e senha próprios na v1.
- Autenticação/autorização centralizadas no backend.
- Modelo preparado para Google/Microsoft sem reescrever regras de negócio (ADR-004).

## 3. Instrutores (Func. §5)

- Cadastro: nome, telefone pessoal/celular, telefone adicional, e-mail pessoal, e-mail corporativo, escolaridade, indicador de certificações, situação (ativo/inativo).
- Qualificações múltiplas e independentes: formações, cursos, certificações, experiências, outras qualificações; campos por natureza (nome/título, instituição, carga horária, data de conclusão, descrição).
- Documentos comprobatórios fora da v1.
- Instrutor inativo não pode ser alocado em novos agendamentos; histórico preservado.

## 4. Disponibilidade (Func. §6)

- Dias: segunda a domingo. Períodos de referência: manhã, tarde, noite.
- Horários exatos de início/término (nome do período não substitui horários).
- Individual por instrutor; múltiplas faixas no mesmo dia permitidas, se consistentes.
- Toda ocorrência de aula validada contra disponibilidade; aula que ultrapasse a faixa não pode ser confirmada.
- Alterações de disponibilidade não apagam histórico.

## 5. Estrutura acadêmica (Func. §7)

- Hierarquia: Curso → Módulos → Disciplinas.
- Curso: nome, descrição, carga horária total, situação.
- Módulo: curso, nome, descrição, ordem, situação.
- Disciplina: módulo, nome, descrição, carga horária, situação, duração padrão, duração específica.
- Sequência opcional de disciplinas:
  - Definida no contexto do curso.
  - Ordem cronológica dos períodos respeita a sequência.
  - Data de início da seguinte ≥ término da anterior; proibida sobreposição de períodos; intervalo permitido.
  - Disciplinas sem sequência podem ser agendadas livremente.
  - Validar no cadastro/alteração da sequência, na criação/alteração de calendários e na reorganização.

## 6. Aptidão (Func. §8)

- Relação instrutor × disciplina com estados: **Pendente**, **Apto**, **Não apto**.
- Sistema apresenta qualificações para apoiar análise; decisão final é humana.
- Formação/certificação **não** concede aptidão automaticamente.
- Somente **Apto** habilita novos agendamentos.
- Alocação em programação ou encontro (criação ou troca de instrutor) exige instrutor ativo e aptidão **Apto** para a disciplina; manter o instrutor já alocado sem alteração não é bloqueado.

## 7. Consultas de instrutores (Func. §9)

- Localizar por: aptos para disciplina; disponíveis em dia/horário; por curso; por disciplina; por instrutor.
- Filtros combináveis; resultado: nome, telefone, e-mail, disciplinas apto, faixas de disponibilidade.
- Consulta ≠ alocação automática.

## 8. Ambientes (Func. §10)

- Cadastro: nome, descrição, capacidade máxima, recursos, situação (ativo/inativo).
- Vínculo ao encontro é **opcional**.
- Sem ambiente: não validar ocupação/capacidade; não impedir agendamento.
- Com ambiente: ativo; disponível em todas as ocorrências; sem sobreposição total/parcial; capacidade ≥ alunos da turma.
- Conflitos de ambiente e instrutor são **independentes**.

## 9. Turmas (Func. §11)

- Código, curso, período letivo opcional, data início, data término, quantidade de alunos, situação (ativa/concluída/cancelada).
- Sem cadastro individual de alunos.
- Disciplina pode ser oferecida em turmas diferentes; cada turma com programação/instrutor/ambiente distintos.
- Na v1, cada disciplina de uma turma tem um único instrutor responsável (divisão entre instrutores é evolução futura).
- Ocorrências da turma (Func. §11.3): sublista 1:N vinculada a uma turma existente, com tipo **Problema**, **Deficiência**, **Caso de sucesso**, **Observação de participante** ou **Pontuação do instrutor**.
- Ocorrência: data obrigatória dentro do período da turma (`DataInicio` a `DataFim`), descrição obrigatória de até 2.000 caracteres e instrutor opcional (obrigatório para pontuação e validado quando informado).
- Pontuação: obrigatória e inteira de 0 a 10 somente para **Pontuação do instrutor**; deve ser nula nos demais tipos.
- Ocorrências são ordenadas por data e identificador decrescentes; remoção física com confirmação e auditoria.
- Turmas canceladas permitem apenas consulta de ocorrências; inclusão, alteração e remoção retornam erro de validação.
- Consulta de ocorrências permitida a qualquer usuário autenticado (inclui Consulta); escrita exige `REGISTROS_GERENCIAR`.

## 10. Períodos letivos (Func. §12)

- Opcional; nome, data inicial, data final, situação.
- Agenda não depende de períodos cadastrados.

## 11. Agenda (Func. §13)

- Dados da programação: curso, módulo, disciplina, turma, instrutor (conforme modalidade), data inicial/final, dias da semana, horário início/término, ambiente (opcional).
- Geração de encontros nos dias selecionados dentro do intervalo; encontros individuais; respeita carga horária e duração; aplica feriados/recessos/duração variável.
- Visualizações: diária, semanal, mensal. Filtros: curso, disciplina, instrutor, turma.
- Evento exibe: curso, módulo, disciplina, instrutor, horário, turma, ambiente, situação.
- Alterações: data, horário, trocar instrutor/ambiente, remanejar, cancelar/remarcar, consultar histórico, alterar um encontro, alterar todos os futuros.
- Alteração individual não modifica os demais automaticamente; toda alteração validada e registrada.

## 12. Agendamento automático (Func. §14)

- Disponível quando o curso estiver completamente cadastrado (curso, módulos, disciplinas).
- Coordenação informa: turma/curso, data início, dias da semana, horário(s), instrutores/ambientes (opcionais), ordem personalizada (opcional).
- Sistema **não escolhe** instrutor, ambiente ou horário.
- Ordenação: sem ordem personalizada → ordem de cadastro (módulos, depois disciplinas); com ordem → respeitar, sem violar sequência obrigatória.
- Cálculo: disciplina seguinte começa no próximo dia selecionado disponível após o último encontro da anterior.
- Prévia para análise antes de confirmar.

### Regras especiais
- **Carga não divisível:** último encontro reduzido (ex.: 31h / 3h = 10×3h + 1×1h).
- **Feriados/recessos:** ignorar datas bloqueadas; avançar; preservar carga.
- **Duração variável:** duração específica prevalece; coordenação pode ajustar antes de confirmar.
- **Intervalo entre disciplinas:** opcional; não integra carga; unidade pendente (PF-01).
- **Alteração de carga após geração:** recálculo + prévia + confirmação; preservar realizados; revalidar tudo; transacional.
- **Limite de período:** pendente (PF-02) — não truncar/estender automaticamente.

## 13. Conflitos (Func. §15, Espec. Técnica §12)

- Centralizados no backend; mesmo comportamento Web/Mobile.
- Intervalos semiabertos `[início, fim)`: aulas consecutivas sem sobreposição quando uma termina exatamente quando a outra começa.
- **Instrutor informado:** ativo; apto; disponível em cada ocorrência; sem sobreposição; todas as ocorrências verificadas.
- **Instrutor não informado:** não aplicar validações; não selecionar.
- **Ambiente informado:** ativo; disponível; sem sobreposição; capacidade suficiente; todas as ocorrências.
- **Ambiente não informado:** não aplicar ocupação/capacidade; não selecionar.
- Resultado: conflito em recurso informado impede confirmação; informar motivo; considerar todas as ocorrências.

## 14. Situação e execução (Func. §16)

- Situações do encontro: **Programada**, **Realizada**, **Cancelada**, **Remarcada**, **Pendente**.
- Alterações de situação auditadas; realizados preservados; reorganização não altera/remove realizados; histórico consultável.

## 15. Reorganização inteligente (Func. §17)

- Exige `CALENDARIO_REORGANIZAR_PERIODOS`; disponível Web e Mobile.
- Operações: encurtar, ampliar, antecipar, prorrogar período; reorganizar subsequentes.
- Recalcular encontros (não só deslocar); preservar carga prevista (salvo autorização); preservar realizados; respeitar sequência; revalidar tudo; prévia antes da confirmação; transacional; auditoria.
- **Cadeia:** a reorganização abrange a disciplina informada e todas as subsequentes da mesma turma, na ordem da sequência curricular; cada uma inicia no primeiro dia disponível após o término da anterior. Disciplinas sem encontros gerados não são criadas e não interrompem a cadeia.
- **Preservados:** encontros realizados, cancelados e fixos são mantidos com histórico; datas canceladas e fixas não são reutilizadas pelo recálculo.
- **Cancelamento:** cancelar encontro reorganiza a cadeia na mesma transação; se não for o último encontro ativo, a carga é reposta nos encontros seguintes; se for o último, o período reduz e as disciplinas seguintes antecipam.
- **Remanejamento manual:** alterar data/horário fixa o encontro na nova data e reorganiza o restante da disciplina e as subsequentes; encontros conflitantes são remanejados automaticamente; dois fixos sobrepostos são recusados (`409`).
- **Sequência curricular:** geração e recálculo recusam disciplina que iniciaria antes do término previsto da anterior.
- **Concorrência e idempotência:** token de versão na programação (`409` em alteração simultânea) e `Idempotency-Key` nas operações de reorganização, cancelamento e remanejamento (`409` em repetição).

## 16. E-mail (Func. §18, Espec. Técnica §18)

- Exclusivamente manual; sem envio automático.
- Fluxo Web: selecionar instrutor → solicitar envio → revisar destinatário → preparar mensagem com dados atuais → prévia → confirmar/cancelar → backend executa → registrar resultado.
- Conteúdo: instrutor, curso, módulo, disciplina, carga, datas, dias, horários, turma, ambiente, observações.
- Histórico/falhas: registrar cada tentativa (inclusive falha); reenvio gera novo registro.
- Credenciais via secret manager/variáveis protegidas; timeout e tratamento de falhas; logs sem segredos.
- Mobile: pendente (PF-04) — não obrigatório na v1.

## 17. Auditoria (Func. §19, Espec. Técnica §19)

- Eventos: inclusões/alterações/exclusões; login/logout/tentativas não autorizadas; alterações de permissões; criação de agendamento; alterações de data/hora; troca de instrutor/ambiente; cancelamentos/remarcações; alterações de situação; reorganizações; e-mails.
- Dados mínimos: usuário, data/hora (UTC), módulo, operação, identificador do registro, valores anteriores/novos, resultado, origem Web/Mobile.
- Proteção: usuários comuns não alteram/excluem auditoria; consulta com autorização específica.
- Logging técnico separado da auditoria de negócio; correlação de requisições; sem segredos.

---

## 18. Pendências (não presumir)

| ID | Pendência | Efeito |
|---|---|---|
| PF-01 / PT-02 | Unidade do intervalo entre disciplinas | Isolar regra no gerador (ADR-005) |
| PF-02 / PT-03 | Período insuficiente para carga horária | Detectar insuficiência; não truncar/estender (ADR-006) |
| PF-03 / PT-04 | Regras pós-aulas realizadas (horário/duração) | Preservar realizados; solicitar decisão |
| PF-04 / PT-05 | E-mail no Mobile | Não obrigatório na v1 |
| PF-05 / PT-06 | Escopo de cadastros no Mobile | Implementar escopo mínimo definido |
| PF-06 / PT-01 | Matriz de versões | Resolvida (ADR-001) |
| PT-07 | Retenção de auditoria/dados pessoais | Proposta antes de produção |
| PT-08 | Alvos de distribuição MAUI | Confirmar antes do pipeline final |
| PT-09 | Provedor/configuração do e-mail | Definir por ambiente |
| PT-10 | Sessão/token e provedores futuros | Resolvida (ADR-002) |
