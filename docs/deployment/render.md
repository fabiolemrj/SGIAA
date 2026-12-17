# Plano de implantação personalizada — Render

**Versão:** 0.3 (implementado)
**Data:** 2026-12-17
**Base:** kit de implantação Render fornecido (Angular + .NET Web API + MySQL) + padrão atual do SGIAA (`docs/deployment/implantacao.md`, ADR-001, `deploy/docker/*`, `.env.example`).

Este plano define o deploy do SGIAA no **Render** usando Blueprint (`render.yaml`). Para criar os serviços **manualmente** no painel do Render (sem Blueprint), consulte [`docs/deployment/render-manual.md`](./render-manual.md). Os dois caminhos compartilham os mesmos Dockerfiles e o mesmo comportamento de porta (`PORT` do Render, padrão `10000`; `8080` quando `PORT` não é definida).

---

## 1. Princípio: reutilizar x criar

### 1.1 Reaproveitado sem alteração

| Item existente | Como é usado no Render |
|---|---|
| `Dockerfile` (raiz) / `deploy/docker/backend.Dockerfile` | O `sgiaa-api` usa a cópia na raiz (`dockerfilePath: ./Dockerfile`), pois o Render busca o Dockerfile na raiz do repositório. Compila os 4 projetos, publica `SGIAA.Api`, roda como não-root, escuta na porta de `PORT` (padrão local `8080`) e tem health check em `/health`. |
| `deploy/docker/frontend.Dockerfile` (etapa de build) | A mesma receita (Node 24 + Angular 20 + Nginx unprivileged) serve de base para o Dockerfile Render do Web — muda a cópia do `nginx.conf` para o template Render. |
| `deploy/docker/nginx.conf` (estrutura) | Mantida a lógica: proxy `/api/` para a API na mesma rede, `/health` encaminhado, SPA fallback e `no-cache` no `index.html`. |
| `environment.prod.ts` (`apiUrl: '/api/v1'`) | Já é relativo; funciona com o proxy do Nginx no Render sem alteração no Angular. |
| Nomes de variáveis | Mantidos `ConnectionStrings__SgiaaDb`, `Jwt__*`, `Cors__Origins__0`, `SMTP__*`, `Sistema__*`, `MYSQL_*` — **não** adotar `ConnectionStrings__DefaultConnection` do kit. |
| Imagem oficial `mysql:8.4` | Mesma imagem do `docker-compose.yml`; no Render o serviço privado usa `runtime: image` com `docker.io/library/mysql:8.4`. `deploy/docker/mysql.Dockerfile` existe apenas para o caminho manual via Dockerfile. |
| `GET /health` | Já existe e testa a conexão com o MySQL; usado como `healthCheckPath` da API. |
| `.dockerignore` | Reutilizado como está (já exclui `.env`, `docs`, `tests`, `bin`, `obj`, `node_modules`, `dist`). |
| `.github/workflows/deploy.yml` (GHCR + SSH) | Permanece intacto como opção/legado; o Render entra como deploy adicional via Blueprint. |
| `docker-compose.yml` e desenvolvimento local | Sem alteração. |

### 1.2 Criado/ajustado para o Render (já implementado)

| Arquivo | Situação | Motivo |
|---|---|---|
| `render.yaml` (raiz) | Criado/ajustado | Blueprint do Render; usa `PORT` padrão do Render (`10000`) em API e Web. |
| `deploy/docker/nginx.render.conf` | Criado/ajustado | Template Nginx com `listen ${PORT}` e proxy para `http://${API_HOST}:${API_PORT}` (padrões `sgiaa-api:10000`). No Compose, `nginx.conf` continua específico (`resolver 127.0.0.11` e upstream `api:8080`). |
| `deploy/docker/frontend.render.Dockerfile` | Criado/ajustado | Espelha o `frontend.Dockerfile`, copiando `nginx.render.conf` como template em `/etc/nginx/templates/` e definindo `PORT`, `API_HOST` e `API_PORT`. |
| `deploy/docker/backend-entrypoint.sh` + `deploy/docker/backend.Dockerfile` + `Dockerfile` (raiz) | Ajustado | Entrypoint escuta em `PORT` (padrão `8080`) e repassa argumentos para comandos como `migrate`; health check acompanha `PORT`. O `Dockerfile` da raiz é uma cópia espelhada do backend. |
| `deploy/docker/mysql.Dockerfile` | Criado | Encapsula `mysql:8.4` para permitir a criação manual do Private Service via Git Provider + Dockerfile. |
| `docs/deployment/render-manual.md` | Criado | Plano e passo a passo de implantação manual por serviço no painel do Render. |
| `src/backend/SGIAA.Api/Program.cs` | Ajustado (somente adição) | Novo comando operacional `dotnet SGIAA.Api.dll migrate [--seed]` para migration controlada e bootstrap do admin, sem alterar o comportamento de startup existente. |

