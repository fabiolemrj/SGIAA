# Glossário — Manual do Usuário SGIAA

**Status:** Em elaboração
**Plataforma:** Web e Mobile
**Versão do manual:** 0.4
**Última revisão:** 19/12/2026

Termos usados na interface e no manual, em ordem alfabética.

## A

**Administrador**
Perfil inicial com acesso completo ao sistema, incluindo a administração de usuários, perfis e permissões. As permissões são configuráveis e não dependem apenas do nome do perfil.

**Agenda acadêmica**
Calendário que reúne os encontros (aulas) gerados pelas programações. Pode ser visualizada por dia, semana ou mês e filtrada por curso, disciplina, instrutor e turma.

**Ambiente**
Espaço físico ou sala onde um encontro pode ocorrer (ex.: sala de aula, laboratório). O vínculo do ambiente a uma programação ou encontro é opcional. Também chamado de “sala”.

**API**
Interface que conecta o Frontend Web e o Mobile aos dados e regras do sistema. O usuário não interage diretamente com ela.

**Aptidão**
Avaliação da relação entre um instrutor e uma disciplina, com estados **Pendente**, **Apto** e **Não apto**. Formações e certificações apoiam a análise, mas não concedem aptidão automaticamente. Somente instrutores **Aptos** podem ser alocados em novos agendamentos.

**Auditoria**
Registro histórico das operações relevantes do sistema (inclusões, alterações, exclusões, login, alterações de permissão, reorganizações, e-mails etc.), com usuário, data/hora, módulo, operação e resultado.

## C

**Calendário**
Uma das formas de visualização da Agenda (visões Mês, Semana e Dia no Mobile; Dia, Semana e Mês no Web).

**Capacidade máxima**
Quantidade máxima de alunos comportada por um ambiente. Quando o ambiente é informado, a capacidade deve ser suficiente para a turma.

**Carga horária**
Total de horas previstas para uma disciplina ou curso. Define a quantidade e a duração dos encontros gerados.

**Conflito**
Situação em que uma programação ou alteração viola uma regra, como sobreposição de horário de instrutor ou ambiente, indisponibilidade ou capacidade insuficiente. O conflito impede a confirmação e é exibido com data, horário e recurso envolvido.

**Coordenação**
Perfil inicial com gestão funcional do sistema, incluindo cadastros, agenda, programações, reorganização, comunicação e auditoria, conforme permissões. Não possui, por padrão, a permissão de administrar usuários.

**Consulta**
Perfil inicial de somente visualização, sem permissões de alteração por padrão. O perfil Consulta não pode adicionar, editar ou apagar nenhum registro do sistema.

**Curso**
Nível superior da estrutura acadêmica. Agrupa módulos e disciplinas e possui carga horária total. Hierarquia: **Curso → Módulos → Disciplinas**.

## D

**Disciplina**
Componente de um módulo, com carga horária, situação, duração padrão e duração específica dos encontros. Pode ter uma sequência opcional de realização dentro do curso.

**Disponibilidade**
Faixas de dias e horários informadas para cada instrutor (segunda a domingo; períodos da manhã, tarde e noite). Os horários exatos de início e término prevalecem sobre o nome do período. Toda aula é validada contra a disponibilidade do instrutor.

**Duração padrão**
Duração usual de cada encontro de uma disciplina.

**Duração específica**
Duração diferente da padrão para os encontros de uma disciplina; quando definida, prevalece sobre a duração padrão.

## E

**Encontro**
Ocorrência individual de uma aula na agenda, com data, horário, instrutor, ambiente e situação. Uma programação gera vários encontros.

**Escola / Unidade**
Conceito previsto para evolução futura (múltiplas unidades). Não faz parte da primeira versão.

## F

**Feriado/Recesso**
Data sem aula. O cálculo da agenda ignora essas datas, avança para a próxima data disponível e preserva a carga horária prevista.

## G

**Geração automática**
Cálculo que cria os encontros de uma programação a partir dos dados informados (turma, disciplina, datas, dias da semana, horários etc.). O sistema não escolhe instrutor, ambiente ou horário: esses dados são informados pela coordenação. A geração sempre exibe uma **prévia** antes da confirmação.

