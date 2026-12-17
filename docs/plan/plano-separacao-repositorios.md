# Plano de separação dos repositórios — Backend, Frontend e Mobile

**Versão:** 1.1 (implementado)
**Data:** 2026-12-17
**Status:** Implementado — repositórios `fabiolemrj/sgiaa-api`, `fabiolemrj/sgiaa-web` e `fabiolemrj/sgiaa-mobile` criados e publicados; monorepo mantido como legado.
**Relacionado:** [`docs/deployment/render.md`](../deployment/render.md), [`docs/deployment/render-manual.md`](../deployment/render-manual.md), [`docs/deployment/implantacao.md`](../deployment/implantacao.md), ADR-001.

Este plano descreve a replicação do repositório atual `fabiolemrj/SGIAA` em três repositórios independentes — backend, frontend e mobile — cada um com sua própria solution/workspace, histórico de CI/CD e projeto no GitHub. O repositório atual **será mantido** como versão de referência (monolito legado).

---

## 1. Objetivos e não objetivos

### 1.1 Objetivos

- Separar o SGIAA em três repositórios GitHub independentes:
  - **Backend:** `fabiolemrj/sgiaa-api` (ou `sgiaa-backend`) — solução .NET com `SGIAA.sln`, projetos de domínio, aplicação, infraestrutura, API e testes.
  - **Frontend:** `fabiolemrj/sgiaa-web` — workspace Angular autônomo (`package.json`, `angular.json`, `src/`).
  - **Mobile:** `fabiolemrj/sgiaa-mobile` — solução `SGIAA.Mobile.sln` com o projeto .NET MAUI.
- Cada repositório deve compilar, testar e publicar de forma autônoma, sem referências a caminhos do monorepo.
- Preservar rastreabilidade: histórico Git relevante (ou snapshot versionado), tags de release e compatibilidade da API (`/api/v1`).
- Manter o repositório atual `fabiolemrj/SGIAA` intacto como versão legada (código, documentação, site MkDocs e deploy existente), sem novas funcionalidades.

### 1.2 Não objetivos

- Não reescrever regras de negócio, contratos de API ou comportamento da aplicação nesta etapa.
- Não dividir a documentação (`docs/`) nem o site MkDocs em um repositório próprio agora (permanecem no repositório legado `SGIAA`).
- Não unificar o deploy dos três repositórios em um único pipeline.
- Não alterar a stack ou versões (ADR-001: .NET 10, Angular 20/Node 24, MySQL 8.4, MAUI 10).

---

## 2. Premissas e decisões propostas

| Tema | Decisão proposta | Observação |
|---|---|---|
| Nomes dos repositórios | `sgiaa-api`, `sgiaa-web`, `sgiaa-mobile` | Alinhados aos nomes dos serviços Render (`sgiaa-api`, `sgiaa-web`). Confirmar antes de criar. |
| Repositório legado | `fabiolemrj/SGIAA` permanece no ar, mantido como versão atual | Após validação, receber aviso no README e, opcionalmente, ser arquivado no GitHub (somente leitura). |
| Preservação de histórico | Recomendado: extrair histórico por `git filter-repo` | Alternativa mais simples: replicação por snapshot (sem histórico) — ver §3.2. |
| Solution do backend | `SGIAA.sln` na raiz do `sgiaa-api`, contendo apenas backend + testes | O `SGIAA.sln` atual já inclui somente backend e testes. |
| Solution do frontend | Workspace Angular na raiz do `sgiaa-web` (não há `.sln`) | O equivalente à solution é o workspace `package.json`/`angular.json`. |
| Solution do mobile | `SGIAA.Mobile.sln` na raiz do `sgiaa-mobile` | O mobile já possui solution própria. |
| Dockerfiles | Todos os Dockerfiles ficam na raiz da solution/workspace de cada repositório | `sgiaa-api/Dockerfile`; `sgiaa-web/Dockerfile` (local/Compose) e `sgiaa-web/Dockerfile.render` (Render); `sgiaa-mobile` não usa Docker. Evita divergência com cópias em `deploy/docker/`. |
| Deploy | Render (Blueprint ou manual) por repositório; GHCR/SSH legado permanece apenas no repositório `SGIAA` | O `deploy.yml` atual publica API e Web juntos; deve ser dividido ou substituído pelo deploy do Render. |
| Documentação | Permanece no repositório `SGIAA` | Links e URLs dos novos repositórios serão atualizados na documentação legada. |
| Licença | Copiar `LICENSE.txt` (AGPL-3.0) para cada novo repositório | Obrigatório para preservar a licença. |
| Segredos | Nunca replicar `.env`, `senha.txt` ou credenciais | Remover `senha.txt`, rotacionar credenciais e revisar `.env.example`. |

