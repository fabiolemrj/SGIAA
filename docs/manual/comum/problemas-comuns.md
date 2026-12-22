# Problemas comuns — Manual do Usuário SGIAA

> **Status:** Em revisão
> **Plataforma:** Web e Mobile
> **Versão do manual:** 0.4
> **Última revisão:** 19/12/2026

## 1. Objetivo

Reunir mensagens de erro e situações recorrentes (acesso, sessão, conflitos de agenda, permissão, e-mail e rede) com a causa provável e a ação recomendada.

## 2. Problemas de acesso e sessão

| Mensagem exibida | Plataforma | Causa provável | Como agir |
|---|---|---|---|
| “Informe o e-mail” / “E-mail inválido” / “Informe a senha” | Web | Campos vazios ou e-mail em formato inválido. | Preencha/corrija os campos. |
| “Não foi possível entrar. Verifique suas credenciais.” (ou *detail* da API) | Web | E-mail/senha inválidos, usuário inativo ou falha de autenticação. | Confira os dados; se necessário, solicite redefinição ao administrador. |
| “Informe e-mail e senha.” | Mobile | Campos em branco. | Preencha e-mail e senha. |
| Redirecionamento inesperado ao **Login** | Web e Mobile | Sessão expirada ou invalidada e sem renovação automática possível (refresh token ausente, expirado ou recusado). | Entre novamente com suas credenciais. |
| “Não foi possível conectar ao servidor. Verifique a rede.” | Mobile | Sem conexão ou API inacessível. | Verifique a rede e tente novamente. |
| “Tempo limite excedido ao comunicar com a API.” | Mobile | API lenta ou indisponível. | Aguarde e tente novamente. |
| “Erro inesperado: <mensagem>” | Mobile | Falha não prevista. | Reabra o aplicativo; persista, acione o suporte. |

## 3. Permissão negada ou ação indisponível

- O backend valida as permissões em toda operação protegida. A mensagem devolvida pela API (*detail*) é exibida no Web e no Mobile.
- **Cadastros, ocorrências de turma, programações e encontros:** adicionar, editar, ativar/inativar e remover exigem `REGISTROS_GERENCIAR`. O perfil **Consulta** não possui essa permissão e não pode alterar nenhum registro; as ações de escrita ficam ocultas no Web e são recusadas pela API (HTTP 403). Em **Turmas**, o perfil Consulta pode abrir os detalhes e consultar as ocorrências.
- **Reorganização:** exige `CALENDARIO_REORGANIZAR_PERIODOS`. No Mobile e no Web a ação fica oculta sem a permissão; chamadas diretas à API são recusadas.
- **Usuários, auditoria, comunicação e aptidão:** permissões específicas (`USUARIOS_ADMINISTRAR`, `AUDITORIA_CONSULTAR`, `EMAIL_ENVIAR`, `INSTRUTOR_APTIDAO_ALTERAR`).
- **Ação:** solicite ao administrador a permissão/perfil adequado e verifique se é necessário entrar novamente após a alteração.

## 4. Conflitos e validações de agenda

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “A hora de início deve ser anterior à hora de término.” | Horários invertidos ou iguais na programação, disponibilidade ou remanejamento. | Ajuste os horários. |
| “Selecione ao menos um dia da semana” | Nenhum dia marcado na programação. | Marque ao menos um dia. |
| “A data final deve ser igual ou posterior à data inicial.” | Período invertido (turma, período letivo, feriado/recesso). | Corrija as datas. |
| “A data final não pode ser anterior à data inicial.” | Intervalo invertido na Agenda (Lista) do Mobile. | Corrija **Início** e **Fim**. |
| “O período não comporta toda a carga horária.” / “O período informado não é suficiente para completar a carga horária…” | Período insuficiente para a carga da disciplina. | Amplie o período ou ajuste carga/duração/dias. |
| “A disciplina não possui duração de encontro configurada.” | Disciplina sem duração padrão nem específica. | Configure a duração em **Disciplinas**. |
| “Esta programação já possui encontros gerados. Use o recálculo ou a reorganização para alterar a agenda.” | Tentativa de gerar novamente uma programação já gerada. | Use a reorganização ou o recálculo. |
| “A geração não pode ser confirmada com conflitos: …” | Instrutor/ambiente indisponível, sobreposto, sem aptidão ou com capacidade insuficiente. | Corrija o motivo indicado (data, horário e recurso) e gere nova prévia. |
| “A geração não pode ser confirmada: o período é insuficiente para a carga horária.” | Período menor que a carga. | Amplie o período ou ajuste carga/duração. |
| “Nenhum encontro foi gerado para confirmação.” | Nenhuma data válida (dias selecionados/feriados). | Ajuste datas, dias ou feriados/recessos. |
| “Não é possível reorganizar” (Mobile) | A prévia de reorganização não cobre a carga ou contém inconsistências. | Leia os erros/avisos e corrija a programação no Web. |
| “Não foi possível gerar a prévia da reorganização.” / “Não foi possível confirmar a reorganização.” | Falha, permitir/negar permissão ou conflito na revalidação. | Verifique a permissão e os dados da programação; gere nova prévia. |

