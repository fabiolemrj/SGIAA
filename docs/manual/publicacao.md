# Publicação e manutenção — Manual do Usuário SGIAA

**Versão:** 0.4
**Última atualização:** 19/12/2026

Este documento define a estrutura e o processo de publicação do Manual do Usuário. O manual é escrito em Markdown em `docs/manual/` e pode ser publicado como site estático, PDF ou ambos.

## 1. Estrutura da fonte

```text
docs/manual/
├── README.md                    # Apresentação e convenções
├── sumario.md                   # Índice geral
├── publicacao.md                # Este documento
├── matriz-rastreabilidade.md    # Cobertura e status
├── comum/                       # Acesso, glossário, permissões, FAQ, problemas
├── web/                         # Capítulos do Frontend Web
├── mobile/                      # Capítulos do Mobile
└── assets/
    ├── README.md                # Convenções de capturas
    ├── checklist-capturas.md    # Checklist por capítulo
    ├── web/                     # Imagens do Web
    └── mobile/                  # Imagens do Mobile
```

Navegação oficial: seguir a ordem de [sumario.md](./sumario.md).

## 2. Opções de publicação

| Formato | Quando usar | Ferramenta sugerida | Observações |
|---|---|---|---|
| **Site estático (recomendado)** | Consulta online, busca e navegação; links permanentes. | **MkDocs Material** a partir de `docs/manual` | Publicável em GitHub Pages ou servidor interno. |
| **PDF** | Distribuição offline/impressão. | **Pandoc** ou plugin PDF do MkDocs | Gerado a partir dos mesmos arquivos Markdown. |
| **Markdown no repositório** | Leitura rápida no GitHub, revisão em PR. | GitHub | Já disponível hoje em `docs/manual/`. |

**Recomendação:** publicar o site estático com MkDocs Material e gerar PDF opcionalmente na mesma esteira.

## 3. Configuração implementada (MkDocs)

O site é configurado pelo `mkdocs.yml`, na raiz do repositório:

- `docs/index.md` é a página inicial pública do site (URL raiz), com links para o manual.
- `docs_dir: docs` — permite que os links relativos do manual para documentos internos (`../functional`, `../mobile`, `../api` etc.) continuem funcionando no site publicado.
- Navegação em quatro seções: **Manual do Usuário**, **Comum**, **Frontend Web**, **Mobile** e **Governança** (matriz, publicação, capturas e template).
- `not_in_nav` oculta da navegação os documentos técnicos de `docs/` que não fazem parte do manual, sem removê-los do build (os links para eles continuam válidos).
- Tema **Material** com idioma `pt-BR`, seções de navegação e busca.
- `site_url: https://fabiolemrj.github.io/SGIAA/` — deve ser ajustado caso o endereço de publicação mude.

Validação local:

```powershell
pip install mkdocs-material
mkdocs build --strict
```

O build gera o diretório `site/` (ignorado pelo `.gitignore`).

## 4. Fluxo de publicação (CI)

O workflow `.github/workflows/manual.yml` foi criado seguindo o padrão dos demais workflows:

1. **Gatilhos:** `push` em `main`, `pull_request` em `main` (paths `docs/manual/**`, `docs/functional/**`, `docs/mobile/**`, `docs/api/**`, `mkdocs.yml`, o próprio workflow) e `workflow_dispatch`.
2. `actions/checkout@v4` → `actions/setup-python@v5` (Python 3.12) → instalação de `mkdocs-material`.
3. `mkdocs build --strict` — falha o build em erros de navegação/configuração.
4. Em `main`: upload do artefato `site/` (`actions/upload-pages-artifact@v3`) e deploy no GitHub Pages (`actions/deploy-pages@v4`).
5. Em PR: apenas build/validação, sem deploy.

**Pré-requisito de repositório:** habilitar GitHub Pages com origem **GitHub Actions** (Settings → Pages → Build and deployment → Source: GitHub Actions). Se o repositório for privado ou o Pages não for desejado, substituir a etapa de deploy por upload de artefato (`actions/upload-artifact@v4`) para download/publicação manual.

Para PDF (opcional), adicionar etapa posterior com Pandoc ou plugin de PDF do MkDocs e publicá-lo como artefato da release.

### 4.1 Como o usuário acessa o manual

| Forma de acesso | URL / caminho | Observações |
|---|---|---|
| Site publicado (GitHub Pages) | `https://fabiolemrj.github.io/SGIAA/` | Requer merge em `main` e Pages com origem **GitHub Actions**. |
| Site local (desenvolvimento) | `http://127.0.0.1:8000/SGIAA/` | Executar `python -m mkdocs serve --dev-addr 127.0.0.1:8000` na raiz. O caminho `/SGIAA/` decorre do `site_url`. |
| Markdown no repositório | `docs/manual/README.md` e `docs/manual/sumario.md` | Leitura direta no GitHub ou em editor local. |

## 5. Versionamento e registro de revisão

- Versão do manual no topo de cada capítulo (`Versão do manual`) e no `README.md`.
- Atualizar a versão sempre que houver mudança de conteúdo ou de capturas.
- Registrar no histórico abaixo as publicações relevantes.

| Versão do manual | Data | Versão do sistema | Resumo |
|---|---|---|---|
| 0.1 | 17/12/2026 | — | Estrutura inicial, capítulos Web, Mobile e comuns redigidos (em revisão). |
| 0.2 | 19/12/2026 | — | Mobile: filtros em Instrutores, Programações e Turmas; acesso à tela Sobre pelo menu lateral; orientações de build Release Android. |
| 0.3 | 19/12/2026 | — | Permissão `REGISTROS_GERENCIAR` para operações de escrita e reforço de que o perfil Consulta é somente visualização (não adiciona, edita nem apaga registros). |
| 0.4 | 19/12/2026 | — | Turmas: página de detalhes e sublista de ocorrências (tipos, pontuação do instrutor, permissões, turma cancelada somente leitura e mensagens). |

## 6. Processo de manutenção

1. **Mudança de interface ou regra:** abrir issue/PR atualizando o capítulo afetado.
2. **Revisão funcional:** validar passos, permissões e mensagens com um usuário de cada perfil (Administrador, Coordenação, Consulta).
3. **Capturas:** atualizar as imagens conforme [checklist-capturas.md](./assets/checklist-capturas.md) e registrar a data.
4. **Status:** atualizar [sumario.md](./sumario.md) e [matriz-rastreabilidade.md](./matriz-rastreabilidade.md).
5. **Publicação:** executar a esteira (`mkdocs build --strict`) e publicar.
6. **Pendências:** revisar a cada release os itens de PT-06/PF-05, PT-08, PF-04/PT-05 e as limitações registradas.

## 7. Critérios de aceite da publicação

- [ ] Todos os capítulos do `sumario.md` existem e estão na navegação.
- [ ] `mkdocs build --strict` executa sem erros.
- [ ] Links internos e imagens resolvem no site publicado.
- [ ] Busca retorna resultados dos capítulos.
- [ ] Manual linkado no `README.md` do repositório.
- [ ] Revisão funcional e de UX registradas.
- [ ] PDF (se aplicável) gerado e anexado à release.
