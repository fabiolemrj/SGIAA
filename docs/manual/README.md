# Manual do Usuário — SGIAA

**Versão do manual:** 0.3
**Última atualização:** 19/12/2026
**Status:** Em elaboração
**Sistema documentado:** Frontend Web (Angular) e Mobile (.NET MAUI) do SGIAA

Este diretório contém o manual do usuário do **Sistema de Gestão de Instrutores e Agenda Acadêmica (SGIAA)**, orientado a tarefas, para as plataformas Web e Mobile.

## Público-alvo

- **Administrador** — acesso completo, incluindo usuários, perfis e permissões.
- **Coordenação** — gestão funcional, agenda, programações, comunicação e auditoria conforme permissões.
- **Consulta** — visualização conforme permissões.
- **Usuários do Mobile** — coordenação e usuários autorizados; o Mobile não atende instrutores na v1.

> A disponibilidade de cada ação depende das **permissões configuradas no perfil** do usuário e é validada pelo backend. Não presuma comportamento apenas pelo nome do perfil.

## Fontes de verdade

| Fonte | Uso no manual |
|---|---|
| [Documentação Funcional 1.4](../functional/documentacao-funcional-1.4.md) | Regras de negócio (prevalece em caso de divergência). |
| [Regras de Negócio](../business-rules/regras-negocio.md) | Consolidação das regras funcionais. |
| [Especificação Técnica 2.0](../techinical/especificacao-tecnica-2.0.md) | Arquitetura e regras de interface. |
| [Contrato da API](../api/contrato-api.md) | Operações, prévias e confirmações. |
| [Documentação Mobile](../mobile/documentacao-mobile.md) | Escopo, telas e limitações do aplicativo. |
| Código-fonte (`src/web/sgiaa-web`, `src/mobile/SGIAA.Mobile`) | Nomes reais de telas, menus, botões e mensagens. |

## Estrutura

```text
docs/manual/
├── README.md                       # Este arquivo
├── sumario.md                      # Índice geral Web + Mobile
├── _template-secao.md              # Template obrigatório de cada capítulo
├── matriz-rastreabilidade.md       # Controle módulo x regra x permissão x capítulo
├── publicacao.md                   # Estrutura e processo de publicação
├── comum/                          # Conteúdo compartilhado pelas plataformas
├── web/                            # Capítulos do Frontend Web
├── mobile/                         # Capítulos do Mobile
└── assets/                         # Capturas de tela (web/ e mobile/)
    ├── README.md                   # Convenções de capturas
    └── checklist-capturas.md       # Checklist de capturas por capítulo
```

## Convenções editoriais

- Português do Brasil, tom direto, orientado a tarefas.
- Nomes de menus, telas, campos e botões exatamente como aparecem na interface, em **negrito**.
- Instruções no imperativo: “Clique em **Salvar**”, “Selecione a turma”.
- Caminhos de navegação no formato `Agenda > Filtros`.
- Datas em `dd/mm/aaaa` e horários em `HH:mm`.
- Mensagens do sistema reproduzidas literalmente.
- Capturas de tela com dados fictícios e texto alternativo; nunca usar dados reais.
- Não documentar detalhes internos (endpoints, tabelas, classes) no corpo do texto; quando necessário, apenas em **Referências**.
- Cada capítulo deve seguir [_template-secao.md](./_template-secao.md).

## Status de elaboração

| Status | Significado |
|---|---|
| `Planejado` | Capítulo mapeado, ainda sem conteúdo. |
| `Em elaboração` | Estrutura criada, conteúdo em redação. |
| `Em revisão` | Conteúdo completo, aguardando revisão funcional/UX. |
| `Validado` | Revisado e aceito. |
| `Bloqueado` | Aguarda decisão ou correção (pendência registrada). |

O andamento por capítulo está em [sumario.md](./sumario.md) e [matriz-rastreabilidade.md](./matriz-rastreabilidade.md). As capturas de tela seguem o [checklist de capturas](./assets/checklist-capturas.md) e a publicação está definida em [publicacao.md](./publicacao.md).

## Manutenção

1. Atualizar o capítulo afetado sempre que a interface mudar.
2. Revisar capturas de tela e nomes de campos/botões.
3. Atualizar a matriz de rastreabilidade e o status no sumário.
4. Registrar a versão do manual e a data da revisão no topo do capítulo.
5. Em caso de divergência entre interface e regra de negócio, escalar o conflito antes de alterar o manual.