## 5. Erros de formulário e de cadastro

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Informe o nome” / “Informe o nome completo” / “Informe o título” | Campo obrigatório vazio. | Preencha o campo. |
| “Informe a carga horária” / “A carga horária deve ser maior que zero” | Carga horária vazia ou inválida. | Informe valor maior que zero. |
| “A ordem deve ser maior que zero” | Ordem de módulo inválida. | Informe valor maior que zero. |
| “A capacidade deve ser maior que zero” | Capacidade de ambiente inválida. | Informe valor maior que zero. |
| “A quantidade não pode ser negativa” | Quantidade de alunos negativa. | Informe número ≥ 0. |
| “Selecione o curso” / “Selecione o módulo” / “Selecione a disciplina” / “Selecione a turma” | Seleção obrigatória não informada. | Selecione o item. |
| “Informe o código” / “Informe a data inicial” / “Informe a data final” / “Informe a quantidade de alunos” | Campo obrigatório de turma/período vazio. | Preencha o campo. |
| “Nenhuma disciplina ativa disponível para vínculo.” | Sem disciplinas ativas para criar aptidão. | Cadastre/ative disciplinas. |
| “A data deve estar entre a data inicial e a data final da turma.” | Data da ocorrência fora do período da turma. | Informe uma data dentro do período da turma. |
| “A pontuação deve estar entre 0 e 10” / “Informe a pontuação” | Pontuação ausente ou fora da faixa na ocorrência de **Pontuação do instrutor**. | Informe um inteiro de 0 a 10. |
| “Informe o instrutor para ocorrências do tipo Pontuação do instrutor.” | Ocorrência de pontuação sem instrutor. | Selecione um instrutor cadastrado. |
| “A pontuação só é permitida para ocorrências do tipo Pontuação do instrutor.” | Pontuação informada em tipo diferente. | Remova a pontuação ou altere o tipo. |
| “Não é possível alterar ocorrências de uma turma cancelada.” | Tentativa de escrita em ocorrência de turma cancelada. | A turma cancelada permite somente consulta. |
| “A descrição deve ter no máximo 2000 caracteres.” | Descrição de ocorrência acima do limite. | Reduza o texto para até 2.000 caracteres. |

## 6. Falhas de e-mail (Web)

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Falha no envio: <detalhe>” | Falha no servidor SMTP ou endereço inválido. | Leia o detalhe, revise o endereço e reenvie. |
| “Não foi possível preparar a prévia do e-mail.” | Dados da programação/instrutor indisponíveis. | Verifique a programação e tente novamente. |
| “A programação original não está mais disponível para reenvio.” | Programação removida ou sem vínculo. | Selecione outra programação para uma nova prévia. |
| Não há mensagem de envio | SMTP não configurado no ambiente. | Acione o suporte/administrador do ambiente. |

## 7. Falhas de carregamento

- No Web, avisos temporários trazem o *detail* da API ou mensagens como “Não foi possível carregar …”. Recarregue a página e, se persistir, verifique a conexão com a API e suas permissões.
- No Mobile, use **Atualizar**/**Tentar novamente** após corrigir a rede; listas vazias podem indicar ausência de dados ou filtros restritivos.

## 8. Referências

- [Primeiro acesso e sessão](./primeiro-acesso.md).
- [Perfis e permissões](./permissoes.md).
- [Solução de problemas no Mobile](../mobile/solucao-problemas.md).
- [Contrato da API](../../api/contrato-api.md) — padrão de erro.
- [Programações (Web)](../web/programacoes.md), [Reorganização (Web)](../web/reorganizacao.md).