---

## 3. Inventário atual e destino dos arquivos

### 3.1 Mapa de origem → destino

| Origem no monorepo | Repositório de destino | Caminho de destino |
|---|---|---|
| `src/backend/SGIAA.Domain/` | `sgiaa-api` | `src/SGIAA.Domain/` |
| `src/backend/SGIAA.Application/` | `sgiaa-api` | `src/SGIAA.Application/` |
| `src/backend/SGIAA.Infrastructure/` | `sgiaa-api` | `src/SGIAA.Infrastructure/` |
| `src/backend/SGIAA.Api/` | `sgiaa-api` | `src/SGIAA.Api/` |
| `tests/SGIAA.*.Tests/` | `sgiaa-api` | `tests/SGIAA.*.Tests/` |
| `SGIAA.sln` | `sgiaa-api` | `SGIAA.sln` (ajustar caminhos dos projetos) |
| `Dockerfile` / `deploy/docker/backend.Dockerfile` | `sgiaa-api` | `Dockerfile` (canônico na raiz) |
| `deploy/docker/backend-entrypoint.sh` | `sgiaa-api` | `deploy/docker/backend-entrypoint.sh` |
| `deploy/scripts/seed-demo.ps1` | `sgiaa-api` | `deploy/scripts/seed-demo.ps1` |
| `docker-compose.yml` | `sgiaa-api` | `docker-compose.yml` reduzido (serviços `mysql` + `api`) |
| `render.yaml` (serviços MySQL/API) | `sgiaa-api` | `render.yaml` (somente `sgiaa-mysql` + `sgiaa-api`) |
| `.env.example` (variáveis de API/MySQL) | `sgiaa-api` | `.env.example` reduzido |
| `.github/workflows/backend.yml` | `sgiaa-api` | `.github/workflows/backend.yml` (sem prefixos `src/backend`) |
| `.github/workflows/docker.yml` (parte da API) | `sgiaa-api` | `.github/workflows/docker.yml` |
| `.github/workflows/deploy.yml` (parte da API) | `sgiaa-api` | `.github/workflows/deploy.yml` (ou substituído por deploy Render) |
| `global.json` | `sgiaa-api` | `global.json` |
| `src/web/sgiaa-web/` | `sgiaa-web` | raiz do repositório |
| `assets/branding/` | `sgiaa-web` | `assets/branding/` (ajustar `angular.json` e Dockerfile) |
| `deploy/docker/frontend.Dockerfile` | `sgiaa-web` | `Dockerfile` (raiz da solution) |
| `deploy/docker/frontend.render.Dockerfile` | `sgiaa-web` | `Dockerfile.render` (raiz da solution) |
| `deploy/docker/nginx.conf` / `nginx.render.conf` | `sgiaa-web` | `deploy/docker/nginx.conf` / `nginx.render.conf` |
| `render.yaml` (serviço Web) | `sgiaa-web` | `render.yaml` (somente `sgiaa-web`) |
| `docker-compose.yml` (parte Web) | `sgiaa-web` | `docker-compose.yml` próprio (opcional) |
| `.github/workflows/frontend.yml` | `sgiaa-web` | `.github/workflows/frontend.yml` (sem prefixos `src/web/sgiaa-web`) |
| `.github/workflows/docker.yml` (parte Web) | `sgiaa-web` | `.github/workflows/docker.yml` |
| `src/mobile/SGIAA.Mobile.sln` | `sgiaa-mobile` | `SGIAA.Mobile.sln` (ajustar caminho) |
| `src/mobile/SGIAA.Mobile/` | `sgiaa-mobile` | `src/SGIAA.Mobile/` |
| `Resources/` (branding já embutido) | `sgiaa-mobile` | `src/SGIAA.Mobile/Resources/` |
| `global.json` | `sgiaa-mobile` | `global.json` |
| `.github/workflows/mobile.yml` (novo) | `sgiaa-mobile` | `.github/workflows/mobile.yml` |
| `docs/`, `mkdocs.yml`, `.github/workflows/manual.yml` | `SGIAA` (legado) | permanecem inalterados |
| `senha.txt`, `.env` | — | **não replicar**; remover `senha.txt` e rotacionar credenciais |

