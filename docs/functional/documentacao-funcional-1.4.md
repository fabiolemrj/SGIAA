# DOCUMENTAÇÃO FUNCIONAL --- SISTEMA DE GESTÃO DE INSTRUTORES E AGENDA ACADÊMICA

**Versão:** 1.4\
**Tipo:** Especificação de Requisitos Funcionais e Regras de Negócio\
**Status:** Base funcional aprovada para implementação, respeitando as
pendências explicitadas neste documento\
**Idioma:** Português (Brasil)

------------------------------------------------------------------------

## 1. Objetivo do documento

Este documento define o comportamento esperado do Sistema de Gestão de
Instrutores e Agenda Acadêmica. Deve ser utilizado como fonte oficial
dos requisitos funcionais, fluxos operacionais, regras de negócio e
critérios de aceitação.

O documento destina-se à coordenação, aos responsáveis pelo produto, aos
analistas e aos agentes de implementação.

A implementação deve respeitar os requisitos aqui descritos. Quando uma
regra estiver marcada como **PENDENTE DE DECISÃO**, o agente não poderá
inventar um comportamento definitivo. Deve registrar a pendência e
solicitar decisão antes de implementar a parte afetada.

## 2. Objetivo do sistema

Disponibilizar uma plataforma integrada para administrar instrutores,
qualificações, cursos, módulos, disciplinas, turmas, períodos letivos,
ambientes e agenda acadêmica.

A agenda acadêmica é o núcleo operacional do sistema. Deve permitir
programação individual e geração automática de encontros, acompanhamento
da execução das aulas, prevenção de conflitos e reorganização controlada
do calendário.

A solução terá: - Aplicação Web para gestão completa. - Aplicação Mobile
simplificada, destinada à coordenação e a usuários autorizados. -
Backend centralizado, responsável pelas regras de negócio, autenticação,
autorização e validações. - Banco de dados centralizado, compartilhado
pelas aplicações Web e Mobile.

## 3. Escopo funcional

### 3.1 Incluído na primeira versão

-   Autenticação própria por usuário e senha.
-   Administração de usuários, perfis e permissões.
-   Cadastro e consulta de instrutores.
-   Cadastro de formações, cursos, certificações, experiências e
    qualificações dos instrutores.
-   Cadastro da disponibilidade semanal dos instrutores.
-   Avaliação da aptidão de instrutores para ministrar disciplinas.
-   Cadastro de cursos, módulos e disciplinas.
-   Definição opcional de sequência de realização de disciplinas.
-   Cadastro de ambientes/salas e recursos.
-   Cadastro de turmas e períodos letivos opcionais.
-   Registro de ocorrências vinculadas a cada turma (problemas,
    deficiências, casos de sucesso, observações de participantes e
    pontuações do instrutor).
-   Agenda acadêmica com visualizações diária, semanal e mensal.
-   Filtros combináveis por curso, disciplina, instrutor e turma.
-   Programação individual de aulas e geração automática de encontros.
-   Validação de aptidão, disponibilidade e conflitos de instrutores e
    ambientes.
-   Alteração individual de encontros e alteração de encontros futuros.
-   Controle dos estados de execução das aulas.
-   Reorganização inteligente do calendário, sujeita à permissão
    específica.
-   Envio manual de e-mails a instrutores pela aplicação Web.
-   Histórico e auditoria das operações relevantes.

### 3.2 Fora do escopo inicial

-   Cadastro individual de alunos. Na primeira versão será armazenada
    somente a quantidade de alunos por turma.
-   Uso do aplicativo Mobile por instrutores.
-   Distribuição de uma mesma disciplina entre vários instrutores em
    dias diferentes.
-   Gestão de múltiplas unidades em operação. A arquitetura deverá
    permitir essa evolução, mas o recurso não será implementado na
    primeira versão.
-   Armazenamento de documentos comprobatórios de formação/certificação.
    A estrutura poderá ser evoluída futuramente.
-   Integração efetiva com provedores Google e Microsoft para login. A
    arquitetura deverá estar preparada, mas o método inicial será
    usuário e senha próprios.
-   Envio automático de e-mails por eventos do sistema.

## 4. Perfis, usuários e permissões

### 4.1 Perfis iniciais