---

## 2. Arquitetura no Render

| Serviço Render | Type | Runtime / origem | Porta / exposição | Função |
|---|---|---|---|---|
| `sgiaa-mysql` | `pserv` | `runtime: image` → `docker.io/library/mysql:8.4` | 3306 somente rede privada | Banco com disco persistente em `/var/lib/mysql` |
| `sgiaa-api` | `web` | `runtime: docker` → `Dockerfile` (raiz) | `${PORT}` (Render: `10000`; HTTPS público + rede privada) | API .NET 10, consumida pelo Nginx e pelo MAUI |
| `sgiaa-web` | `web` | `runtime: docker` → `deploy/docker/frontend.render.Dockerfile` | `${PORT}` (Render: `10000`; HTTPS público) | Angular + Nginx com proxy `/api/` → `sgiaa-api:${API_PORT}` |

```text
Navegador/Mobile ──HTTPS──► sgiaa-web (Nginx :$PORT)
                              ├── arquivos estáticos do Angular (/)
                              └── /api/* ──HTTP privado──► sgiaa-api:$API_PORT ──► sgiaa-mysql:3306
App .NET MAUI ───────────HTTPS────────────────────────► https://sgiaa-api.onrender.com
```

Decisões:
- Os três serviços ficam na **mesma região** (proposta: `ohio`; ajustar antes de criar).
- MySQL em **instância única** com disco persistente; não escalar horizontalmente.
- O Render termina TLS e encaminha HTTP; a API reconhece o proxy com `ASPNETCORE_FORWARDEDHEADERS_ENABLED=true` (variável de ambiente, sem mudar código).
- O MAUI usará a URL HTTPS pública da API (`https://sgiaa-api.onrender.com`), que deverá ser configurada no app quando a distribuição for definida (PT-08).

---

## 3. Blueprint proposto (`render.yaml`)

```yaml
services:
  - type: pserv
    name: sgiaa-mysql
    runtime: image
    image:
      url: docker.io/library/mysql:8.4
    region: ohio
    plan: 1c-2g
    envVars:
      - key: MYSQL_DATABASE
        value: sgiaa
      - key: MYSQL_USER
        value: sgiaa_app
      - key: MYSQL_PASSWORD
        sync: false
      - key: MYSQL_ROOT_PASSWORD
        sync: false
    disk:
      name: mysql-data
      mountPath: /var/lib/mysql
      sizeGB: 10

  - type: web
    name: sgiaa-api
    runtime: docker
    region: ohio
    plan: 1c-2g
    dockerfilePath: ./Dockerfile
    dockerContext: .
    healthCheckPath: /health
    preDeployCommand: dotnet SGIAA.Api.dll migrate
    envVars:
      - key: ASPNETCORE_ENVIRONMENT
        value: Production
      - key: ASPNETCORE_FORWARDEDHEADERS_ENABLED
        value: "true"
      - key: ConnectionStrings__SgiaaDb
        sync: false
      - key: Jwt__Issuer
        value: SGIAA
      - key: Jwt__Audience
        value: SGIAA
      - key: Jwt__SigningKey
        sync: false
      - key: Jwt__AccessTokenMinutes
        value: "60"
      - key: Jwt__RefreshTokenDays
        value: "14"
      - key: Cors__Origins__0
        value: https://sgiaa-web.onrender.com
      - key: Seed__AdminEmail
        sync: false
      - key: Seed__AdminPassword
        sync: false
      - key: Sistema__DireitosAutorais__Titular
        value: Fabio Leite
      - key: Sistema__DireitosAutorais__Ano
        value: "2026"
      - key: Sistema__RepositorioUrl
        value: https://github.com/fabiolemrj/SGIAA

  - type: web
    name: sgiaa-web
    runtime: docker
    region: ohio
    plan: 0.5c-512mb
    dockerfilePath: ./deploy/docker/frontend.render.Dockerfile
    dockerContext: .
    healthCheckPath: /
```

