# Implantação gratuita no Render (sem Blueprint)

**Objetivo:** publicar o SGIAA com os recursos gratuitos disponíveis no Render, sem usar Blueprint e sem executar o frontend em um container.

## 1. Arquitetura

| Componente | Serviço Render | Plano/configuração |
|---|---|---|
| Web Angular | Static Site | Free |
| API ASP.NET Core 10 | Web Service | Free, runtime Docker |
| MySQL 8.4 | Banco externo | Provedor externo com armazenamento persistente |

O Render Free não deve hospedar o MySQL em um container temporário: o sistema de arquivos de serviços Web gratuitos é efêmero e não oferece disco persistente. O banco deve ficar em um serviço externo que ofereça MySQL compatível e persistência. Antes de escolher o provedor, verificar limites, política de suspensão, backups, TLS, limite de conexões e possibilidade de acesso remoto.

A API Free pode entrar em suspensão após período sem tráfego e levar algum tempo para responder à primeira requisição após acordar. Isso é uma limitação operacional do plano gratuito.

## 2. Publicar o frontend como Static Site

No Render: **New → Static Site**, conectar o repositório `fabiolemrj/SGIAA`, branch `main`.

Configurações:

| Campo | Valor |
|---|---|
| Name | `sgiaa-web` |
| Branch | `main` |
| Root Directory | deixar vazio |
| Build Command | `npm ci --prefix src/web/sgiaa-web && npm run build --prefix src/web/sgiaa-web` |
| Publish Directory | `src/web/sgiaa-web/dist/sgiaa-web/browser` |

**Importante:** manter o Root Directory vazio. O Angular referencia os arquivos de identidade visual em `assets/branding`, que ficam fora da pasta do frontend. O contexto de build precisa conter a raiz do repositório.

### Rotas do Angular

Em **Redirects/Rewrites**, adicionar uma regra:

| Campo | Valor |
|---|---|
| Source | `/*` |
| Destination | `/index.html` |
| Action | `Rewrite` |

Isso permite abrir diretamente rotas internas da SPA, como `/agenda`, sem receber 404 do servidor estático.

## 3. Publicar a API como Web Service Free

No Render: **New → Web Service → Git Provider**, selecionar o mesmo repositório e branch.

| Campo | Valor |
|---|---|
| Name | `sgiaa-api` |
| Branch | `main` |
| Language / Runtime | Docker |
| Root Directory | deixar vazio |
| Dockerfile Path | `deploy/docker/backend.Dockerfile` |
| Docker Context Directory | `.` |
| Instance Type | Free |
| Health Check Path | `/health` |

Não preencher Docker Command. O `backend-entrypoint.sh` inicia a aplicação na porta definida pelo Render em `PORT` (com fallback local para 8080). O Dockerfile e o entrypoint existentes devem ser mantidos.

### Variáveis de ambiente da API

Configurar no painel do serviço:

| Chave | Valor |
|---|---|
| `ASPNETCORE_ENVIRONMENT` | `Production` |
| `ASPNETCORE_FORWARDEDHEADERS_ENABLED` | `true` |
| `ConnectionStrings__SgiaaDb` | string de conexão do MySQL externo |
| `Jwt__Issuer` | `SGIAA` |
| `Jwt__Audience` | `SGIAA` |
| `Jwt__SigningKey` | chave aleatória forte e exclusiva |
| `Jwt__AccessTokenMinutes` | `60` |
| `Jwt__RefreshTokenDays` | `14` |
| `Cors__Origins__0` | URL HTTPS exata do Static Site, por exemplo `https://sgiaa-web.onrender.com` |
| `Seed__AdminEmail` | e-mail do primeiro administrador (para o seed manual) |
| `Seed__AdminPassword` | senha forte do primeiro administrador (para o seed manual) |

Se o Render atribuir um domínio diferente, atualizar `Cors__Origins__0` com a origem efetiva do frontend. Não incluir caminho `/api` nem barra final na origem CORS.

Não reutilizar credenciais de desenvolvimento nem colocar segredos no Git.

## 4. Apontar o Angular para a API pública

O build de produção substitui `environment.ts` por `environment.prod.ts`, conforme `angular.json`. Como o Static Site não utiliza o Nginx do Docker para encaminhar `/api`, o endereço da API precisa ser absoluto.