**Administrador** - Acesso completo ao sistema. - Gerencia usuários,
perfis, permissões e configurações. - Consulta auditoria. - Pode
executar as operações administrativas e funcionais.

**Coordenação** - Gerencia instrutores, qualificações, aptidões e
disponibilidades. - Gerencia cursos, módulos, disciplinas, turmas,
períodos e ambientes. - Cria e altera programações e encontros. -
Consulta e reorganiza calendários conforme suas permissões. - Envia
e-mails quando possuir a permissão correspondente.

**Consulta** - Acesso somente para visualização, conforme permissões
concedidas. - Não pode criar, alterar ou excluir informações.

### 4.2 Autorização

-   As permissões devem ser configuráveis e não podem depender
    exclusivamente do nome do perfil.
-   O backend deve validar permissões em toda operação protegida.
-   Web e Mobile devem respeitar as mesmas regras de autorização.
-   As operações de inclusão, alteração e exclusão de registros exigem
    a permissão `REGISTROS_GERENCIAR` (ou permissão específica da
    operação); o perfil Consulta não recebe essas permissões por padrão.
-   A permissão especial de reorganização é
    `CALENDARIO_REORGANIZAR_PERIODOS`.
-   Operações de envio de e-mail também devem exigir autorização
    específica.
-   O Mobile é destinado à coordenação e a usuários autorizados. Não
    será disponibilizado a instrutores na primeira versão.

### 4.3 Autenticação

-   O método inicial será login e senha próprios.
-   A autenticação e a autorização serão centralizadas no backend.
-   O modelo deve permitir futura integração com Google e Microsoft sem
    exigir reescrita das regras de negócio.

## 5. Gestão de instrutores

### 5.1 Cadastro principal

O cadastro do instrutor deve contemplar: - Nome completo. - Telefone
pessoal/celular. - Telefone adicional. - E-mail pessoal. - E-mail
corporativo. - Escolaridade. - Indicador de que possui certificações. -
Situação: ativo ou inativo.

### 5.2 Qualificações e histórico profissional

Um instrutor poderá possuir múltiplos registros de: - Formações
acadêmicas. - Cursos realizados. - Certificações. - Experiências
profissionais. - Outras qualificações relevantes.

Cada registro deve permitir, conforme sua natureza: - Nome ou título. -
Instituição. - Carga horária, quando aplicável. - Data de conclusão,
quando aplicável. - Descrição/observações.

Os registros de qualificação devem ser independentes, permitindo
inclusão, edição e consulta sem limitar o instrutor a uma única formação
ou experiência.

Documentos comprobatórios, como diplomas, certificados e históricos,
ficam fora da primeira versão.

### 5.3 Situação do instrutor

-   Instrutor ativo pode ser considerado em novos agendamentos, desde
    que também esteja apto e disponível.
-   Instrutor inativo não pode ser alocado em novos agendamentos.
-   A inativação não deve apagar o histórico de aulas já realizadas ou
    programações anteriores.

## 6. Disponibilidade dos instrutores

### 6.1 Dias da semana

A disponibilidade poderá ser cadastrada para qualquer dia: -
Segunda-feira. - Terça-feira. - Quarta-feira. - Quinta-feira. -
Sexta-feira. - Sábado. - Domingo.

### 6.2 Períodos e horários

Os períodos de referência são: - Manhã. - Tarde. - Noite.

Para cada período/dia configurado, devem ser informados os horários
exatos de início e término. O sistema não deve tratar o nome do período
como substituto dos horários efetivos.

### 6.3 Regras

-   A disponibilidade é individual por instrutor.
-   Um instrutor poderá possuir mais de uma faixa de disponibilidade no
    mesmo dia, desde que os intervalos sejam consistentes.
-   Toda ocorrência de aula deve ser validada contra a disponibilidade
    cadastrada.
-   Uma aula que ultrapasse a faixa disponível não pode ser confirmada.
-   Alterações de disponibilidade não devem apagar o histórico; devem
    ser consideradas nas validações de novos agendamentos e nas
    alterações futuras, conforme a operação executada.

## 7. Estrutura acadêmica

A estrutura acadêmica segue a hierarquia:

**Curso → Módulos → Disciplinas**

### 7.1 Curso

Cadastro com: - Nome. - Descrição. - Carga horária total. - Situação.

### 7.2 Módulo