Observações:
- **API:** o `Dockerfile` (raiz) é cópia de `deploy/docker/backend.Dockerfile` e usa `deploy/docker/backend-entrypoint.sh`, que escuta em `http://+:${PORT:-8080}`; o `HEALTHCHECK` usa `localhost:${PORT:-8080}/health`. Sem `PORT` explícita no Blueprint, vale o padrão do Render (`10000`). `USER app` e `EXPOSE 8080` permanecem.
- **Web:** o Dockerfile Render processa `nginx.render.conf` como template; `listen ${PORT}` (Render: `10000`) e o proxy aponta para `http://${API_HOST}:${API_PORT}` (padrões `sgiaa-api:10000`).
- **MySQL:** imagem oficial 8.4 (ADR-001) sem Dockerfile próprio; credenciais apenas como segredos (`sync: false`). O Render não publica porta de `pserv`.
- **Planos:** `1c-2g`/`0.5c-512mb` como ponto de partida; confirmar os planos vigentes no catálogo do Render antes de aplicar.
- **CORS:** ajustar `Cors__Origins__0` para o domínio final do Web; evitar depender do fallback `AllowAnyOrigin`.
- **SMTP:** opcional; adicionar `SMTP__Host`, `SMTP__Port`, `SMTP__User`, `SMTP__Password`, `SMTP__From`, `SMTP__EnableSsl`, `SMTP__TimeoutSeconds` no painel quando o e-mail for habilitado (secrets `sync: false`).
- `Sistema__RepositorioUrl`: ajustar se o código-fonte for publicado em outro endereço (AGPL).
- `autoDeployTrigger` padrão do Render (`commit`) — não afeta o workflow atual de GHCR/SSH.

---

## 4. Arquivos novos — conteúdo proposto

### 4.1 `deploy/docker/nginx.render.conf`

Mesma estrutura do `deploy/docker/nginx.conf`, com apenas o que depende do Render:

```nginx
server {
    listen ${PORT};
    server_name _;

    root /usr/share/nginx/html;
    index index.html;

    location /api/ {
        proxy_pass http://${API_HOST}:${API_PORT};
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location = /health {
        proxy_pass http://${API_HOST}:${API_PORT}/health;
    }

    location = /index.html {
        add_header Cache-Control "no-cache";
    }

    location / {
        try_files $uri $uri/ /index.html;
    }
}
```

Diferenças em relação ao `nginx.conf` atual: **removido** o `resolver 127.0.0.11` (DNS do Docker Compose), a porta e o upstream passam a vir de variáveis (`PORT`, `API_HOST`, `API_PORT`, com padrões `8080`, `sgiaa-api`, `10000`) e o arquivo é processado como template Nginx (`envsubst`). O restante permanece igual.

> Nota: o Nginx resolve `sgiaa-api` na inicialização. Os serviços precisam estar na mesma região/rede privada do Render; validar o comportamento com a API em cold start.

### 4.2 `deploy/docker/frontend.render.Dockerfile`

Espelha o `frontend.Dockerfile` atual:

```dockerfile
FROM node:24-alpine AS build
WORKDIR /src

COPY src/web/sgiaa-web/package.json src/web/sgiaa-web/package-lock.json ./src/web/sgiaa-web/
RUN npm ci --prefix ./src/web/sgiaa-web

COPY assets/branding ./assets/branding
COPY src/web/sgiaa-web ./src/web/sgiaa-web
WORKDIR /src/src/web/sgiaa-web
RUN npm run build

FROM nginxinc/nginx-unprivileged:1.27-alpine AS runtime
ENV PORT=8080 \
    API_HOST=sgiaa-api \
    API_PORT=10000

COPY --from=build /src/src/web/sgiaa-web/dist/sgiaa-web/browser /usr/share/nginx/html
COPY deploy/docker/nginx.render.conf /etc/nginx/templates/default.conf.template

EXPOSE 8080
```

