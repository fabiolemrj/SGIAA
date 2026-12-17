# Implantação e Ambientes — SGIAA

**Versão:** 1.0
**Base:** Especificação Técnica 2.0 (§21, §22, §25)
**Status:** Referência para implementação. Itens pendentes não podem ser presumidos.

---

## 1. Ambientes

Manter configuração distinta para:
- **Desenvolvimento**
- **Homologação**
- **Produção**

Credenciais, strings de conexão, chaves e senhas fornecidas por mecanismos seguros do ambiente (secret manager/variáveis), nunca no código-fonte.

---

## 2. Docker Compose

Serviços containerizados (conforme ambiente):
- Backend API.
- Frontend Angular servido por servidor HTTP apropriado.
- MySQL.

O app .NET MAUI é compilado/distribuído como aplicativo nativo (não container); consome a API.

Requisitos:
- Dockerfiles separados para backend e frontend.
- Imagem oficial e suportada do MySQL.
- Volume persistente para dados do banco.
- Rede interna entre serviços; health checks.
- Variáveis de ambiente; `.env.example` sem segredos reais.
- Usuário do container com privilégio mínimo.
- Não publicar a porta do banco em produção sem necessidade.
- Não armazenar dados persistentes apenas na camada efêmera.

Implementação atual:
- `Dockerfile` (raiz, cópia de `deploy/docker/backend.Dockerfile`) / `deploy/docker/backend.Dockerfile` — build multi-stage .NET 10 e runtime não-root (`app`), com health check em `/health`; `deploy/docker/backend-entrypoint.sh` respeita `PORT` (padrão `8080`). A cópia na raiz atende ao Render.
- `deploy/docker/frontend.Dockerfile` — build Angular 20 com Node 24 e Nginx sem privilégio (`nginx-unprivileged`).
- `deploy/docker/nginx.conf` — serve o SPA e encaminha `/api/` e `/health` para o serviço `api`.
- `deploy/docker/backend-entrypoint.sh`, `deploy/docker/mysql.Dockerfile`, `deploy/docker/frontend.render.Dockerfile` e `deploy/docker/nginx.render.conf` — configuração Docker para implantação no Render.
- `docker-compose.yml` — serviços `mysql`, `api` e `web`, dependências por health check, rede `sgiaa` e volume `mysql-data`.
- A API expõe `/health` incluindo a verificação de conexão com o MySQL (`BancoDadosHealthCheck`).
- A API expõe `GET /api/v1/sistema/informacoes` (público) com versão da API, ambiente, licença AGPL-3.0, direitos autorais e tecnologias, consumido pelas telas **Sobre o SGIAA** do Web e Mobile. Configurar por ambiente: `Sistema__DireitosAutorais__Titular`, `Sistema__DireitosAutorais__Ano` e `Sistema__RepositorioUrl` (URL de obtenção do código-fonte).
- Em desenvolvimento, a API aplica migrations e seed ao iniciar; em produção, usar estratégia controlada de migrations.

---

## 3. Variáveis de ambiente

Ver `.env.example`. Principais grupos:
- `MYSQL_*` — banco (database, usuário, senhas, porta).
- `ConnectionStrings__SgiaaDb` — string de conexão da API.
- `Jwt__*` — emissor, audiência, chave de assinatura, expirações.
- `SMTP__*` — servidor, porta, credenciais, remetente, SSL e timeout do envio de e-mail (`SMTP__Host`, `SMTP__Port`, `SMTP__User`, `SMTP__Password`, `SMTP__From`, `SMTP__EnableSsl`, `SMTP__TimeoutSeconds`).
- `ASPNETCORE_ENVIRONMENT` — ambiente da API no Compose (`Development` para execução local).
- `WEB_PORT` / `API_PORT` — portas publicadas localmente pelo Compose.
- `Seed__AdminEmail` / `Seed__AdminPassword` — seed inicial em Development.
- `Seed__AdditionalUsers__{n}__*` — usuários adicionais opcionais de seed em Development (`Nome`, `Email`, `Senha`, `Perfil`), idempotente por e-mail; o perfil pode ser `Administrador`, `Coordenação` ou `Consulta` (padrão `Consulta`). Também configurável por user-secrets da API (`dotnet user-secrets --project src/backend/SGIAA.Api set "Seed:AdditionalUsers:0:Email" ...`), nunca versionar credenciais reais.

Nunca versionar `.env`; `.env` está no `.gitignore`.

---

## 4. GitHub Actions (CI/CD)

Workflows previstos:
1. Restore de dependências.
2. Build backend.
3. Testes backend.
4. Instalação e build Angular.
5. Testes frontend disponíveis.
6. Build MAUI para plataformas-alvo configuradas.
7. Análise estática/lint quando aplicável.
8. Publicação de artefatos.
9. Deploy para ambientes autorizados, com secrets e aprovações.