Cadastro com: - Curso associado. - Nome. - Descrição. - Ordem de
apresentação. - Situação.

### 7.3 Disciplina

Cadastro com: - Módulo associado. - Nome. - Descrição. - Carga
horária. - Situação. - Duração padrão de encontro, quando definida. -
Duração específica de encontro, quando aplicável.

A estrutura deve permitir inclusão e evolução de cursos, módulos e
disciplinas sem depender de listas fixas no código.

### 7.4 Sequência opcional de realização das disciplinas

-   A sequência de realização pode ser definida opcionalmente no
    contexto do curso.
-   Quando houver sequência definida, a ordem cronológica dos períodos
    das disciplinas deverá respeitá-la.
-   Todas as disciplinas podem ser cadastradas e agendadas
    antecipadamente. Não é necessário aguardar a conclusão efetiva da
    disciplina anterior.
-   A validação considera os períodos completos, isto é, início e
    término.
-   A data de início da disciplina seguinte deve ser igual ou posterior
    ao término da anterior.
-   É proibida a sobreposição dos períodos das disciplinas que
    participam da sequência.
-   Intervalo entre os períodos é permitido.
-   Disciplinas sem sequência definida podem ser agendadas livremente,
    desde que respeitadas as demais regras.
-   A regra deve ser validada no cadastro/alteração da sequência, na
    criação e alteração de calendários e na reorganização inteligente.

## 8. Aptidão de instrutores para disciplinas

### 8.1 Relação instrutor-disciplina

Um instrutor poderá ministrar disciplinas de cursos diferentes, desde
que tenha sido avaliado e considerado apto para cada disciplina.

A aptidão deve ser registrada individualmente por relação entre
instrutor e disciplina, com os estados: - **Pendente de avaliação**. -
**Apto**. - **Não apto**.

### 8.2 Avaliação

-   O sistema deve apresentar à coordenação as qualificações cadastradas
    do instrutor para apoiar a análise de compatibilidade.
-   A recomendação do sistema não substitui a decisão humana.
-   A decisão final sobre aptidão é da coordenação/usuário autorizado.
-   Formação acadêmica ou certificação cadastrada não concede aptidão
    automaticamente.
-   Somente instrutores com status **Apto** podem ser considerados
    habilitados para novos agendamentos da disciplina.
-   Relações pendentes ou não aptas não podem ser usadas para novos
    agendamentos.

## 9. Consultas de instrutores

O sistema deve permitir localizar instrutores: - Aptos para determinada
disciplina. - Disponíveis em determinado dia e horário. - Por curso. -
Por disciplina/matéria. - Por instrutor/docente.

Os filtros devem poder ser combinados. Os resultados podem apresentar: -
Nome. - Telefone. - E-mail. - Disciplinas para as quais está apto. -
Faixas de disponibilidade.

A consulta não deve ser confundida com alocação automática. O sistema
apresenta opções; a escolha de instrutor permanece com a coordenação.

## 10. Ambientes e salas

### 10.1 Cadastro

Cada ambiente deve possuir: - Nome/identificação. - Descrição. -
Capacidade máxima de alunos. - Recursos disponíveis, como computador,
projetor e quadro. - Situação: ativo ou inativo.

### 10.2 Uso no agendamento

A vinculação de ambiente ao encontro é opcional.

Quando nenhum ambiente for informado: - Não aplicar validação de
ocupação. - Não aplicar validação de capacidade. - Não impedir o
agendamento por ausência de sala.

Quando um ambiente for informado: - Deve estar ativo. - Deve estar
disponível em todas as ocorrências. - Não pode existir sobreposição
total ou parcial com outra programação no mesmo ambiente. - Sua
capacidade deve ser suficiente para a quantidade de alunos da turma. - A
disponibilidade deve ser validada para todas as datas geradas. - A
coordenação poderá trocar o ambiente, mediante nova validação.

Os conflitos de ambiente e de instrutor são independentes. A ausência de
ambiente não elimina a validação do instrutor, e vice-versa.

## 11. Turmas

### 11.1 Cadastro

A turma deve possuir: - Código/identificação. - Curso associado. -
Período letivo opcional. - Data de início. - Data de término. -
Quantidade de alunos. - Situação: ativa, concluída ou cancelada.

### 11.2 Regras