## I

**Instrutor**
Profissional cadastrado no sistema, com qualificações, disponibilidade, situação (ativo/inativo) e aptidões por disciplina. Instrutores inativos não podem ser alocados em novos agendamentos, mas seu histórico é preservado.

## L

**Licença AGPL-3.0**
Licença de software livre do SGIAA (GNU Affero General Public License v3.0), exibida nas telas **Sobre** do Web e do Mobile. O Mobile permite a leitura offline do texto integral da licença.

## M

**Mobile**
Aplicativo **.NET MAUI** do SGIAA, com versão simplificada para coordenação e usuários autorizados. Não é destinado a instrutores na v1.

**Módulo**
Agrupamento de disciplinas dentro de um curso, com ordem e situação. Hierarquia: **Curso → Módulos → Disciplinas**.

## O

**Ocorrência da turma**
Registro vinculado a uma turma (relação 1:N), classificado como **Problema**, **Deficiência**, **Caso de sucesso**, **Observação de participante** ou **Pontuação do instrutor**. Possui data dentro do período da turma, descrição obrigatória de até 2.000 caracteres, instrutor opcional (obrigatório na pontuação) e pontuação de 0 a 10 apenas no tipo Pontuação do instrutor. A consulta é permitida a usuários autenticados; a escrita exige `REGISTROS_GERENCIAR` e não é permitida em turmas canceladas.

## P

**Perfil**
Conjunto nomeado de permissões atribuído a usuários. Os perfis iniciais são Administrador, Coordenação e Consulta.

**Período letivo**
Intervalo de datas opcional (nome, data inicial, data final e situação) usado para organizar turmas. A agenda não depende de períodos letivos cadastrados.

**Permissão**
Autorização específica que libera uma operação ou tela, validada pelo backend em toda ação protegida. Exemplos: `REGISTROS_GERENCIAR`, `CALENDARIO_REORGANIZAR_PERIODOS`, `USUARIOS_ADMINISTRAR`, `INSTRUTOR_APTIDAO_ALTERAR`, `EMAIL_ENVIAR`, `AUDITORIA_CONSULTAR`.

**Prévia**
Simulação exibida antes de confirmar uma operação que altera vários encontros. A prévia não grava alterações; a confirmação revalida as condições antes de salvar.

**Programação**
Conjunto de dados que define a oferta de uma disciplina para uma turma (disciplina, turma, instrutor, datas, dias, horários, ambiente) e origina os encontros da agenda.

## Q

**Qualificação**
Formação, curso, certificação ou experiência registrada no currículo do instrutor. Apoia a avaliação de aptidão, mas não a concede automaticamente.

## R

**Recálculo**
Nova geração dos encontros de uma programação, geralmente após alteração de carga horária ou dados. Sempre apresenta prévia e exige confirmação; preserva os encontros já realizados.

**Reorganização inteligente**
Operação que encurta, amplia, antecipa ou prorroga um período e reorganiza os encontros subsequentes respeitando sequência, carga horária e encontros realizados. Exige a permissão `CALENDARIO_REORGANIZAR_PERIODOS` e sempre exibe prévia antes da confirmação.

## S

**Sessão**
Período em que o usuário permanece autenticado. Ao expirar ou ficar inválida, o usuário é redirecionado ao login.

**SGIAA**
Sistema de Gestão de Instrutores e Agenda Acadêmica.

**Situação do encontro**
Estado atual do encontro: **Programada**, **Realizada**, **Cancelada**, **Remarcada** ou **Pendente**. Alterações de situação são auditadas; encontros realizados são preservados.

## T

**Token / JWT**
Credencial usada para manter a sessão autenticada. É armazenada de forma segura e não precisa ser manipulada pelo usuário.

**Turma**
Grupo de alunos vinculado a um curso, com código, datas de início e término, quantidade de alunos e situação (ativa/concluída/cancelada). Cada disciplina de uma turma tem um único instrutor responsável na v1.

## W

**Web**
Interface principal do sistema, desenvolvida em Angular, com gestão completa de cadastros, agenda, programações, comunicação, usuários e auditoria.