### 3.2 Acoplamentos atuais a resolver

| Acoplamento | Situação atual | Ação na separação |
|---|---|---|
| Branding Web | `angular.json` usa `input: "../../../assets/branding"`; Dockerfiles copiam `assets/branding` | Copiar `assets/branding` para o repositório `sgiaa-web` (ex.: `public/assets/branding` ou `assets/branding`) e ajustar `angular.json` e Dockerfiles para caminhos relativos à raiz do workspace. |
| Branding Mobile | Ícones/splash já estão em `Resources/` derivados de `assets/branding` | Manter em `Resources/`; registrar a origem e o procedimento de atualização. |
| URL da API no Mobile | `ApiConfig.cs` com `localhost` e `10.0.2.2` | Tornar configurável por build/ambiente e definir a URL HTTPS de produção (PT-08). |
| URL da API no Web | `environment.prod.ts` usa `/api/v1` relativo | Manter relativo no Web com proxy Nginx; em desenvolvimento local, configurar proxy ou `environment.ts`. |
| CORS | `Cors__Origins__0` no backend aponta para o domínio do Web | Configurar no `sgiaa-api` a URL pública do `sgiaa-web`. |
| Rede privada Render | `sgiaa-web` → `sgiaa-api` via `API_HOST`/`API_PORT` | Serviços continuam na mesma conta/região Render; validar após criar os repositórios. |
| Contrato da API | `docs/api/contrato-api.md` no monorepo | Permanece no repositório legado; versionar API (`/api/v1`) e registrar matriz de compatibilidade entre versões dos três repositórios. |
| Workflows | Triggers disparam em qualquer push do monorepo | Cada workflow passa a rodar apenas no repositório do componente, sem `working-directory`/prefixos do monorepo. |
| Deploy GHCR/SSH | `deploy.yml` publica `sgiaa-api` e `sgiaa-web` juntos | Dividir por repositório ou substituir pelo deploy Render de cada repositório; manter o legado intacto no `SGIAA`. |

---

## 4. Arquitetura alvo

```text
fabiolemrj/SGIAA                 (legado, mantido; docs + MkDocs + referência)
fabiolemrj/sgiaa-api             (backend .NET 10 + testes + Docker + Render API/MySQL)
fabiolemrj/sgiaa-web             (frontend Angular 20 + Nginx + Docker + Render Web)
fabiolemrj/sgiaa-mobile          (.NET MAUI + solution própria + CI de build)
```

### 4.1 Estrutura proposta — `sgiaa-api`

```text
sgiaa-api/
├── SGIAA.sln
├── global.json
├── Dockerfile                  # canônico (baseado no Dockerfile atual da raiz)
├── docker-compose.yml          # mysql + api
├── render.yaml                 # sgiaa-mysql + sgiaa-api
├── .env.example
├── .dockerignore
├── .gitignore
├── .editorconfig
├── LICENSE.txt
├── deploy/
│   ├── docker/backend-entrypoint.sh
│   └── scripts/seed-demo.ps1
├── src/
│   ├── SGIAA.Domain/
│   ├── SGIAA.Application/
│   ├── SGIAA.Infrastructure/
│   └── SGIAA.Api/
├── tests/
│   ├── SGIAA.Domain.Tests/
│   ├── SGIAA.Application.Tests/
│   ├── SGIAA.Infrastructure.Tests/
│   └── SGIAA.Api.Tests/
└── .github/workflows/
    ├── backend.yml
    ├── docker.yml
    └── deploy.yml
```

### 4.2 Estrutura proposta — `sgiaa-web`

```text
sgiaa-web/
├── package.json
├── package-lock.json
├── angular.json
├── tsconfig*.json
├── eslint.config.js
├── .editorconfig
├── .gitignore
├── LICENSE.txt
├── README.md
├── Dockerfile                  # build local/Compose (raiz da solution)
├── Dockerfile.render           # build Render (raiz da solution)
├── assets/branding/            # cópia da identidade visual
├── public/
├── src/                        # código Angular (ex-src/web/sgiaa-web/src)
├── deploy/
│   └── docker/
│       ├── nginx.conf
│       └── nginx.render.conf
├── render.yaml                 # sgiaa-web (dockerfilePath: ./Dockerfile.render)
└── .github/workflows/
    ├── frontend.yml
    └── docker.yml
```