-   Não haverá cadastro individual de alunos na primeira versão.
-   Uma disciplina poderá ser oferecida em turmas diferentes.
-   Cada turma poderá possuir programação, instrutor e ambiente
    distintos.
-   Na primeira versão, cada disciplina de uma turma terá um único
    instrutor responsável.
-   A divisão da mesma disciplina entre vários instrutores em dias
    diferentes fica para evolução futura.
-   A modelagem deve permitir essa evolução sem reformulação
    significativa.

### 11.3 Ocorrências da turma

Cada turma pode possuir uma sublista vinculada de ocorrências (relação
1:N), destinada a registrar fatos observados durante o período da turma.
As ocorrências são classificadas nos seguintes tipos:

-   **Problema**.
-   **Deficiência**.
-   **Caso de sucesso**.
-   **Observação de participante**.
-   **Pontuação do instrutor**.

Campos da ocorrência:

-   Tipo (obrigatório).
-   Data da ocorrência (obrigatória, dentro do período da turma).
-   Descrição (obrigatória, texto livre de até 2.000 caracteres).
-   Pontuação (obrigatória apenas para **Pontuação do instrutor**,
    inteiro de 0 a 10; nos demais tipos deve ser nula).
-   Instrutor (opcional nos demais tipos e obrigatório para
    **Pontuação do instrutor**; quando informado, deve existir).

Regras:

-   A ocorrência só existe vinculada a uma turma cadastrada.
-   A sublista é ordenada da ocorrência mais recente para a mais antiga.
-   Turmas canceladas não aceitam inclusão, alteração nem remoção de
    ocorrências; a consulta permanece permitida.
-   A consulta é permitida a qualquer usuário autenticado, inclusive ao
    perfil **Consulta**.
-   A inclusão, alteração e remoção exigem a permissão
    `REGISTROS_GERENCIAR`.
-   A remoção é física, exige confirmação na interface e é registrada na
    auditoria, assim como a inclusão e a alteração.
-   A ocorrência não altera a situação da turma nem gera encontros na
    agenda.

## 12. Períodos letivos

O cadastro de período letivo é opcional.

Campos: - Nome/identificação, por exemplo, "1º semestre 2027". - Data
inicial. - Data final. - Situação.

As turmas podem ou não estar vinculadas a um período letivo. O
funcionamento da agenda não pode depender da existência de períodos
cadastrados.

## 13. Agenda acadêmica

### 13.1 Objetivo

A agenda deve ser o principal ambiente de trabalho da coordenação para
visualizar, criar, acompanhar e alterar os encontros acadêmicos.

### 13.2 Dados da programação

Uma programação deve permitir informar: - Curso. - Módulo. -
Disciplina. - Turma. - Instrutor responsável, conforme as regras da
modalidade de agendamento. - Data inicial e data final. - Dias da semana
em que haverá aula. - Horário de início e término. - Ambiente,
opcionalmente.

### 13.3 Geração de encontros

-   O sistema deve gerar encontros nos dias selecionados dentro do
    intervalo de datas.
-   Cada encontro deve ser controlado individualmente.
-   Os encontros devem respeitar a carga horária da disciplina e a
    duração configurada.
-   Devem ser aplicadas as regras de feriados, recessos, duração
    variável e demais situações especiais deste documento.

### 13.4 Visualizações e filtros

A agenda deve oferecer: - Visualização diária. - Visualização semanal. -
Visualização mensal.

Filtros combináveis: - Curso. - Disciplina. - Instrutor. - Turma.

Cada evento deve apresentar, quando aplicável: - Curso. - Módulo. -
Disciplina. - Instrutor. - Horário. - Turma. - Ambiente. - Situação do
encontro.

### 13.5 Alterações pela agenda

A coordenação autorizada poderá: - Alterar a data de um encontro. -
Alterar horário. - Trocar instrutor. - Trocar ambiente. - Remanejar
encontro. - Cancelar ou remarcar encontro. - Consultar o histórico do
evento. - Alterar somente um encontro. - Alterar todos os encontros
futuros de uma programação.

Uma alteração individual não modifica automaticamente os demais
encontros. Toda alteração deve ser validada antes da confirmação e
registrada no histórico.

## 14. Agendamento automático de uma turma

### 14.1 Condição de disponibilidade

