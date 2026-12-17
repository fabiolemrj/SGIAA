# Implantação manual no Render — Docker por projeto

**Versão:** 1.0
**Data:** 2026-12-17
**Status:** Configuração implementada; criação dos serviços depende de acesso ao painel do Render.
**Relacionado:** [`docs/deployment/render.md`](./render.md) (alternativa via Blueprint `render.yaml`), [`docs/deployment/implantacao.md`](./implantacao.md) e ADR-001.

Este plano descreve a configuração Docker de cada projeto do SGIAA e o passo a passo para implantá-los **manualmente** no Render, criando cada serviço no painel a partir do repositório GitHub (`fabiolemrj/SGIAA`, branch `main`) com runtime **Docker** e o Dockerfile indicado. Não é necessário aplicar o Blueprint `render.yaml`; ele permanece como alternativa de infraestrutura como código.

---

## 1. Princípios adotados

- Cada serviço é criado manualmente em **Render Dashboard → New → Web Service / Private Service**.
- Origem do build: **Git Provider** (repositório `fabiolemrj/SGIAA`), **Language: Docker**, **Root Directory** vazio (raiz do repositório) e **Dockerfile Path** específico de cada projeto.
- Os containers escutam na porta definida pela variável `PORT` do Render (padrão do Render: `10000`) e usam `8080` como padrão quando `PORT` não é informada (execução local/Docker Compose).
- O proxy do Web usa `API_HOST` e `API_PORT` (padrão `sgiaa-api` e `10000`) para alcançar a API pela rede privada do Render.
- Nenhum segredo é versionado; credenciais são variáveis de ambiente configuradas no painel.
- O app Mobile `.NET MAUI` **não** é containerizado nem implantado no Render: é um aplicativo nativo que consome a URL pública da API.

---

## 2. Mapa de projetos e serviços Render

| Projeto | Caminho no repositório | Serviço Render | Tipo | Dockerfile | Porta | Health check |
|---|---|---|---|---|---|---|
| API (.NET 10) | `src/backend/SGIAA.Api` (+ Domain, Application, Infrastructure) | `sgiaa-api` | Web Service | `deploy/docker/backend.Dockerfile` | `${PORT}` (Render: `10000`; local: `8080`) | `/health` |
| Web (Angular 20) | `src/web/sgiaa-web` | `sgiaa-web` | Web Service | `deploy/docker/frontend.render.Dockerfile` | `${PORT}` (Render: `10000`; local: `8080`) | `/` |
| Banco (MySQL 8.4) | imagem oficial encapsulada em `deploy/docker/mysql.Dockerfile` | `sgiaa-mysql` | Private Service | `deploy/docker/mysql.Dockerfile` | `3306` (somente rede privada) | `mysqladmin ping` (opcional) |
| Mobile (.NET MAUI) | `src/mobile/SGIAA.Mobile` | — | Não implantado no Render | — | — | — |

```text
Navegador/Mobile ──HTTPS──▶ sgiaa-web (Nginx :$PORT)
                              ├── arquivos estáticos do Angular (/)
                              └── /api/* e /health ──HTTP privado──▶ sgiaa-api:$API_PORT
                                                                        └──▶ sgiaa-mysql:3306
App .NET MAUI ────HTTPS───▶ https://sgiaa-api.onrender.com
```

---

## 3. Configuração Docker por projeto

### 3.1 API — `deploy/docker/backend.Dockerfile`

- **Build multi-stage:** `mcr.microsoft.com/dotnet/sdk:10.0` restaura e publica `SGIAA.Api` em Release; runtime `mcr.microsoft.com/dotnet/aspnet:10.0`.
- **Usuário:** `app` (não-root).
- **Porta:** `deploy/docker/backend-entrypoint.sh` inicia `dotnet SGIAA.Api.dll --urls http://+:${PORT:-8080}` quando não há argumentos. Quando há argumentos (ex.: comando de pré-deploy ou one-off job), o script executa exatamente os argumentos recebidos:
  - `dotnet SGIAA.Api.dll migrate` → aplica migrations e encerra.
  - `dotnet SGIAA.Api.dll migrate --seed` → aplica migrations e executa o seed.
- **Health check do container:** `curl -fsS http://localhost:${PORT:-8080}/health`.
- **Arquivos:** `deploy/docker/backend.Dockerfile`, `deploy/docker/backend-entrypoint.sh` (cópia espelhada em `backend.Dockerfile` na raiz).
- **Build local de validação:**

```powershell
docker build -f deploy/docker/backend.Dockerfile -t sgiaa-api:render .
```

### 3.2 Web — `deploy/docker/frontend.render.Dockerfile`