### 4.3 Estrutura proposta — `sgiaa-mobile`

```text
sgiaa-mobile/
├── SGIAA.Mobile.sln
├── global.json
├── .gitignore
├── LICENSE.txt
├── README.md
├── src/
│   └── SGIAA.Mobile/
│       ├── SGIAA.Mobile.csproj
│       ├── Services/ApiConfig.cs
│       ├── Resources/          # ícones, splash, fontes
│       └── ...
└── .github/workflows/
    └── mobile.yml
```

---

## 5. Estratégia de replicação

O processo de replicação é o mesmo para os três repositórios e será executado como um **playbook** repetível:

1. Criar o repositório vazio no GitHub (privado ou público, conforme decisão), com branch `main` e proteção de branch.
2. Extrair o conteúdo do monorepo (`git filter-repo` para preservar histórico ou cópia por snapshot — §5.1/§5.2).
3. Reorganizar os caminhos conforme §4.
4. Copiar arquivos de governança (`.gitignore`, `.editorconfig`, `LICENSE.txt`, `README.md` próprio).
5. Ajustar referências internas (solution, `ProjectReference`, `angular.json`, Dockerfiles, workflows).
6. Validar localmente com os comandos de §6.
7. Publicar o repositório no GitHub e executar o workflow de CI.
8. Configurar o deploy (Render) e os segredos no painel.
9. Registrar a release `v1.0.0` e a matriz de compatibilidade em `docs/`.

### 5.1 Opção recomendada — preservar histórico

Requer `git filter-repo` (`pip install git-filter-repo`). Executar sempre em um clone novo, nunca no monorepo de trabalho.

Exemplo para o backend:

```powershell
git clone https://github.com/fabiolemrj/SGIAA.git sgiaa-api
cd sgiaa-api
git filter-repo `
  --path src/backend `
  --path tests `
  --path Dockerfile `
  --path deploy/docker/backend-entrypoint.sh `
  --path deploy/docker/backend.Dockerfile `
  --path deploy/scripts/seed-demo.ps1 `
  --path global.json `
  --path .gitignore `
  --path .dockerignore `
  --path LICENSE.txt `
  --path .github/workflows/backend.yml `
  --path-rename src/backend/:src/ `
  --path-rename deploy/docker/backend.Dockerfile:Dockerfile
```

> Após o filtro, revisar `SGIAA.sln` e os `ProjectReference` dos projetos de teste (o `src/backend/` foi renomeado para `src/`). No repositório de destino, `src/SGIAA.Api/SGIAA.Api.csproj` referencia `..\SGIAA.Application\...` e `..\SGIAA.Infrastructure\...` — os caminhos relativos continuam válidos. Os testes referenciam `..\..\src\backend\...` e devem ser ajustados para `..\..\src\...`.

Exemplo para o frontend e mobile:

```powershell
git clone https://github.com/fabiolemrj/SGIAA.git sgiaa-web
cd sgiaa-web
git filter-repo `
  --path src/web/sgiaa-web `
  --path assets/branding `
  --path deploy/docker/frontend.Dockerfile `
  --path deploy/docker/frontend.render.Dockerfile `
  --path deploy/docker/nginx.conf `
  --path deploy/docker/nginx.render.conf `
  --path .github/workflows/frontend.yml `
  --path .gitignore `
  --path .editorconfig `
  --path LICENSE.txt `
  --path-rename src/web/sgiaa-web/: `
  --path-rename deploy/docker/frontend.Dockerfile:Dockerfile `
  --path-rename deploy/docker/frontend.render.Dockerfile:Dockerfile.render
```

```powershell
git clone https://github.com/fabiolemrj/SGIAA.git sgiaa-mobile
cd sgiaa-mobile
git filter-repo `
  --path src/mobile `
  --path global.json `
  --path .gitignore `
  --path LICENSE.txt `
  --path-rename src/mobile/SGIAA.Mobile.sln:SGIAA.Mobile.sln `
  --path-rename src/mobile/SGIAA.Mobile/:src/SGIAA.Mobile/
```