O recurso estará disponível quando o curso da turma estiver
completamente cadastrado/preenchido: - Curso. - Módulos. - Disciplinas.

### 14.2 Dados informados pela coordenação

A coordenação informa os parâmetros iniciais, incluindo: - Turma e
curso. - Data de início das aulas. - Dias da semana selecionados. -
Horário(s) de início e término. - Instrutores, se desejar. - Ambientes,
se desejar. - Ordem personalizada das disciplinas, se desejar. - Demais
parâmetros de calendário definidos pela interface.

Instrutor e ambiente são opcionais. O sistema não deve escolher
automaticamente instrutores, ambientes ou horários.

### 14.3 Ordenação das disciplinas

-   Se a coordenação não informar ordem personalizada, utilizar a ordem
    de cadastro: primeiro a ordem dos módulos e, dentro de cada módulo,
    a ordem das disciplinas.
-   Se a coordenação informar ordem personalizada, respeitar essa ordem.
-   A ordem personalizada não pode violar uma sequência acadêmica
    obrigatória já configurada para as disciplinas.

### 14.4 Cálculo dos encontros

-   O sistema calcula o calendário das disciplinas com base nas cargas
    horárias cadastradas e nos dias da semana selecionados.
-   Quando uma disciplina terminar, a seguinte começa no próximo dia
    selecionado disponível.
-   Exemplo: se os dias selecionados forem segunda, quarta e sexta, a
    disciplina seguinte começa no próximo desses dias após o último
    encontro da anterior.
-   O sistema calcula datas e encontros, mas não escolhe por conta
    própria instrutor, ambiente ou horário.
-   O resultado deve ser apresentado à coordenação para análise antes de
    ser confirmado.
-   As validações de conflito aplicam-se aos recursos que tenham sido
    informados.

### 14.5 Regras especiais de cálculo

**Carga horária não divisível pela duração padrão** - Permitir um último
encontro reduzido para completar exatamente a carga horária. - Exemplo:
disciplina de 31 horas, com encontros padrão de 3 horas: 10 encontros de
3 horas e um encontro final de 1 hora.

**Feriados e recessos** - Deve ser possível cadastrar datas ou períodos
sem aula. - A geração ignora essas datas e avança para o próximo dia
selecionado disponível. - A carga horária deve ser preservada.

**Duração variável** - Deve existir duração padrão e possibilidade de
duração específica por disciplina. - O cálculo utiliza a duração
configurada para a disciplina. - A coordenação poderá ajustar a duração
antes de confirmar a geração.

**Intervalo entre disciplinas** - O intervalo é opcional e não integra a
carga horária da disciplina. - Sem intervalo, a próxima disciplina
começa no próximo dia selecionado disponível. - A unidade do intervalo
ainda depende de decisão (ver seção 25).

**Alteração de carga horária após geração** - Exige recálculo, prévia e
confirmação. - Encontros realizados devem ser preservados. - Somente
encontros futuros podem ser recalculados. - O sistema deve revalidar
instrutor, aptidão, disponibilidade, ambiente, capacidade e conflitos. -
A operação deve ser auditada e transacional. - Se qualquer validação
obrigatória falhar, nenhuma alteração deve ser aplicada.

### 14.6 Limite de período

O comportamento quando o período informado não for suficiente para
completar a carga horária ainda depende de decisão formal. O agente não
deve truncar a carga horária, reduzir encontros ou estender o período
automaticamente sem aprovação.

## 15. Validação de conflitos

Todas as regras de conflito devem ser centralizadas no backend,
garantindo o mesmo comportamento no Web e no Mobile.

### 15.1 Instrutor informado

Quando houver instrutor: - Deve estar ativo. - Deve estar apto para a
disciplina. - Deve estar disponível no dia e horário de cada
ocorrência. - Não pode possuir outra aula com sobreposição total ou
parcial. - Todas as ocorrências do período devem ser verificadas.

### 15.2 Instrutor não informado

Quando não houver instrutor: - Não aplicar validação de alocação,
aptidão ou disponibilidade de instrutor. - Não selecionar um instrutor
automaticamente.

### 15.3 Ambiente informado

Quando houver ambiente: - Deve estar ativo. - Deve estar disponível. -
Não pode possuir outra aula com sobreposição. - Deve ter capacidade
suficiente para a turma. - Todas as ocorrências devem ser verificadas.