- **Build multi-stage:** `node:24-alpine` executa `npm ci` e `npm run build` do Angular; runtime `nginxinc/nginx-unprivileged:1.27-alpine`.
- **Configuração do Nginx:** `deploy/docker/nginx.render.conf` é um **template** copiado para `/etc/nginx/templates/default.conf.template` e processado pelo entrypoint da imagem Nginx (`envsubst`), gerando `/etc/nginx/conf.d/default.conf`.
- **Variáveis do template:**

| Variável | Padrão no Dockerfile | Uso |
|---|---|---|
| `PORT` | `8080` (Render injeta `10000`) | Porta em que o Nginx escuta (`listen ${PORT};`). |
| `API_HOST` | `sgiaa-api` | Host privado da API no Render. |
| `API_PORT` | `10000` | Porta privada da API (deve ser igual à `PORT` efetiva da API). |

- **Comportamento:** serve o SPA com fallback para `index.html`, `Cache-Control: no-cache` no `index.html`, e encaminha `/api/` e `/health` para `http://${API_HOST}:${API_PORT}`.
- **Arquivos:** `deploy/docker/frontend.render.Dockerfile`, `deploy/docker/nginx.render.conf` (cópia espelhada em `frontend.render.Dockerfile` na raiz).
- **Build local de validação:**

```powershell
docker build -f deploy/docker/frontend.render.Dockerfile -t sgiaa-web:render .
```

> O `ng build` de produção usa `environment.prod.ts` com `apiUrl: '/api/v1'`, portanto o Web funciona no Render sem alteração no Angular, desde que o proxy do Nginx alcance a API.

### 3.3 Banco — `deploy/docker/mysql.Dockerfile`

- **Imagem:** `mysql:8.4` (LTS), oficial e suportada (ADR-001).
- **Finalidade do Dockerfile:** permitir a criação do Private Service pelo fluxo **Git Provider + Dockerfile** do Render, sem lógica de build adicional.
- **Porta:** `3306`, acessível somente pela rede privada do Render.
- **Persistência:** disco do Render montado em `/var/lib/mysql` (fora da camada efêmera do container).
- **Configuração:** variáveis `MYSQL_DATABASE`, `MYSQL_USER`, `MYSQL_PASSWORD` e `MYSQL_ROOT_PASSWORD`.
- **Build local de validação:**

```powershell
docker build -f deploy/docker/mysql.Dockerfile -t sgiaa-mysql:render .
```

> Alternativa: criar o Private Service com **Existing Image** `docker.io/library/mysql:8.4`, sem passar pelo build do repositório. O resultado em execução é o mesmo.

### 3.4 Mobile — `src/mobile/SGIAA.Mobile`

- **Sem Docker:** aplicativo nativo `.NET MAUI` compilado para Android/Windows/iOS/MacCatalyst.
- Não é implantado no Render; a distribuição depende da decisão **PT-08**.
- Consome a API pela URL pública HTTPS do serviço `sgiaa-api` (ex.: `https://sgiaa-api.onrender.com`), configurada em `src/mobile/SGIAA.Mobile/Services/ApiConfig.cs`.

---

## 4. Passo a passo de criação manual no Render

Pré-requisitos:
- Conta no Render com o repositório GitHub `fabiolemrj/SGIAA` conectado.
- Todos os serviços criados na **mesma região** (sugestão: `ohio`) para comunicação pela rede privada.
- Branch `main` (ou a branch de implantação escolhida).
- Planos confirmados no catálogo vigente do Render antes de aplicar.

### 4.1 Criar o banco (`sgiaa-mysql`) — primeiro

Render Dashboard → **New → Private Service** → **Git Provider** → repositório `fabiolemrj/SGIAA`.

| Campo | Valor |
|---|---|
| Name | `sgiaa-mysql` |
| Region | `ohio` (mesma dos demais) |
| Branch | `main` |
| Language | `Docker` |
| Root Directory | vazio |
| Dockerfile Path | `./deploy/docker/mysql.Dockerfile` |
| Docker Command | vazio (usa o `CMD` da imagem MySQL) |
| Plan | `1c-2g` (ou equivalente vigente) |
| Persistent Disk → Name | `mysql-data` |
| Persistent Disk → Mount Path | `/var/lib/mysql` |
| Persistent Disk → Size | `10 GB` (ajustar conforme retenção/PT-07) |

Variáveis de ambiente:

| Variável | Valor |
|---|---|
| `MYSQL_DATABASE` | `sgiaa` |
| `MYSQL_USER` | `sgiaa_app` |
| `MYSQL_PASSWORD` | senha forte (segredo) |
| `MYSQL_ROOT_PASSWORD` | senha forte diferente (segredo) |

> Não defina `PORT` no MySQL. O Private Service não recebe URL pública; o hostname interno é `sgiaa-mysql` na porta `3306`.