**O que não muda:** `frontend.Dockerfile`, `nginx.conf`, `deploy/docker/backend.Dockerfile`, `docker-compose.yml` e `.github/workflows/*` permanecem como estão. `backend.Dockerfile` ganhou o entrypoint para respeitar `PORT` (compatível com Compose/CI) e sua cópia `Dockerfile` na raiz é usada pelo Render, Compose e workflow `deploy.yml`.

---

## 5. Variáveis e segredos

### 5.1 Segredos (`sync: false` no Blueprint)

| Variável | Serviço | Valor / observação |
|---|---|---|
| `MYSQL_PASSWORD` | `sgiaa-mysql` | Senha forte do usuário `sgiaa_app`. |
| `MYSQL_ROOT_PASSWORD` | `sgiaa-mysql` | Senha forte do root; não usada pela API. |
| `ConnectionStrings__SgiaaDb` | `sgiaa-api` | `Server=sgiaa-mysql;Port=3306;Database=sgiaa;User=sgiaa_app;Password=<MYSQL_PASSWORD>;` — a senha deve ser idêntica a `MYSQL_PASSWORD`. Validar `SslMode` suportado pelo provedor Oracle/MySQL em homologação. |
| `Jwt__SigningKey` | `sgiaa-api` | Chave forte, diferente de qualquer valor de `.env.example`/`.env` local. |
| `Seed__AdminEmail` / `Seed__AdminPassword` | `sgiaa-api` | Usados apenas pelo one-off job `migrate --seed` (bootstrap do primeiro admin). |
| `SMTP__*` | `sgiaa-api` | Opcionais; configurar no painel quando habilitado. |

### 5.2 Observações de segurança

- Nunca versionar segredos; `render.yaml` usa `sync: false`.
- A senha do banco na connection string deve coincidir com `MYSQL_PASSWORD`.
- `ASPNETCORE_ENVIRONMENT=Production` desativa Swagger, migrations automáticas e seed — comportamento já existente no código.
- Logs da aplicação vão para o stdout/stderr capturados pelo Render; a API já evita expor segredos.

---

## 6. Migrations e bootstrap do admin (implementado)

O `Program.cs` mantém o comportamento existente (em `Development` continua aplicando migrations e seed no startup) e ganhou um **comando operacional** executado pelo mesmo binário/imagem da API:

```text
dotnet SGIAA.Api.dll migrate          # aplica migrations pendentes e encerra
dotnet SGIAA.Api.dll migrate --seed   # aplica migrations + executa DatabaseSeeder
```

Uso no Render:
- **Migrations a cada deploy:** `preDeployCommand: dotnet SGIAA.Api.dll migrate` no `sgiaa-api` (executa antes de subir a nova versão, com as variáveis do serviço, sem iniciar o servidor web).
- **Bootstrap do primeiro admin/perfis (uma vez):** criar um **one-off job** no Render (Dashboard → serviço `sgiaa-api` → One-Off Jobs, ou API de jobs) com o comando `dotnet SGIAA.Api.dll migrate --seed`. O job reutiliza a imagem e as variáveis do serviço, incluindo `Seed__AdminEmail` e `Seed__AdminPassword` (configurados como segredos `sync: false` no Blueprint).
- O seed é idempotente (usa os mesmos `Seed__AdminEmail`/`Seed__AdminPassword` e `Seed__AdditionalUsers` documentados em `.env.example`).
- Alternativa manual pelo Render Shell/equivalentemente via one-off job com o mesmo comando.

Validação local já realizada: `dotnet SGIAA.Api.dll migrate` executado com `ASPNETCORE_ENVIRONMENT=Production` contra MySQL local retornou código 0 ("No migrations were applied. The database is already up to date.").

---

## 7. Backups, operação e riscos

