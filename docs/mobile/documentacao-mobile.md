# Documentação Mobile — SGIAA

Aplicativo **.NET MAUI 10** para coordenação e usuários autorizados, consumindo exclusivamente a API REST do SGIAA. Não acessa banco de dados e não duplica regras de negócio: autorização, validações, prévia e confirmação de reorganização são resolvidas pelo backend.

## 1. Escopo

- Login com JWT (access + refresh token) e armazenamento seguro.
- Tela principal (**Início**) com identidade visual, saudação ao usuário autenticado e atalhos para Agenda, Programações, Instrutores e Turmas.
- Agenda com duas exibições: **Calendário** (visões Mês, Semana e Dia) e **Lista** (período inicial/fim com atalhos Hoje/Semana/Mês), ambas com filtros por curso, disciplina, instrutor e turma.
- Detalhes do encontro com acesso à programação e à reorganização conforme permissão.
- Programações e respectivos encontros, com filtros por curso, disciplina, instrutor e turma.
- Reorganização de programação com prévia e confirmação, exibida somente com a permissão `CALENDARIO_REORGANIZAR_PERIODOS`.
- Consultas somente leitura de instrutores, turmas, disciplinas e cursos, com filtros nas telas de **Instrutores** (busca e situação), **Programações** (curso, disciplina, instrutor e turma) e **Turmas** (busca, curso e situação).
- Tela **Sobre** e **Licença AGPL-3.0** acessíveis pelo menu lateral.
- Sem funções para instrutores e sem envio de e-mail na v1 (pendências PF-04/PT-05). O escopo exato de cadastros adicionais permanece sujeito a PT-06/PF-05.

## 2. Solução e estrutura

O Mobile possui solution própria em `src/mobile/SGIAA.Mobile.sln`, separada da `SGIAA.sln` (backend + testes) para não acoplar o build multi-plataforma MAUI ao build do backend.

```text
src/mobile/
├── SGIAA.Mobile.sln
└── SGIAA.Mobile/
    ├── App.xaml(.cs)              # Troca entre LoginPage e AppShell; trata sessão expirada
    ├── AppShell.xaml(.cs)         # Menu lateral (Início, Agenda, Programações, Instrutores, Turmas, Sobre, Sair)
    ├── MauiProgram.cs             # Injeção de dependências (serviços, ViewModels, páginas)
    ├── Models/ApiModels.cs        # Contratos de resposta/requisição da API
    ├── Services/
    │   ├── ApiConfig.cs           # URL base por plataforma
    │   ├── ApiClient.cs           # Bearer token, ProblemDetails, evento SessaoExpirada
    │   ├── SessaoStore.cs         # SecureStorage e leitura do JWT (permissões, nome, e-mail, exp)
    │   ├── AuthService.cs         # Login, logout e restauração de sessão
    │   ├── AgendaApiService.cs    # Agenda, programações, encontros e reorganização
    │   └── CadastrosApiService.cs # Consultas de apoio com cache em memória
    ├── ViewModels/                # MVVM manual (BaseViewModel, AgendaViewModel, FiltroTexto, ...)
    ├── Views/                     # LoginPage, HomePage, AgendaPage, AgendaFiltrosPage, InstrutoresFiltrosPage, ProgramacoesFiltrosPage, TurmasFiltrosPage, ...
    ├── Resources/
    │   ├── AppIcon/appicon.png    # Ícone do app (logo do Web)
    │   ├── Splash/splash.png      # Splash (logo do Web)
    │   ├── Images/logo.png        # Logo exibida na interface
    │   └── Styles/Colors.xaml     # Paleta do app
    └── Platforms/                 # Android, iOS, MacCatalyst e Windows
```

## 3. Arquitetura MVVM e sessão

- `BaseViewModel` concentra `IsBusy`, `Erro`, `TemErro`, `OnPropertyChanged`, `ExecutarAsync` e `ExecutarComResultadoAsync`.
- As páginas recebem o ViewModel por injeção de dependência e usam bindings compilados (`x:DataType`).
- `ApiClient` aplica `Authorization: Bearer <token>`, converte erros da API (`detail`/`title`) em `ApiException` e, em HTTP 401, limpa a sessão, dispara `SessaoExpirada` e retorna à tela de login.
- `SessaoStore` persiste os tokens em `SecureStorage` (com fallback em memória quando indisponível) e extrai do JWT as permissões (`permissao`), expiração (`exp`), nome (`name`/`unique_name`) e e-mail (`email`). O backend continua sendo a autoridade final de autorização.
- A URL da API fica em `Services/ApiConfig.cs`:
  - Android (emulador): `http://10.0.2.2:5116/api/v1/`
  - Windows/iOS simulador: `http://localhost:5116/api/v1/`

## 4. Telas