Depois do filtro, adicionar manualmente os arquivos que não existiam no monorepo (ex.: `README.md` próprio, `.github/workflows/mobile.yml`, `render.yaml` reduzido, `docker-compose.yml` por repositório) e remover arquivos que não se aplicam ao componente.

### 5.2 Opção alternativa — snapshot sem histórico

Se a prioridade for velocidade e a perda de histórico for aceitável:

1. Copiar apenas as pastas/arquivos do mapa §3.1 para um diretório novo.
2. Executar `git init`, criar o commit inicial `feat: importar versão inicial do SGIAA (monolito vX.Y.Z)` e apontar `origin` para o novo repositório.
3. Registrar no README do novo repositório o commit/tag do monorepo que deu origem ao snapshot.

Recomendação: usar §5.1 para backend e banco de código; se o volume do histórico causar problemas no `filter-repo`, usar §5.2 para o frontend/mobile.

---

## 6. Ajustes e validação por repositório

### 6.1 Backend (`sgiaa-api`)

- [ ] Ajustar `SGIAA.sln` e `tests/*.csproj` para os novos caminhos.
- [ ] Remover a cópia duplicada de Dockerfile: manter somente `Dockerfile` na raiz.
- [ ] Ajustar `.dockerignore` (sem referências a `docs`, `tests`, `node_modules`, etc. desnecessárias; manter exclusão de `.env`).
- [ ] Reduzir `docker-compose.yml` para `mysql` + `api`; manter health checks e volume `mysql-data`.
- [ ] Reduzir `render.yaml` para `sgiaa-mysql` + `sgiaa-api`, com `dockerfilePath: ./Dockerfile` e `dockerContext: .`.
- [ ] Remover do `.env.example` variáveis exclusivas de Web e credenciais reais/fracas.
- [ ] Ajustar `.github/workflows/backend.yml`:
  - `dotnet restore`/`build`/`test` na raiz do repositório;
  - publish de `src/SGIAA.Api/SGIAA.Api.csproj`.
- [ ] Ajustar/decidir workflow de deploy (Render ou GHCR/SSH).
- [ ] Copiar `LICENSE.txt`, `.editorconfig`, `global.json`.
- [ ] **Não copiar** `senha.txt`, `.env`, `docs/`, `src/web`, `src/mobile`.

Validação mínima:

```powershell
dotnet restore
dotnet build --configuration Release --no-restore
dotnet test --configuration Release --no-build
dotnet publish src/SGIAA.Api/SGIAA.Api.csproj --configuration Release --no-restore --output artifacts/api /p:UseAppHost=false
docker build -f Dockerfile -t sgiaa-api:local .
```

Critérios de aceite:

- `GET /health` retorna 200 com MySQL disponível.
- `dotnet SGIAA.Api.dll migrate` executa com código 0.
- Imagem Docker sobe com `PORT` padrão (8080) e com `PORT` do Render (10000).

### 6.2 Frontend (`sgiaa-web`)

- [ ] Mover o workspace Angular para a raiz do repositório.
- [ ] Copiar `assets/branding` e ajustar as entradas de assets do `angular.json` (`build` e `test`) para o novo caminho.
- [ ] Manter os Dockerfiles na raiz da solution: `Dockerfile` (local/Compose) e `Dockerfile.render` (Render).
- [ ] Ajustar Dockerfiles: contexto passa a ser a raiz do `sgiaa-web`; remover as cópias de `src/web/sgiaa-web` e `assets/branding` com caminhos do monorepo; referenciar `deploy/docker/nginx.conf` / `nginx.render.conf`.
- [ ] Ajustar `.github/workflows/frontend.yml`: remover `working-directory: src/web/sgiaa-web` e `cache-dependency-path` antigo.
- [ ] Copiar/adaptar `deploy/docker/nginx.conf` e `nginx.render.conf`.
- [ ] Criar `render.yaml` apenas com o serviço `sgiaa-web`, usando `dockerfilePath: ./Dockerfile.render`.
- [ ] Definir `README.md` com comandos de execução, build e variáveis (`API_HOST`, `API_PORT`).
- [ ] Validar se `environment.prod.ts` continua com `apiUrl: '/api/v1'`.
- [ ] Opcional: `docker-compose.yml` para subir somente o Web (proxy para a API via `API_HOST`/`API_PORT`).

Validação mínima:

