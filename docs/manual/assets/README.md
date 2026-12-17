# Capturas de tela — Manual do Usuário SGIAA

**Status:** Em elaboração

Diretório de imagens do manual. As capturas devem ser produzidas a partir da interface da versão documentada, com massa de dados fictícia.

## Organização

```text
assets/
├── web/       # Capturas do Frontend Web (Angular)
└── mobile/    # Capturas do Mobile (.NET MAUI)
```

## Padrão de nomes

- Web: `web-<modulo>-<tela>-<nn>.png` — exemplos: `web-instrutores-lista-01.png`, `web-agenda-mes-01.png`.
- Mobile: `mob-<tela>-<nn>.png` — exemplos: `mob-agenda-calendario-01.png`, `mob-login-01.png`.

## Regras

- Usar apenas dados fictícios de demonstração; mascarar nomes, e-mails e telefones reais.
- Web em desktop (1440×900) e uma captura responsiva por módulo principal.
- Mobile em retrato de dispositivo comum e, quando útil, tablet/paisagem.
- Toda imagem no manual deve ter legenda numerada e texto alternativo.
- Revisar capturas a cada release; registrar a data de captura no `README` do capítulo ou na legenda.
- Capturas mínimas: Login, Início, listas, formulários, diálogos de confirmação/prévia/reorganização, estados vazios, estados de erro e telas de permissão negada.
- Lista detalhada por capítulo: [checklist-capturas.md](./checklist-capturas.md).