Regras:
- Não executar deploy de produção sem configuração explícita de ambiente, credenciais e aprovação.
- Workflows implementados:
  - `.github/workflows/backend.yml` — restore, build, testes em Release, publish da API e upload do artefato `sgiaa-api`.
  - `.github/workflows/frontend.yml` — `npm ci`, lint (ESLint + angular-eslint), build de produção, testes Karma/ChromeHeadless e upload do artefato `sgiaa-web`.
  - `.github/workflows/docker.yml` — validação do Compose e build das imagens de backend e frontend.
  - `.github/workflows/deploy.yml` — build/push das imagens para o GHCR e deploy por SSH em Docker host com aprovação via GitHub Environment (ver §8).
- O projeto Mobile `.NET MAUI` está em `src/mobile/SGIAA.Mobile`, com solution própria em `src/mobile/SGIAA.Mobile.sln` (separada da `SGIAA.sln` para não quebrar o build multi-plataforma do backend); usa o logo do Web como ícone/splash e possui tela principal **Início**. Build local validado para Windows com `dotnet build src/mobile/SGIAA.Mobile.sln -f net10.0-windows10.0.19041.0` e para Android com `dotnet build src/mobile/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Debug` (APKs em `src/mobile/SGIAA.Mobile/bin/Debug/net10.0-android/`). Detalhes em `docs/mobile/documentacao-mobile.md`. O pipeline MAUI permanece pendente da decisão PT-08; o deploy usa a estratégia definida na §8.

---

## 5. Backup, restore e recuperação

### 5.1 Estratégia

- Realizar backups lógicos do MySQL (não copiar o volume `mysql-data` em execução).
- Armazenar os arquivos fora do container e fora do volume persistente, em local seguro com controle de acesso.
- Frequência sugerida: diária em homologação/produção e antes de toda migration ou operação de reorganização em lote.
- Testar periodicamente a restauração em ambiente isolado.
- A política de retenção de auditoria e dados pessoais depende da decisão PT-07; não presumir prazos.

### 5.2 Backup com Docker Compose

Garanta que o serviço `mysql` esteja em execução e crie o diretório local de backups:

```powershell
New-Item -ItemType Directory -Force backups
$arquivo = "backups/sgiaa-$(Get-Date -Format 'yyyyMMdd-HHmmss').sql"
docker compose exec -T mysql sh -c 'mysqldump --single-transaction --routines --triggers -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" > /tmp/sgiaa-backup.sql'
docker compose cp mysql:/tmp/sgiaa-backup.sql $arquivo
docker compose exec -T mysql rm -f /tmp/sgiaa-backup.sql
```

Em Linux/macOS, o equivalente direto:

```bash
mkdir -p backups
docker compose exec -T mysql sh -c 'exec mysqldump --single-transaction --routines --triggers -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' > "backups/sgiaa-$(date +%Y%m%d-%H%M%S).sql"
```

### 5.3 Restauração com Docker Compose

1. Faça um backup do estado atual antes de restaurar.
2. Pare os serviços que escrevem no banco para evitar concorrência.
3. Copie o arquivo para o container e restaure no banco configurado.
4. Suba novamente os serviços e valide o health check e o login.

```powershell
docker compose stop api web
docker compose cp backups/sgiaa-AAAA-MM-DD-HHmmss.sql mysql:/tmp/sgiaa-restore.sql
docker compose exec -T mysql sh -c 'mysql -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" < /tmp/sgiaa-restore.sql'
docker compose exec -T mysql rm -f /tmp/sgiaa-restore.sql
docker compose start api web
docker compose ps
```

A restauração deve ser validada em `http://localhost:5116/health` (ou `http://localhost:8080/health`) com status `Healthy`.

### 5.4 Recuperação de ambiente

- Em caso de perda do volume, recrie o stack com `docker compose up -d mysql`, aguarde o health check do MySQL e siga a rotina de restauração acima.
- Em caso de falha na API, verifique o health check do MySQL antes de reiniciar `api` e `web`; o Compose aguarda `service_healthy` para iniciar a API.
- Registre o arquivo restaurado, a data/hora e o responsável pela operação.

---

## 6. Observabilidade e operação

- Health checks da API e dependências essenciais.
- Monitorar falhas de integração com MySQL e serviço de e-mail; cada tentativa de envio fica registrada em `email_envio`, sem armazenar credenciais SMTP.
- Correlacionar requisições e operações de agenda.
- Registrar falhas de geração/reorganização com identificador de correlação.
- Não expor dados pessoais desnecessários em logs.