```powershell
npm ci
npm run lint
npm run build -- --configuration production
npm test -- --watch=false --browsers=ChromeHeadless
docker build -f Dockerfile -t sgiaa-web:local .
docker build -f Dockerfile.render -t sgiaa-web:render .
```

Critérios de aceite:

- Build de produção gera `dist/sgiaa-web/browser`.
- SPA fallback e proxy `/api/` funcionam no container Nginx.
- Assets de branding carregam em `/assets/branding`.

### 6.3 Mobile (`sgiaa-mobile`)

- [ ] Manter `SGIAA.Mobile.sln` na raiz e o projeto em `src/SGIAA.Mobile`.
- [ ] Ajustar o caminho do projeto na solution.
- [ ] Revisar `Resources/` (ícones/splash derivados de `assets/branding`).
- [ ] Tornar a URL da API configurável (MSBuild property/constante por configuração), definindo a URL HTTPS de produção (PT-08).
- [ ] Criar `.github/workflows/mobile.yml` com build para os alvos suportados (ex.: Android no Linux; Windows no Windows runner; iOS/MacCatalyst conforme disponibilidade).
- [ ] Copiar `global.json`, `.gitignore`, `LICENSE.txt`.
- [ ] Definir processo de versionamento (`ApplicationDisplayVersion`/`ApplicationVersion`) e release de artefatos.

Validação mínima:

```powershell
dotnet workload restore src/SGIAA.Mobile/SGIAA.Mobile.csproj
dotnet build SGIAA.Mobile.sln -f net10.0-windows10.0.19041.0
dotnet build src/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Debug
```

Critérios de aceite:

- Solution compila de forma independente, sem referências ao monorepo.
- App autentica e consulta a API na URL configurada.

---

## 7. Configuração entre repositórios

| Ponto | Responsável | Ação |
|---|---|---|
| URL pública da API | `sgiaa-api` + Render | Manter `https://sgiaa-api.onrender.com` ou domínio próprio; registrar em documentação e configuração do Mobile. |
| CORS | `sgiaa-api` | `Cors__Origins__0` = URL pública do `sgiaa-web`. |
| Proxy `/api/` | `sgiaa-web` | `API_HOST=sgiaa-api`, `API_PORT=10000` (ou porta efetiva da API no Render). |
| Rede privada Render | Ambos | Serviços na mesma conta/região; se os repositórios forem implantados em contas diferentes, usar a URL pública HTTPS da API. |
| Contrato da API | `SGIAA` (docs) | Versionar `/api/v1`; registrar mudanças incompatíveis e matriz de compatibilidade Web/Mobile × API. |
| Branding | `SGIAA` (origem) → `sgiaa-web`/`sgiaa-mobile` | Copiar e registrar data/origem; atualização manual sincronizada entre os repositórios. |
| Segredos | Cada repositório/serviço | GitHub Secrets e variáveis Render; nunca versionar. |

---

## 8. Plano de execução (fases)

| Fase | Entregável | Critério de conclusão |
|---|---|---|
| 0. Preparação | Nomes e visibilidade definidos; `SGIAA` etiquetado (`v1.0.0-monolito`); `senha.txt` removido e credenciais rotacionadas; inventário de segredos/variáveis | Decisões registradas; tag criada; credenciais novas configuradas |
| 1. Replicação | Três repositórios criados e populados (§5) | Push inicial em `main` nos três repositórios |
| 2. Reestruturação | Caminhos, solutions, Dockerfiles, workflows e configs ajustados por repositório (§6) | Builds locais passando nos três repositórios |
| 3. CI | Workflows próprios verdes em `push`/`pull_request` | Checks obrigatórios configurados em cada repositório |
| 4. Homologação Render | Serviços `sgiaa-mysql`, `sgiaa-api` e `sgiaa-web` implantados a partir dos novos repositórios; Mobile apontando para a API de homologação | `/health` 200; Web 200; login e `/api/v1` funcionando; app autenticando |
| 5. Cutover | Releases `v1.0.0` dos três repositórios; README do `SGIAA` aponta para os novos repositórios; documentação atualizada | Checklist §9 100% |
| 6. Pós-cutover | `SGIAA` arquivado (ou congelado); monitoramento de drift de branding/contrato; backlog de evolução separado por repositório | Repositório legado sem novos commits de feature; releases independentes |

---

## 9. Checklist de validação final

