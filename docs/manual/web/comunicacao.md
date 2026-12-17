# Comunicação (e-mail) — Manual do Usuário (Web)

> **Status:** Em revisão
> **Plataforma:** Web (Angular)
> **Versão do manual:** 0.1
> **Última revisão:** 17/12/2026

## 1. Objetivo

Preparar, revisar e enviar manualmente e-mails a instrutores com os dados atuais de uma programação, além de consultar o histórico de tentativas.

## 2. Quem pode usar

- Exige a permissão `EMAIL_ENVIAR`.
- Disponível somente no **Web**; o envio de e-mail não faz parte do Mobile na v1.
- **Nenhum e-mail é enviado automaticamente**: o envio sempre depende de ação manual e confirmação do usuário.

## 3. Antes de começar

- Existirem instrutores ativos e programações vinculadas a eles.
- O servidor de e-mail (SMTP) deve estar configurado no ambiente (definição por ambiente é pendência operacional).
- Ter revisado os endereços cadastrados do instrutor.

## 4. Tela

**Cabeçalho:** título **Comunicação** e o aviso **Envio manual de e-mails a instrutores. Nenhum e-mail é enviado automaticamente.**

**Painel Preparar envio:**

- **Instrutor**: lista de instrutores ativos.
- **Programação**: lista filtrada pelas programações do instrutor selecionado, no formato *Disciplina · Turma · data inicial a data final*. Sem instrutor selecionado, exibe a dica **Selecione um instrutor primeiro.**
- **Observações (opcional)**: texto adicional para o instrutor (até 1000 caracteres).
- Botão **Preparar prévia**.

**Painel Revisar e confirmar** (exibido após a prévia):

- Resumo **Destinatário: <instrutor> · Disciplina: <disciplina>**.
- Campos editáveis: **E-mail de destino** (com dica dos e-mails cadastrados: corporativo/pessoal), **Assunto** e **Mensagem**.
- Botões **Cancelar** e **Confirmar envio**.

**Painel Histórico de envios:**

- Botão **Atualizar histórico** (ícone de atualizar).
- Colunas: **Data/hora**, **Instrutor**, **E-mail**, **Disciplina** (com indicação da programação), **Assunto**, **Responsável**, **Resultado** (*Enviado*/*Falha*), **Detalhe da falha** e **Ações**.
- Em **Ações**: **Preparar novo envio para esta programação** (desabilitado quando a programação não está mais disponível).
- Sem registros: **Nenhum envio de e-mail registrado.**

_(As capturas de tela serão adicionadas conforme o [padrão de capturas](../assets/README.md).)_

## 5. Passo a passo

### 5.1 Preparar a prévia do e-mail

1. Acesse **Comunicação** no menu lateral.
2. Em **Preparar envio**, selecione o **Instrutor**.
3. Selecione a **Programação** desejada (a lista é filtrada pelo instrutor).
4. Se desejar, preencha **Observações (opcional)**.
5. Clique em **Preparar prévia**.

**Resultado esperado:** o painel **Revisar e confirmar** é exibido com o destinatário sugerido, o assunto e a mensagem preenchidos com os dados atuais da programação.

### 5.2 Revisar e confirmar o envio

1. Em **Revisar e confirmar**, confira e ajuste **E-mail de destino**, **Assunto** e **Mensagem**.
2. Clique em **Confirmar envio**.
3. Aguarde o resultado:
   - Sucesso: a mensagem **E-mail enviado com sucesso.** é exibida, o painel de revisão é fechado e o histórico é atualizado.
   - Falha: a mensagem **Falha no envio: <detalhe>** é exibida e o histórico é atualizado.
4. Para desistir antes de enviar, clique em **Cancelar**.

**Resultado esperado:** o envio é executado e cada tentativa (sucesso ou falha) é registrada no histórico e na auditoria.

### 5.3 Reenviar a partir do histórico

1. No **Histórico de envios**, localize a tentativa e clique em **Preparar novo envio para esta programação** (ícone de replay).
2. Revise a nova prévia e confirme o envio, se desejado.

**Resultado esperado:** uma nova prévia é preparada para a mesma programação. Cada reenvio gera um novo registro no histórico, sem sobrescrever as tentativas anteriores.

### 5.4 Atualizar o histórico

- Clique em **Atualizar histórico** para recarregar a lista de tentativas.

## 6. Campos e regras

| Campo | Obrigatório | Regra | Exemplo |
|---|---|---|---|
| Instrutor | Sim | Somente instrutores ativos; o botão **Preparar prévia** fica desabilitado sem ele. | Maria Silva |
| Programação | Sim | Lista apenas programações do instrutor selecionado. | Lógica · T2026-1 · 01/02/2026 a 30/06/2026 |
| Observações (opcional) | Não | Até 1000 caracteres. | O encontro de 10/03 foi antecipado. |
| E-mail de destino | Sim | E-mail válido, até 255 caracteres; pré-preenchido com o endereço sugerido. | maria@escola.com |
| Assunto | Sim | Até 300 caracteres; pré-preenchido pela prévia. | Programação de Lógica de Programação |
| Mensagem | Sim | Pré-preenchida pela prévia; pode ser editada. | — |

## 7. Prévias, confirmações e efeitos

- **Preparar prévia** apenas monta a mensagem; nada é enviado.
- O envio só ocorre após **Confirmar envio**, com revisão de **E-mail de destino**, **Assunto** e **Mensagem**.
- Cada tentativa (sucesso ou falha) é registrada no histórico e na auditoria.
- O reenvio cria um novo registro; o histórico anterior é preservado.
- Se a programação original não existir mais, o reenvio é bloqueado com a mensagem **A programação original não está mais disponível para reenvio.**

## 8. Erros e mensagens

| Mensagem exibida | Causa provável | Como agir |
|---|---|---|
| “Selecione um instrutor primeiro.” (dica no campo Programação) | Nenhum instrutor selecionado. | Selecione o instrutor. |
| “E-mail enviado com sucesso.” | Envio concluído. | Verifique o histórico; o painel de revisão é fechado. |
| “Falha no envio: <detalhe>” | Falha no servidor SMTP ou endereço inválido. | Leia o detalhe exibido, revise o endereço e tente reenviar. |
| “Não foi possível preparar a prévia do e-mail.” (ou *detail* da API) | Instrutor/programação sem dados ou falha de consulta. | Verifique a programação e tente novamente. |
| “Não foi possível enviar o e-mail.” (ou *detail* da API) | Falha de validação ou comunicação antes do envio. | Revise os campos e tente novamente. |
| “Não foi possível carregar os dados de comunicação.” | Falha ao carregar instrutores, programações ou histórico. | Recarregue a página. |
| “Não foi possível atualizar o histórico.” | Falha ao recarregar o histórico. | Clique novamente em **Atualizar histórico**. |
| “A programação original não está mais disponível para reenvio.” | Programação removida ou sem vínculo. | Prepare um novo envio selecionando outra programação. |

## 9. Dicas e limitações

- A lista de programações depende do instrutor selecionado; ao trocar o instrutor, uma programação inválida é desmarcada.
- O conteúdo sugerido usa os dados atuais da programação; revise sempre antes de confirmar.
- O histórico exibe o responsável pelo envio e o resultado de cada tentativa.
- Envio de e-mail no Mobile e credenciais SMTP não fazem parte desta tela (pendências PF-04/PT-05 e PT-09).

## 10. Referências

- Documentação Funcional 1.4 — §18.
- Regras de Negócio — §16.
- Contrato da API — §5.1.
- [Perfis e permissões](../comum/permissoes.md).
- [Programações](./programacoes.md).
