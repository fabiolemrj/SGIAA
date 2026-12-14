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

---

## 3. Variáveis de ambiente

Ver `.env.example`. Principais grupos:
- `MYSQL_*` — banco (database, usuário, senhas, porta).
- `ConnectionStrings__SgiaaDb` — string de conexão da API.
- `Jwt__*` — emissor, audiência, chave de assinatura, expirações.
- `SMTP__*` — servidor, porta, credenciais e remetente do e-mail (fase 7).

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
- Workflow inicial do backend criado em `.github/workflows/backend.yml`.

---

## 5. Backup, restore e recuperação

- Definir estratégia de backup/restauração por ambiente.
- Documentar procedimentos de backup, restore e recuperação.
- Volume persistente do MySQL no Docker; backups periódicos fora do volume efêmero.

---

## 6. Observabilidade e operação

- Health checks da API e dependências essenciais.
- Monitorar falhas de integração com MySQL e serviço de e-mail.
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