### 4.2 Criar a API (`sgiaa-api`)

Render Dashboard → **New → Web Service** → **Git Provider** → repositório `fabiolemrj/SGIAA`.

| Campo | Valor |
|---|---|
| Name | `sgiaa-api` |
| Region | `ohio` (mesma dos demais) |
| Branch | `main` |
| Language | `Docker` |
| Root Directory | vazio |
| Dockerfile Path | `./deploy/docker/backend.Dockerfile` |
| Docker Command | vazio (o entrypoint usa `PORT` do Render) |
| Health Check Path | `/health` |
| Pre-Deploy Command | `dotnet SGIAA.Api.dll migrate` |
| Plan | `1c-2g` (ou equivalente vigente) |

Variáveis de ambiente:

| Variável | Valor | Observação |
|---|---|---|
| `ASPNETCORE_ENVIRONMENT` | `Production` | Desativa Swagger, migrations automáticas e seed no startup. |
| `ASPNETCORE_FORWARDEDHEADERS_ENABLED` | `true` | Reconhece o proxy TLS do Render. |
| `ConnectionStrings__SgiaaDb` | `Server=sgiaa-mysql;Port=3306;Database=sgiaa;User=sgiaa_app;Password=<MYSQL_PASSWORD>;` | Segredo; a senha deve ser idêntica à `MYSQL_PASSWORD`. Validar `SslMode` em homologação. |
| `Jwt__Issuer` | `SGIAA` | |
| `Jwt__Audience` | `SGIAA` | |
| `Jwt__SigningKey` | chave forte (segredo) | Diferente de qualquer valor de `.env`/`.env.example`. |
| `Jwt__AccessTokenMinutes` | `60` | |
| `Jwt__RefreshTokenDays` | `14` | |
| `Cors__Origins__0` | `https://sgiaa-web.onrender.com` | Ajustar para o domínio final do Web. |
| `Seed__AdminEmail` | e-mail do admin inicial | Segredo; usado apenas no one-off job de bootstrap. |
| `Seed__AdminPassword` | senha forte (segredo) | Usado apenas no one-off job de bootstrap. |
| `Sistema__DireitosAutorais__Titular` | `Fabio Leite` | |
| `Sistema__DireitosAutorais__Ano` | `2026` | |
| `Sistema__RepositorioUrl` | `https://github.com/fabiolemrj/SGIAA` | Ajustar se o repositório mudar. |

Opcional (quando o envio de e-mail for habilitado — PT-09): `SMTP__Host`, `SMTP__Port`, `SMTP__User`, `SMTP__Password`, `SMTP__From`, `SMTP__EnableSsl`, `SMTP__TimeoutSeconds`.

> **Porta:** não é necessário definir `PORT`. O Render injeta `PORT=10000`; o entrypoint escuta nessa porta e o health check usa a mesma variável. Se alterar `PORT` da API (ex.: `8080`), configure `API_PORT` no serviço Web com o mesmo valor.

### 4.3 Criar o Web (`sgiaa-web`)

Render Dashboard → **New → Web Service** → **Git Provider** → repositório `fabiolemrj/SGIAA`.

| Campo | Valor |
|---|---|
| Name | `sgiaa-web` |
| Region | `ohio` (mesma dos demais) |
| Branch | `main` |
| Language | `Docker` |
| Root Directory | vazio |
| Dockerfile Path | `./deploy/docker/frontend.render.Dockerfile` |
| Docker Command | vazio |
| Health Check Path | `/` |
| Plan | `0.5c-512mb` (ou equivalente vigente) |

Variáveis de ambiente:

| Variável | Valor | Observação |
|---|---|---|
| `API_HOST` | `sgiaa-api` | Já é o padrão do Dockerfile; definir apenas se o serviço da API tiver outro nome. |
| `API_PORT` | `10000` | Já é o padrão do Dockerfile; definir apenas se `PORT` da API for diferente de `10000`. |

> Não é necessário definir `PORT` no Web; o Render injeta `PORT=10000` e o Nginx escuta nessa porta.

### 4.4 Bootstrap do administrador e migrations

- **Migrations a cada deploy:** o **Pre-Deploy Command** `dotnet SGIAA.Api.dll migrate` do `sgiaa-api` executa antes de subir a nova versão. O exit code deve ser `0`; em caso de falha, o deploy é interrompido.
- **Primeiro administrador/perfis (uma vez):** no painel do `sgiaa-api`, use **Jobs → One-off Job** (ou o Shell do serviço, quando disponível no plano) com o comando:

```text
dotnet SGIAA.Api.dll migrate --seed
```