---

## 7. Pendências de implantação

| ID | Pendência | Orientação |
|---|---|---|
| PT-07 | Retenção de auditoria/dados pessoais | Registrar proposta antes de produção |
| PT-08 | Alvos/plataformas de distribuição MAUI | Confirmar antes do pipeline final |
| PT-09 | Provedor/configuração do e-mail | Definir por ambiente; segredos protegidos |

---

## 8. Deploy automatizado (GHCR + SSH em Docker host)

### 8.1 Configuração no GitHub

Criar os GitHub Environments `homologacao` e `producao`. Em cada environment, configurar **Required reviewers** para exigir aprovação antes do job `deploy` executar. O workflow `.github/workflows/deploy.yml` é acionado manualmente em **Actions → deploy → Run workflow**, com escolha do ambiente e tag opcional da imagem.

Configurar como secrets do GitHub Environment (ou secrets do repositório quando aplicável):

| Secret | Obrigatório | Descrição |
|---|---|---|
| `DEPLOY_HOST` | Sim | Host ou IP do Docker host acessível por SSH |
| `DEPLOY_USER` | Sim | Usuário SSH com permissão de executar Docker/Compose |
| `DEPLOY_PATH` | Sim | Diretório no host com o clone do repositório e o arquivo `.env` |
| `DEPLOY_SSH_KEY` | Sim | Chave privada SSH sem passphrase para deploy |
| `DEPLOY_PORT` | Não | Porta SSH (padrão `22`) |
| `DEPLOY_KNOWN_HOSTS` | Não | Conteúdo de `known_hosts` do host; se vazio, usa `ssh-keyscan` |
| `GHCR_USERNAME` | Sim | Usuário com permissão de leitura nos pacotes do GHCR |
| `GHCR_TOKEN` | Sim | PAT/token com permissão `read:packages` para o host baixar as imagens |

Opcionalmente, definir a variável de environment `DEPLOY_URL` (ex.: `https://sgiaa.exemplo.org`) para o link do ambiente e verificação automática de `/health` ao final do deploy.

### 8.2 Pré-requisitos no Docker host

- Docker Engine e Docker Compose v2 instalados; usuário de deploy com acesso ao Docker.
- Clone do repositório em `DEPLOY_PATH` com remote `origin` configurado (o script faz `git fetch` e checkout do commit `DEPLOY_SHA`). Alternativamente, manter o diretório com o Compose atualizado e sem `.git`.
- Arquivo `.env` no `DEPLOY_PATH`, não versionado, com as variáveis do ambiente (`ASPNETCORE_ENVIRONMENT=Production`, `MYSQL_*`, `Jwt__*`, `SMTP__*`, portas e demais configurações). Em produção, não publicar a porta do MySQL externamente e colocar proxy reverso/TLS na frente da porta Web.
- Em produção, aplicar migrations por procedimento controlado antes de disponibilizar a nova versão (a API só aplica migrations automaticamente em `Development`).

### 8.3 O que o workflow executa

1. Calcula as imagens `ghcr.io/<owner>/<repositorio>-api:<tag>` e `ghcr.io/<owner>/<repositorio>-web:<tag>`, usando o SHA do commit quando a tag não é informada.
2. Quando a tag não é informada, faz checkout, build e push das duas imagens para o GHCR com cache do Buildx. Quando a tag é informada, reutiliza imagens já publicadas (rollback, sem sobrescrever a tag).
3. Aguarda aprovação do GitHub Environment selecionado.
4. Conecta via SSH, atualiza o diretório de deploy para o commit, autentica no GHCR somente para o pull, executa `docker compose pull api web` e `docker compose up -d --no-build --remove-orphans api web`.
5. Aguarda os health checks dos containers `api` e `web`, exibe `docker compose ps` e, se `DEPLOY_URL` estiver definido, valida `GET <DEPLOY_URL>/health`.

### 8.4 Rollback

Para voltar a uma versão anterior, executar o workflow novamente informando a tag de imagem anterior no campo `tag`; nesse modo o workflow não reconstrói imagens, apenas reimplanta a tag existente. O script não executa migrations de rollback automaticamente; restaurar o banco pelo procedimento da §5 quando necessário.

---

## 9. Alternativa: implantação no Render

O plano de implantação personalizada no Render (Blueprint com MySQL privado, API .NET e Web Angular/Nginx, incluindo adaptações de caminhos, variáveis, migrations, bootstrap do admin e backups) está em [`docs/deployment/render.md`](./render.md).

Para criar os três serviços **manualmente** no painel do Render (repositório GitHub + Dockerfile por projeto, sem Blueprint), consulte [`docs/deployment/render-manual.md`](./render-manual.md).