- [ ] `sgiaa-api`: build, testes e publish passam; Docker build OK; `/health` 200; migrations OK.
- [ ] `sgiaa-web`: `npm ci`, lint, build de produção e testes passam; Docker build OK; proxy `/api/` OK.
- [ ] `sgiaa-mobile`: solution compila para os alvos definidos; app autentica na API configurada.
- [ ] Nenhum repositório novo contém `senha.txt`, `.env` ou credenciais.
- [ ] `LICENSE.txt` (AGPL-3.0) presente nos três repositórios.
- [ ] Workflows de CI independentes e verdes.
- [ ] Render: `sgiaa-api` e `sgiaa-web` implantados a partir dos novos repositórios; CORS correto; rede privada/proxy funcionando.
- [ ] Documentação do repositório `SGIAA` atualizada com links e URLs dos novos repositórios.
- [ ] Repositório `SGIAA` mantido intacto (código, tags, MkDocs/Pages) como versão legada.

---

## 10. Riscos e mitigação

| Risco | Impacto | Mitigação |
|---|---|---|
| Perda de histórico Git | Perda de rastreabilidade | Preferir §5.1 (`git filter-repo`); registrar snapshot/tag de origem. |
| Segredos replicados ou expostos | Incidente de segurança | Não copiar `senha.txt`/`.env`; rotacionar credenciais; ativar secret scanning nos novos repositórios e revisar histórico legado. |
| Divergência de branding entre Web e Mobile | Identidade visual inconsistente | Definir `assets/branding` do legado como origem; checklist de atualização nos dois repositórios. |
| Dessincronização de contrato API × Web × Mobile | Quebra de cliente | Versionamento `/api/v1`, changelog e matriz de compatibilidade; testes de contrato no backend. |
| URLs/CORS/rede privada no Render | Web sem acesso à API | Configurar `Cors__Origins__0`, `API_HOST`/`API_PORT`; validar mesma conta/região; plano B via URL pública HTTPS. |
| `deploy.yml` único (GHCR + SSH) publicar ambos os artefatos | Deploy quebrado após split | Dividir o workflow por repositório ou migrar para deploy Render por repositório; manter legado intacto. |
| Links da documentação quebrados | Perda de referência | Atualizar links para os novos repositórios; manter docs/MkDocs no legado e adicionar redirecionamentos. |
| Duplicidade de Dockerfile | Divergência de build | Em cada novo repositório, manter os Dockerfiles somente na raiz da solution (`Dockerfile` / `Dockerfile.render`); no legado, não alterar. |
| Dependência de workloads MAUI no CI | Build lento/falha | Workflows separados por SO/alvo; validar `dotnet workload restore`; manter build de plataforma única quando possível. |
| Repositório legado receber commits acidentais | Divergência de código | Arquivar no GitHub após cutover ou proteger `main`; aviso no README. |

---

## 11. Rollback

- **Antes do cutover:** basta descartar os novos repositórios; o monorepo `SGIAA` permanece funcional e implantável.
- **Após o cutover:** os serviços Render dos novos repositórios podem ser revertidos para o deploy baseado no `SGIAA` (tag `v1.0.0-monolito`), mantendo as variáveis de ambiente e o banco MySQL existente. Não há alteração de schema prevista nesta etapa.
- **Mobile:** distribuições anteriores continuam funcionando enquanto a API mantiver `/api/v1` retrocompatível.

---

## 12. Decisões abertas

1. Nomes definitivos e visibilidade dos repositórios (`sgiaa-api`/`sgiaa-backend`, `sgiaa-web`/`sgiaa-frontend`, `sgiaa-mobile`; público x privado).
2. Preservar histórico (`filter-repo`) ou replicar por snapshot.
3. Repositório `SGIAA`: arquivar (somente leitura) após o cutover ou manter ativo para documentação/MkDocs.
4. Documentação: permanece no `SGIAA` ou será separada em `sgiaa-docs` em uma etapa futura.
5. Deploy: adotar apenas Render por repositório ou manter também GHCR + SSH.
6. Mobile: URL pública da API e alvos/plataformas de distribuição (PT-08).
7. Fonte canônica do branding compartilhado (legado `assets/branding` ou novo repositório de assets).
8. Tratamento do `senha.txt` no histórico do repositório legado (remover com reescrita de histórico ou apenas remover do HEAD e rotacionar).