O job reutiliza a imagem e as variáveis do serviço (`Seed__AdminEmail`, `Seed__AdminPassword` e opcionalmente `Seed__AdditionalUsers__*`). O seed é idempotente.

---

## 5. Implantação manual e atualizações

- Para desativar deploys automáticos: **Service → Settings → Build & Deploy → Auto-Deploy → No**. A partir daí, cada publicação é disparada manualmente.
- Fluxo de atualização:
  1. `git push` na branch configurada.
  2. No Render, abrir o serviço → **Manual Deploy → Deploy latest commit** (ou **Clear build cache & deploy** quando necessário).
  3. Acompanhar o **Logs**; na API o pre-deploy executa as migrations antes de ativar a nova instância.
- Em alteração de esquema, atualizar primeiro a API (pre-deploy aplica migrations) e depois o Web.
- O MySQL não precisa ser reconstruído a cada deploy; evite disparos manuais desnecessários para não reiniciar o banco.
- **Rollback:** usar o histórico de deploys do Render para API/Web. Migrations não têm rollback automático; restaurar backup do MySQL quando necessário.

---

## 6. Validação e checklist pós-implantação

Validação local antes de criar os serviços:

```powershell
docker build -f deploy/docker/backend.Dockerfile -t sgiaa-api:render .
docker build -f deploy/docker/frontend.render.Dockerfile -t sgiaa-web:render .
docker build -f deploy/docker/mysql.Dockerfile -t sgiaa-mysql:render .
docker compose config -q
docker compose up --build -d
```

No Render, após os três serviços estarem ativos:

- [ ] `https://sgiaa-api.onrender.com/health` retorna `200` com status saudável.
- [ ] Logs da API mostram escuta na porta injetada pelo Render (`10000` por padrão) e pre-deploy `migrate` com código `0`.
- [ ] `sgiaa-mysql` é Private Service (sem URL pública), com disco `mysql-data` montado em `/var/lib/mysql`.
- [ ] Dados persistem após restart do `sgiaa-mysql`.
- [ ] `https://sgiaa-web.onrender.com/` abre o Angular e rota profunda (ex.: `/agenda`) funciona (fallback do SPA).
- [ ] `/api/v1/*` pelo domínio do Web atinge a API pelo proxy Nginx; login funciona.
- [ ] CORS restrito à origem do Web.
- [ ] Admin do bootstrap autentica; perfis/permissões presentes.
- [ ] Sem loop de redirecionamento HTTPS atrás do proxy do Render.
- [ ] Backup lógico (`mysqldump`) gerado e restauração testada em ambiente isolado.
- [ ] E-mail enviado/registrado corretamente se SMTP estiver configurado.
- [ ] Assets (`/assets/branding`) carregando.
- [ ] Mobile configurado com a URL pública HTTPS da API (PT-08).

---

## 7. Riscos e observações

- **Resolução de DNS:** o Nginx resolve `sgiaa-api` na inicialização. Criar a API antes do Web e manter os dois na mesma região. Se a API estiver indisponível no start do Web, reiniciar/redeployar o Web após a API ficar saudável.
- **`API_PORT` divergente:** se a API usar `PORT` diferente de `10000`, o Web deve receber `API_PORT` igual para o proxy funcionar.
- **Cold start/planos:** planos menores podem suspender instâncias; validar comportamento de cold start do Nginx/API.
- **`SslMode` do MySQL:** validar o modo suportado pelo provedor Oracle/MySQL em homologação.
- **Segredos:** nunca versionar; configurar apenas no painel do Render.
- **Backups:** snapshots do disco não substituem backup lógico consistente; manter backup externo ao Render.
- **Pendências:** PT-07 (retenção de auditoria/dados pessoais), PT-08 (distribuição MAUI e URL da API), PT-09 (SMTP).
- **Blueprint:** o `render.yaml` continua disponível como alternativa; ambos os caminhos usam a mesma configuração de porta (`PORT` do Render) e o mesmo `API_PORT` padrão (`10000`).

---

## 8. Referências

- [`docs/deployment/render.md`](./render.md) — plano de implantação via Blueprint (`render.yaml`).
- [`docs/deployment/implantacao.md`](./implantacao.md) — ambientes, variáveis, backup e deploy atual (GHCR/SSH).
- ADR-001 — matriz de versões (MySQL 8.4 LTS, .NET 10, Node 24).
- `deploy/docker/backend.Dockerfile`, `deploy/docker/backend-entrypoint.sh`, `deploy/docker/frontend.render.Dockerfile`, `deploy/docker/nginx.render.conf`, `deploy/docker/mysql.Dockerfile`.
- Render Docs: Web Services (Port Binding), Docker, Private Services, Persistent Disks, Pre-Deploy Command, One-Off Jobs.