### 15.4 Ambiente não informado

Quando não houver ambiente: - Não aplicar validação de ocupação ou
capacidade. - Não selecionar sala automaticamente.

### 15.5 Sobreposição

Exemplo de conflito: - Aula A: 19h às 21h. - Aula B: 20h às 22h.

Existe conflito porque os intervalos se sobrepõem. A validação deve
detectar sobreposição total e parcial.

### 15.6 Resultado da validação

-   Um agendamento ou alteração com conflito em recurso informado não
    pode ser confirmado.
-   O sistema deve informar o motivo do conflito e permitir correção.
-   A validação deve considerar todas as ocorrências geradas, não apenas
    a primeira data.

## 16. Situação e execução das aulas

Cada encontro deverá possuir situação própria, contemplando: -
Programada. - Realizada. - Cancelada. - Remarcada. - Pendente.

Regras: - O controle deve representar tanto a programação quanto a
execução. - Alterações de situação devem ser auditadas. - Aulas
realizadas devem ser preservadas. - A reorganização automática não pode
alterar ou remover aulas realizadas. - O histórico de cada encontro deve
permanecer consultável.

## 17. Reorganização inteligente do calendário

### 17.1 Autorização

A funcionalidade exige a permissão:

`CALENDARIO_REORGANIZAR_PERIODOS`

Deve estar disponível em Web e Mobile para usuários autorizados.

### 17.2 Operações permitidas

A coordenação autorizada poderá: - Encurtar o período de uma
disciplina. - Ampliar o período. - Antecipar o período. - Prorrogar o
período. - Reorganizar disciplinas subsequentes, deslocando períodos e
recalculando encontros.

### 17.3 Regras obrigatórias

-   A operação deve recalcular os encontros necessários; não basta
    deslocar datas mecanicamente.
-   Deve preservar a carga horária prevista, salvo autorização expressa
    de alteração.
-   Deve preservar todos os encontros realizados.
-   Somente encontros futuros podem ser reorganizados.
-   Deve respeitar a sequência opcional de realização das disciplinas.
-   Deve revalidar instrutores, aptidão, disponibilidade, ambientes,
    capacidade e conflitos.
-   Deve apresentar uma prévia de todas as alterações antes da
    confirmação.
-   Deve registrar a operação na auditoria.
-   Deve ser transacional: se qualquer validação obrigatória falhar,
    nenhuma parte da reorganização será aplicada.
-   As regras normais de conflito continuam válidas.
-   O sistema deve indicar claramente quais encontros e períodos serão
    afetados.

### 17.4 Reorganização em cadeia

-   A reorganização abrange a disciplina informada **e todas as
    disciplinas subsequentes da mesma turma**, na ordem da sequência
    curricular do curso; cada uma inicia no primeiro dia disponível
    após o término da anterior.
-   Disciplinas sem encontros gerados não são criadas automaticamente e
    não interrompem a cadeia.
-   Encontros realizados, cancelados e fixados manualmente são
    preservados (com seus históricos).
-   O cancelamento de um encontro dispara a reorganização da cadeia na
    mesma transação:
    -   se o encontro cancelado **não** for o último encontro ativo da
        disciplina, a carga é reposta nos encontros seguintes (a data
        cancelada não é reutilizada);
    -   se for o último encontro ativo, o período da disciplina é
        reduzido e as disciplinas subsequentes são antecipadas.
-   O remanejamento manual de data/horário fixa o encontro na nova data
    e reorganiza o restante da disciplina e as disciplinas subsequentes;
    encontros conflitantes são remanejados automaticamente.
-   A geração de encontros e o recálculo recusam disciplina que
    iniciaria antes do término previsto da disciplina anterior da
    sequência curricular.

## 18. Comunicação por e-mail

### 18.1 Modalidade

O envio de e-mails será **exclusivamente manual**. Não haverá envio
automático em razão de cadastro, vínculo, criação de programação,
alteração de calendário ou reorganização.

### 18.2 Fluxo Web

1.  Usuário autorizado seleciona o instrutor.
2.  Solicita o envio.
3.  O sistema utiliza o endereço cadastrado, permitindo revisar
    destinatário e endereço antes do envio.
4.  O sistema prepara a mensagem com os dados atuais da
    disciplina/programação.
