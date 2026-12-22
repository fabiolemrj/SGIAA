# Perguntas frequentes — Manual do Usuário SGIAA

> **Status:** Em revisão
> **Plataforma:** Web e Mobile
> **Versão do manual:** 0.4
> **Última revisão:** 19/12/2026

## 1. Objetivo

Responder dúvidas recorrentes sobre acesso, permissões, agenda, programações e diferenças entre Web e Mobile.

## 2. Perguntas e respostas

### Acesso e permissões

**Como obtenho acesso ao sistema?**
O administrador cria seu usuário em **Usuários** e vincula um ou mais perfis. Você recebe o e-mail e a senha inicial e pode entrar pelo Web ou pelo Mobile (conforme perfil autorizado).

**Esqueci minha senha. O que faço?**
Não há recuperação automática de senha. Solicite ao administrador a redefinição em **Usuários > Alterar senha**.

**Por que uma ação não aparece ou é recusada?**
As permissões vêm dos perfis vinculados ao seu usuário e são validadas pelo backend. No Mobile, a ação **Reorganizar período** só é exibida com `CALENDARIO_REORGANIZAR_PERIODOS`; no Web, algumas ações aparecem, mas são recusadas pelo backend sem a permissão. Solicite ao administrador a permissão necessária.

**Qual a diferença entre os perfis Administrador, Coordenação e Consulta?**
Administrador possui todas as permissões; Coordenação possui as permissões funcionais (incluindo reorganização, aptidão, e-mail e auditoria, mas não a administração de usuários por padrão); Consulta é voltado à visualização. As permissões são configuráveis e podem ser alteradas.

### Web x Mobile

**Qual a diferença entre Web e Mobile?**
O Web é a plataforma completa (cadastros, agenda, programações, usuários, auditoria e comunicação). O Mobile é simplificado: login, Início, Agenda, Programações (consulta, filtros e reorganização), consulta de Instrutores e Turmas com filtros, Sobre/Licença (acessível pelo menu lateral) e Sair.

**O Mobile envia e-mails?**
Não. O envio manual de e-mail está disponível somente no Web na v1.

**Posso cadastrar instrutores ou turmas no Mobile?**
Não. No Mobile essas telas são somente leitura; use o Web para cadastros e alterações.

**O perfil Consulta pode adicionar, editar ou excluir registros?**
Não. O perfil **Consulta** é somente visualização: não pode adicionar, editar ou apagar nenhum registro do sistema, inclusive ocorrências de turma. As ações de escrita ficam ocultas na interface e o backend também recusa a operação (HTTP 403). Para cadastrar ou alterar dados, solicite ao administrador um perfil com a permissão `REGISTROS_GERENCIAR` (ou a permissão específica da operação).

**Onde registro ocorrências de uma turma?**
No Web, abra **Turmas**, clique em **Detalhes** na linha da turma e use a seção **Ocorrências** para adicionar, editar ou remover ocorrências (requer `REGISTROS_GERENCIAR`). Turmas canceladas permitem somente consulta, e o Mobile não exibe ocorrências nesta versão.

**O Mobile atende instrutores?**
Não. O Mobile é destinado à coordenação e a usuários autorizados.

### Agenda e programações

**Qual a diferença entre programação e encontro?**
A **programação** define a oferta de uma disciplina para uma turma (datas, dias, horários, instrutor e ambiente). Os **encontros** são as aulas individuais geradas a partir dela e exibidas na agenda.

**O que é uma prévia e por que preciso confirmar?**
A prévia simula o resultado de uma operação que altera vários encontros. Ela não grava nada; somente a confirmação grava as alterações, após o backend revalidar as condições.

**O que acontece com encontros já realizados?**
Encontros com situação **Realizada** são preservados pelo recálculo e pela reorganização.

**Como funciona a reorganização de períodos?**
Com a permissão `CALENDARIO_REORGANIZAR_PERIODOS`, o usuário gera uma prévia (encontros a remover, a criar e realizados preservados, avisos e erros) e confirma. A operação recalcula os encontros, preserva realizados e a carga horária prevista e respeita a sequência de disciplinas.

**Por que não consigo gerar/confirmar encontros?**
Verifique se a disciplina tem carga horária e duração configuradas, se o período comporta a carga horária, se há conflitos de instrutor/ambiente e se a programação ainda não possui encontros gerados. A mensagem exibida indica o motivo.

**Por que não consigo agendar determinado instrutor ou ambiente?**
O backend valida instrutor (ativo, apto, disponível e sem sobreposição) e ambiente (ativo, disponível, sem sobreposição e com capacidade suficiente para a turma). A mensagem de conflito indica data, horário e recurso envolvido.

**Onde vejo a sequência de disciplinas no curso?**
Nesta versão, a interface Web não possui tela para configurar a sequência de disciplinas; a regra é considerada pelo backend quando aplicável.

**O que são feriados e recessos?**
Datas sem aula. Elas são ignoradas no cálculo dos encontros, que avançam para a próxima data disponível preservando a carga horária. Alterar feriados não regera automaticamente os encontros existentes.

### Conta e sistema

**Como sair com segurança?**
No Web, clique em **Sair** na barra superior; no Mobile, abra o menu lateral e toque em **Sair**. Se o token expirar ou ficar inválido, o sistema tenta renovar a sessão automaticamente; quando a renovação não é possível, você é redirecionado ao login.

**Onde consulto a versão e a licença do sistema?**
No Web, em **Sobre** (menu lateral ou atalho do Início). No Mobile, abra o **menu lateral** e toque em **Sobre**; a tela **Licença AGPL-3.0** permite ler o texto integral offline.

**Por que preciso entrar novamente?**
A sessão expirou ou foi invalidada e não foi possível renová-la automaticamente. Entre novamente com suas credenciais.

## 3. Referências

- [Manual do Usuário — visão geral](../README.md).
- [Glossário](./glossario.md).
- [Perfis e permissões](./permissoes.md).
- [Problemas comuns](./problemas-comuns.md).
- [Primeiro acesso e sessão](./primeiro-acesso.md).
