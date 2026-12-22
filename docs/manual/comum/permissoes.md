# Perfis e permissões — Manual do Usuário SGIAA

**Status:** Em elaboração
**Plataforma:** Web e Mobile
**Versão do manual:** 0.4
**Última revisão:** 19/12/2026

## Como funciona

- O acesso é controlado por **perfis** que reúnem **permissões** configuráveis.
- O backend valida as permissões em toda operação protegida; o Frontend Web e o Mobile apenas exibem ou ocultam ações conforme a sessão.
- O perfil **Consulta** não tem permissão para adicionar, editar ou apagar nenhum registro do sistema (somente visualização).
- Não presuma permissões pelo nome do perfil: um perfil pode ser alterado por um administrador.
- Quando uma ação não estiver disponível, confirme com o administrador se o seu perfil possui a permissão necessária.

## Permissões cadastradas

| Permissão | O que permite | Onde aparece |
|---|---|---|
| `REGISTROS_GERENCIAR` | Adicionar, editar, inativar, ativar e remover registros do sistema (cadastros, ocorrências de turma, programações e encontros). | Web (listas, formulários e detalhes das telas de cadastros, Turmas > Ocorrências, Programações e Agenda) |
| `CALENDARIO_REORGANIZAR_PERIODOS` | Gerar prévia e confirmar a reorganização inteligente de uma programação. | Web (Detalhes da programação) e Mobile (Detalhes da programação) |
| `USUARIOS_ADMINISTRAR` | Administrar usuários, perfis, vínculos entre usuários e perfis e permissões dos perfis. | Web (Usuários e permissões) |
| `INSTRUTOR_APTIDAO_ALTERAR` | Alterar/avaliar a aptidão de instrutores para disciplinas. | Web (Instrutores > Aptidões) |
| `EMAIL_ENVIAR` | Gerar prévia, enviar e consultar o histórico de e-mails manuais. | Web (Comunicação) |
| `AUDITORIA_CONSULTAR` | Consultar os eventos de auditoria. | Web (Auditoria) |

## Perfis iniciais

Os perfis criados na carga inicial do sistema servem como ponto de partida e podem ser ajustados pelo administrador:

| Perfil | Permissões iniciais |
|---|---|
| **Administrador** | Todas as permissões cadastradas. |
| **Coordenação** | `REGISTROS_GERENCIAR`, `CALENDARIO_REORGANIZAR_PERIODOS`, `INSTRUTOR_APTIDAO_ALTERAR`, `EMAIL_ENVIAR`, `AUDITORIA_CONSULTAR` (sem `USUARIOS_ADMINISTRAR` por padrão). |
| **Consulta** | Nenhuma permissão por padrão (somente visualização; não pode adicionar, editar ou apagar registros). |

> **Atenção:** as permissões funcionais de cadastro e consulta dependem do perfil/autenticação e podem ser ajustadas. O manual de cada módulo detalha o que é exibido a cada perfil.

## Diferenças Web x Mobile

| Recurso | Web | Mobile |
|---|---|---|
| Cadastros completos (instrutores, cursos, módulos, disciplinas, ambientes, turmas, ocorrências de turma, períodos letivos, feriados/recessos) | Sim | Não (apenas consulta de instrutores e turmas, sem ocorrências) |
| Usuários, perfis e permissões | Sim | Não |
| Auditoria | Sim | Não |
| Comunicação (e-mail) | Sim | Não (fora da v1) |
| Reorganização inteligente | Sim, com `CALENDARIO_REORGANIZAR_PERIODOS` | Sim, com `CALENDARIO_REORGANIZAR_PERIODOS` |
| Agenda e programações (consulta) | Sim | Sim |

## Observações para o redator do manual

- No Web, os botões de adicionar, editar, remover, ativar/inativar e a ação **Reorganizar período** ficam ocultos quando o usuário não possui a permissão correspondente; a autorização efetiva ocorre no backend, que recusa a operação com HTTP 403.
- No Mobile, a ação de reorganização é exibida somente quando o usuário possui `CALENDARIO_REORGANIZAR_PERIODOS`.
- Em caso de token expirado ou inválido, o sistema tenta renovar a sessão automaticamente; se a renovação falhar, o usuário volta à tela de login e deve autenticar-se novamente.