5.  Apresenta prévia para revisão.
6.  A coordenação confirma ou cancela.
7.  Após a confirmação, o backend executa o envio.
8.  O resultado é registrado no histórico.

### 18.3 Conteúdo possível

A mensagem poderá incluir: - Nome do instrutor. - Curso. - Módulo. -
Disciplina. - Carga horária. - Data de início e término. - Dias da
semana. - Horários. - Turma. - Ambiente, se houver. - Observações.

Os dados devem corresponder aos vínculos e programações atuais no
momento em que a mensagem é preparada.

### 18.4 Histórico e falhas

Registrar: - Instrutor. - Endereço utilizado. - Data e hora. - Usuário
responsável. - Assunto. - Identificação da disciplina/programação. -
Resultado do envio. - Detalhe da falha, quando houver.

Em caso de falha: - Permitir nova tentativa manual. - Cada tentativa
deve gerar novo registro. - Não apagar nem sobrescrever a tentativa
anterior.

### 18.5 Segurança

-   O envio será realizado por serviço no backend.
-   Credenciais do serviço de e-mail devem permanecer protegidas.
-   Somente usuários autorizados podem enviar.
-   Falhas devem ser tratadas e registradas sem expor credenciais.

### 18.6 Mobile

A disponibilidade do envio manual de e-mails no Mobile permanece **em
aberto**. Não considerar esse recurso obrigatório na primeira versão
Mobile sem decisão adicional.

## 19. Auditoria e logs

### 19.1 Eventos a registrar

-   Inclusões, alterações e exclusões.
-   Inclusão, alteração e remoção de ocorrências da turma.
-   Login, logout e tentativas não autorizadas.
-   Alterações de permissões.
-   Criação de agendamento.
-   Alteração de datas e horários.
-   Troca de instrutor ou ambiente.
-   Cancelamentos e remarcações.
-   Alterações de situação.
-   Reorganizações automáticas.
-   Solicitações, tentativas e reenvios de e-mail.

### 19.2 Dados mínimos

-   Usuário responsável.
-   Data e hora.
-   Módulo.
-   Tipo de operação.
-   Identificador do registro.
-   Valores anteriores e novos, quando aplicável.
-   Resultado.
-   Origem: Web ou Mobile.

### 19.3 Proteção e histórico

-   Senhas, tokens e segredos nunca devem ser registrados em logs.
-   A auditoria deve ser protegida contra alteração ou exclusão por
    usuários comuns.
-   Cada agendamento deve possuir histórico próprio.
-   A coordenação deve conseguir consultar o histórico diretamente a
    partir do evento da agenda.
-   O histórico deve ser preservado desde a criação até a conclusão do
    encontro/programação.

## 20. Aplicações Web e Mobile

### 20.1 Web

-   Plataforma principal.
-   Gestão completa dos cadastros e operações.
-   Interface de agenda com visualizações diária, semanal e mensal.
-   Operações administrativas, filtros, relatórios/consultas e
    histórico.
-   Envio manual de e-mail conforme permissões.

### 20.2 Mobile

-   Versão simplificada e adaptada a smartphone/tablet.
-   Destinada exclusivamente à coordenação e usuários autorizados.
-   Não destinada a instrutores na primeira versão.
-   Compartilha backend e regras de negócio com a Web.
-   Deve permitir consultar e operar a agenda e a reorganização
    inteligente conforme permissões.
-   O conjunto exato de cadastros e alterações liberados no Mobile
    poderá ser detalhado em evolução, sem duplicar regras de negócio.

## 21. Múltiplas unidades --- preparação futura

Não implementar na primeira versão, mas preparar a arquitetura e a
modelagem para: - Cadastro de unidades. - Instrutor vinculado a uma ou
mais unidades. - Cursos ofertados por unidade. - Disponibilidade
específica por unidade. - Agenda por unidade. - Ambientes vinculados a
unidades.

A preparação não autoriza construir telas ou fluxos de múltiplas
unidades nesta entrega.

## 22. Regras gerais de integridade

-   O backend é a autoridade final das regras de negócio.
-   Web e Mobile não podem implementar versões divergentes das mesmas
    validações.
-   Exclusões não podem destruir histórico operacional ou de auditoria.
-   Operações que alterem múltiplos encontros devem ser consistentes e
    atômicas.