- **Backup lógico:** `mysqldump` periódico com destino **externo** ao Render (snapshots de disco não substituem backup consistente); o Render Cron Job pode executar e enviar para storage fora da plataforma. Testar restauração.
- **Indisponibilidade:** restart/deploy do MySQL gera indisponibilidade temporária; `/health` da API fica `unhealthy` sem banco.
- **Disco:** 10 GB iniciais; monitorar crescimento (retenção de auditoria/etc. = PT-07).
- **Escala:** não escalar MySQL horizontalmente com disco.
- **Rollback:** usar rollback de deploy do Render para API/Web; migrations não têm rollback automático — restaurar backup quando necessário.
- **DNS privado/ordem:** validar se o Nginx inicia/resolve `sgiaa-api` mesmo com a API subindo depois; contingência: não usar DNS do Compose (`127.0.0.11`) e, se necessário, apontar upstream para a URL pública HTTPS da API.
- **`UseHttpsRedirection` atrás do proxy:** validar em homologação com `ASPNETCORE_FORWARDEDHEADERS_ENABLED=true` (sem loop de redirecionamento).
- **Planos e custos:** confirmar SKUs vigentes antes de aplicar o Blueprint.
- **Pendências:** PT-07 (retenção), PT-08 (distribuição MAUI/URL da API), PT-09 (SMTP).

---

## 8. Etapas de execução

| Fase | Entregável | Critério de conclusão |
|---|---|---|
| 1. Decisões | Região, nomes, planos, domínio, responsáveis | Registrado e acessos ao Render disponíveis |
| 2. Arquivos Render | `render.yaml`, `Dockerfile` (raiz), `deploy/docker/nginx.render.conf`, `deploy/docker/frontend.render.Dockerfile`, `deploy/docker/mysql.Dockerfile`, `deploy/docker/backend-entrypoint.sh`, `docs/deployment/render-manual.md` | Build local das imagens Render OK |
| 3. Migration/seed | Job/estratégia de migration e bootstrap do admin | Migrations aplicadas e admin criado em homologação |
| 4. Homologação | Blueprint criado; segredos preenchidos | `/health` da API 200; Web 200; `/api/v1` via proxy; login OK |
| 5. Produção | CORS real, SMTP, `Sistema__*`, backup externo | Checklist §9 100% |
| 6. Mobile/domínio | `ApiConfig` com URL HTTPS da API; domínio personalizado opcional | App autenticando e consultando |

**Situação:** Fases 1–3 implementadas no repositório (arquivos Render, build da imagem Web validado e comando `migrate [--seed]` testado localmente). Fases 4–6 dependem de acesso/configuração no Render.

---

## 9. Checklist de validação

- [ ] `https://sgiaa-api.onrender.com/health` retorna 200 `Healthy`.
- [ ] `sgiaa-mysql` sem porta pública.
- [ ] `https://sgiaa-web.onrender.com/` abre o Angular; rota profunda (`/agenda`) funciona (SPA fallback).
- [ ] `/api/v1/*` pelo domínio do Web chega à API (login, agenda, cadastros).
- [ ] Admin do bootstrap autentica; perfis/permissões presentes.
- [ ] CORS restrito à origem do Web.
- [ ] Sem loop de HTTPS/redirecionamento atrás do proxy do Render.
- [ ] Persistência após restart do MySQL.
- [ ] Backup lógico gerado e restauração testada.
- [ ] E-mail (se SMTP configurado) enviado/registrado corretamente.
- [ ] Logos e assets (`/assets/branding`) carregando.
- [ ] Mobile configurado com a URL pública da API.

---

## 10. Referências

- Kit de implantação Render fornecido (fora do repositório).
- [`docs/deployment/render-manual.md`](./render-manual.md) — implantação manual por serviço no painel do Render (GitHub + Dockerfile), sem Blueprint.
- `docs/deployment/implantacao.md` — ambientes, variáveis, backup e deploy atual (GHCR/SSH).
- ADR-001 — matriz de versões (MySQL 8.4 LTS, .NET 10, Node 24).
- `deploy/docker/*`, `.env.example`, `src/web/sgiaa-web/src/environments/environment.prod.ts`.
- Documentação oficial Render: Docker, Blueprint Spec, Web Services, Private Network, Disks, Pre-Deploy Command, Deploying an Image.