Editar `src/web/sgiaa-web/src/environments/environment.prod.ts` com o domínio público efetivo da API:

```typescript
export const environment = {
  production: true,
  apiUrl: 'https://sgiaa-api.onrender.com/api/v1'
};
```

O exemplo pressupõe que o domínio gerado seja `sgiaa-api.onrender.com`. Se o Render gerar outro domínio, usar exatamente o domínio exibido no painel.

Após alterar o arquivo, fazer commit e push. O Static Site será reconstruído e passará a chamar a API diretamente por HTTPS.

## 5. Aplicar migrations e criar o administrador inicial

Em Production, a API não aplica migrations nem executa seed automaticamente no startup. O plano Free não deve depender de Pre-Deploy Command ou Shell pago.

Executar a operação controlada a partir de uma máquina local com .NET SDK 10 instalado e acesso de rede ao MySQL externo. No PowerShell, a partir da raiz do repositório:

```powershell
$env:ASPNETCORE_ENVIRONMENT = "Production"
$env:ConnectionStrings__SgiaaDb = "SUA_CONNECTION_STRING_MYSQL"
$env:Jwt__Issuer = "SGIAA"
$env:Jwt__Audience = "SGIAA"
$env:Jwt__SigningKey = "SUA_CHAVE_JWT_FORTE"
$env:Seed__AdminEmail = "admin@seudominio.com"
$env:Seed__AdminPassword = "SENHA_FORTE"

dotnet run --project src/backend/SGIAA.Api/SGIAA.Api.csproj -- migrate --seed
```

O comando usa o mecanismo operacional já implementado na API: aplica migrations pendentes e, com `--seed`, inicializa permissões, perfis e administrador. Não executar esse comando simultaneamente em mais de uma máquina. Guardar as credenciais fora do repositório e limpar as variáveis da sessão após o uso:

```powershell
Remove-Item Env:ConnectionStrings__SgiaaDb
Remove-Item Env:Jwt__SigningKey
Remove-Item Env:Seed__AdminPassword
```

Se o provedor do banco bloquear conexões externas, configurar a allowlist/IP ou executar a migração por um método suportado pelo próprio provedor antes de colocar a API em produção.

## 6. Validação pós-deploy

1. Abrir `https://<dominio-da-api>/health` e confirmar resposta HTTP 200.
2. Abrir o domínio do Static Site e confirmar o carregamento da tela inicial.
3. Abrir uma rota interna diretamente (por exemplo, `/agenda`) e confirmar que o rewrite funciona.
4. No navegador, verificar se as chamadas usam `https://<dominio-da-api>/api/v1`.
5. Confirmar ausência de erros CORS no console.
6. Testar login com o administrador inicial.
7. Cadastrar e consultar um registro para confirmar persistência no MySQL.
8. Reiniciar a API e verificar novamente os dados no banco.

## 7. O que permanece inalterado

- `deploy/docker/backend.Dockerfile` e `deploy/docker/backend-entrypoint.sh` continuam sendo usados pela API.
- `deploy/docker/frontend.Dockerfile`, `deploy/docker/frontend.render.Dockerfile`, `deploy/docker/nginx.conf` e `deploy/docker/nginx.render.conf` continuam disponíveis para Docker Compose e para a arquitetura com frontend em container.
- `docker-compose.yml` permanece destinado ao desenvolvimento/local.
- `render.yaml` permanece como alternativa Blueprint, mas não é utilizado neste procedimento gratuito.
- A configuração de CORS já existente na API lê `Cors:Origins`; no Render, a variável `Cors__Origins__0` define a origem permitida.

## 8. Limitações e responsabilidades

- O plano Free não é adequado para disponibilidade contínua: a API pode suspender por inatividade e apresentar cold start.
- O banco MySQL é externo; disponibilidade, persistência, backups, TLS e limites dependem do provedor escolhido.
- Confirmar os limites e as condições atuais do Render e do provedor do banco antes de produção.
- Manter backups independentes e testar restauração. Um serviço gratuito de banco sem backup confiável não deve ser tratado como armazenamento seguro de dados importantes.