| Tela | Descrição |
|---|---|
| **Login** | Logo SGIAA, autenticação por e-mail/senha, tratamento de erro e restauração de sessão salva. |
| **Início (tela principal)** | Logo e nome do sistema, saudação com nome do usuário, e-mail, data atual e atalhos para Agenda, Programações, Instrutores e Turmas. Também acessível pelo menu lateral em **Início** (`//inicio`). A tela **Sobre** é acessada pelo menu lateral. |
| **Agenda** | Alternância **Calendário | Lista**. Calendário com visões Mês (grade 6×7, segunda a domingo, indicadores por dia), Semana e Dia; ao selecionar um dia, exibe os encontros abaixo. Lista com período inicial/fim, atalhos Hoje/Semana/Mês e ordenação cronológica. Filtros por curso, disciplina, instrutor e turma; toque no encontro abre os detalhes. |
| **Filtros da Agenda** | Modal com seleção de curso, disciplina, instrutor e turma, com ações Limpar e Aplicar; filtros ativos ficam visíveis na Agenda e persistem ao alternar entre Calendário e Lista. |
| **Detalhes do Encontro** | Dados do encontro (data, horário, duração, curso, turma, instrutor, ambiente e situação) e ação **Ver programação**, que abre os detalhes da programação e permite reorganização conforme `CALENDARIO_REORGANIZAR_PERIODOS`. |
| **Programações** | Lista de programações com disciplina, turma e instrutor; filtros por curso, disciplina, instrutor e turma; abre os detalhes da programação selecionada. |
| **Filtros de Programações** | Modal com seleção de curso, disciplina, instrutor e turma, com ações Limpar e Aplicar; filtros ativos ficam visíveis na lista de Programações. |
| **Detalhes da Programação** | Dados da programação e encontros (encontros remanejados manualmente exibem **Data fixada manualmente**). Exibe ações de prévia/confirmação de reorganização somente quando o usuário possui `CALENDARIO_REORGANIZAR_PERIODOS`; a prévia e a confirmação abrangem a programação e as disciplinas subsequentes da turma (reorganização em cadeia), preservando encontros realizados, cancelados e fixados. |
| **Instrutores** | Consulta somente leitura dos instrutores cadastrados, exibindo habilitações (disciplinas com aptidão Apto), com filtros por busca (nome, e-mail ou telefone), situação (Ativo/Inativo) e disciplina habilitada. |
| **Filtros de Instrutores** | Modal com campos Busca, Situação e Disciplina habilitada, com ações Limpar e Aplicar; filtros ativos ficam visíveis na lista de Instrutores. |
| **Turmas** | Consulta somente leitura das turmas cadastradas, com filtros por busca (código ou curso), curso e situação (Ativa/Concluída/Cancelada). |
| **Filtros de Turmas** | Modal com campos Busca, Curso e Situação, com ações Limpar e Aplicar; filtros ativos ficam visíveis na lista de Turmas. |
| **Sobre** | Versão do app (`AppInfo`), direitos autorais e licença **AGPL-3.0** (alinhada à tela Sobre do frontend). Consulta `GET /sistema/informacoes` apenas para direitos, licença e link do código-fonte, com fallback local. Acessível exclusivamente pelo menu lateral (**Sobre**). |
| **Licença AGPL-3.0** | Leitura offline do texto integral da licença empacotado a partir do arquivo `LICENSE.txt` da raiz do projeto. |
| **Sair** | Item do menu lateral que encerra a sessão e retorna ao Login. |

## 5. Identidade visual

O logo utilizado na versão Web (`assets/branding/logo-512.png`, fundo transparente) foi incorporado ao Mobile:

- `Resources/AppIcon/appicon.png`: ícone do aplicativo, com cor de fundo `#3F51B5` (alinhada ao primário do Web).
- `Resources/Splash/splash.png`: imagem de abertura, com fundo `#3F51B5` e `BaseSize` 192×192. No Android 13+, `Platforms/Android/Resources/values-v33/styles.xml` define `windowSplashScreenBehavior=icon_preferred` no `Maui.SplashTheme` para garantir a exibição do logo mesmo quando o app inicia rapidamente.
- `Resources/Images/logo.png` (a partir de `assets/branding/logo-192.png`): logo exibida na tela de Login e na tela principal (**Início**).

Para atualizar a marca, recopie os arquivos de `assets/branding/` para os caminhos acima mantendo os mesmos nomes; o build MAUI (Resizetizer) gera os tamanhos necessários para cada plataforma.

## 6. Build e execução

Pré-requisitos: .NET SDK 10 (fixado em `global.json`) e workloads MAUI. No Windows:

```powershell
dotnet workload install maui-windows
dotnet workload install maui-android
```

Build Windows:

```powershell
dotnet build src/mobile/SGIAA.Mobile.sln -f net10.0-windows10.0.19041.0
```

Build Android (Debug):

```powershell
dotnet build src/mobile/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Debug
```

Publicação Android (Release) para teste no aparelho:

```powershell
dotnet publish src/mobile/SGIAA.Mobile/SGIAA.Mobile.csproj -f net10.0-android -c Release
```

Os APKs de Debug são gerados em `src/mobile/SGIAA.Mobile/bin/Debug/net10.0-android/` e os de Release em `src/mobile/SGIAA.Mobile/bin/Release/net10.0-android/publish/` (por exemplo, `com.sgiaa.mobile-Signed.apk` e `com.sgiaa.mobile.apk`). No repositório dedicado `sgiaa-mobile`, os caminhos ficam sob `src/SGIAA.Mobile/` e a cópia assinada para teste é publicada em `artifacts/SGIAA-mobile-1.0.0.apk`.

Observações:
- Em desenvolvimento, o Android permite tráfego HTTP local (`usesCleartextTraffic=true` em `Platforms/Android/AndroidManifest.xml`); em produção, configurar a API em HTTPS.
- O emulador Android acessa a API da máquina host por `10.0.2.2`; a API deve estar ouvindo em `http://localhost:5116`.
- A aplicação exige usuário com perfil/permissões adequados (por exemplo, administrador ou coordenação) para consultar agenda e programações.

## 7. Pendências e decisões abertas

| Item | Situação |
|---|---|
| PT-08 — alvos/plataformas de distribuição MAUI | Define assinatura, loja e pipeline de build/publicação do Mobile. |
| PT-06 / PF-05 — cadastros adicionais no Mobile | Escopo atual é somente leitura para instrutores e turmas. |
| PF-04 / PT-05 — envio de e-mail no Mobile | Não obrigatório na v1; disponível somente no Web. |
| Renovação automática de token | Implementada: token expirado/inválido é renovado via `auth/refresh`; se a renovação falhar (refresh ausente, expirado ou recusado), a sessão é encerrada e o usuário refaz o login. |