-   O sistema deve apresentar mensagens compreensíveis para conflitos e
    validações.
-   Não realizar alocação automática de instrutores, ambientes ou
    horários no agendamento automático.
-   Dados históricos devem permanecer associados aos registros de
    origem, mesmo quando cadastros forem inativados.

## 23. Critérios de aceitação funcionais

A primeira versão será considerada funcionalmente aderente quando, no
mínimo:

1.  For possível autenticar usuários com login e senha.
2.  Perfis e permissões forem aplicados no backend.
3.  For possível cadastrar instrutores e múltiplas qualificações.
4.  For possível cadastrar disponibilidade por dia e horário.
5.  For possível registrar aptidão por instrutor e disciplina, com
    decisão humana.
6.  For possível cadastrar cursos, módulos e disciplinas.
7.  A sequência opcional de disciplinas impedir sobreposição de períodos
    quando aplicável.
8.  For possível cadastrar ambientes e validar situação,
    disponibilidade, sobreposição e capacidade quando informados.
9.  For possível cadastrar turmas sem cadastro individual de alunos.
10. A agenda oferecer visualizações diária, semanal e mensal e filtros
    combináveis.
11. Cada encontro possuir situação e histórico próprios.
12. O agendamento automático calcular encontros conforme carga horária e
    dias selecionados, sem escolher instrutor, sala ou horário.
13. Carga horária não divisível, feriados/recessos, duração específica e
    intervalo opcional serem tratados conforme este documento.
14. Alterações de carga horária após geração apresentarem prévia,
    preservarem encontros realizados e forem transacionais.
15. Conflitos de instrutor e ambiente serem validados em todas as
    ocorrências.
16. A reorganização exigir a permissão específica, apresentar prévia e
    preservar encontros realizados.
17. E-mails serem enviados somente mediante ação manual e confirmação
    explícita no Web.
18. Auditoria registrar as operações especificadas sem expor segredos.
19. Web e Mobile consumirem as mesmas regras de negócio do backend.
20. Pendências deste documento não serem resolvidas por suposição do
    agente.

## 24. Orientações para agentes de implementação

Este documento é a fonte oficial dos requisitos funcionais.

O agente deverá: - Ler integralmente este documento antes de
implementar. - Mapear requisitos para módulos, casos de uso, APIs,
telas, persistência e testes. - Não remover, reinterpretar ou
simplificar regras aprovadas. - Não criar comportamento definitivo para
itens pendentes. - Se encontrar conflito entre este documento e o código
existente, registrar a divergência e apresentar análise antes de alterar
comportamento. - Manter rastreabilidade entre requisito, implementação e
teste. - Atualizar documentação técnica quando a implementação revelar
necessidade, sem alterar silenciosamente este documento funcional.

## 25. Decisões pendentes --- não presumir

Os itens abaixo precisam de decisão explícita antes de implementar o
comportamento correspondente:

  -----------------------------------------------------------------------
  ID                      Questão pendente        Restrição ao agente
  ----------------------- ----------------------- -----------------------
  PF-01                   Unidade do intervalo    Não escolher uma
                          entre disciplinas: dias unidade por conta
                          corridos ou dias        própria.
                          selecionados de aula?   

  PF-02                   O que fazer quando a    Não truncar carga
                          data final/período      horária nem estender
                          informado não for       período
                          suficiente para         automaticamente.
                          completar a carga       
                          horária?                

  PF-03                   Regras específicas para Preservar aulas
                          alterações de           realizadas; solicitar
                          horário/duração depois  decisão para efeitos
                          de aulas realizadas.    não especificados.

  PF-04                   O envio manual de       Não tratar como
                          e-mail estará           obrigatório no Mobile.
                          disponível no Mobile?   

  PF-05                   Quais cadastros e       Implementar somente o
                          alterações adicionais   escopo mínimo já
                          serão liberados no      definido e autorizado.
                          Mobile?                 

  PF-06                   Matriz numérica         Selecionar versões
                          definitiva das versões  estáveis compatíveis
                          de .NET, Angular, .NET  conforme documento
                          MAUI, MySQL e           técnico e registrar a
                          dependências.           decisão.
  -----------------------------------------------------------------------

------------------------------------------------------------------------

**Fim da Documentação Funcional 1.4**
