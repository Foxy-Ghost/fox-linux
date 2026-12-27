# Fox Linux

Distribuição Linux própria, baseada no Debian, com identidade visual própria e foco em uso Live por USB para administração, manutenção, diagnóstico e recuperação.

> **Estado atual:** EM DESENVOLVIMENTO (M1 — ISO de boot ainda não validada em hardware real). Veja [STATUS.md](STATUS.md) e [ROADMAP.md](ROADMAP.md).

## Identidade

- **Nome:** Fox Linux
- **Base:** Debian 13 (Trixie) — AMD64/x86_64
- **Modo principal:** Live carregado na RAM (toram)
- **Interface padrão:** Console textual (root autenticado)
- **Interface gráfica:** Openbox opcional, iniciada manualmente (`startx`)
- **Tema:** escuro com destaque laranja (`#F97316`)
- **Idioma/teclado:** pt_BR.UTF-8 / ABNT2

## Funcionalidades planejadas

| Funcionalidade | Estado |
|---|---|
| Boot BIOS Legacy + UEFI | EM DESENVOLVIMENTO |
| Live em RAM (toram) | PLANEJADO |
| Root com senha (sem senha fixa) | PLANEJADO |
| Fox Terminal (comandos `fox *`) | PLANEJADO |
| Rede (Wi-Fi/Ethernet via NetworkManager) | PLANEJADO |
| Desktop Openbox opcional | PLANEJADO |
| Instalador USB (persistente/completo/mesmo USB) | PLANEJADO |
| ISO <= 1.5 GB | PLANEJADO |

## Estrutura do repositório

```
fox-linux/
├── docs/           # Arquitetura, instalação, segurança, hardware, testes, decisões
├── build/          # Configurações live-build, listas de pacotes, hooks, scripts
├── installer/      # Instalador Fox USB (core/ui/particionamento/persistência)
├── fox-terminal/   # Comandos fox e configuração do terminal
├── desktop/        # Openbox, tint2, temas, ícones, wallpapers
├── branding/       # Logo, ASCII, assets
├── config/         # Boot, rede, locale, sistema
├── tests/          # Testes unitários/integração/boot/instalador/hardware
├── scripts/        # Validação, build, release, manutenção
└── .github/        # Workflows CI
```

## Como obter a ISO

A ISO será publicada como artefato/release no GitHub (não é versionada no Git). Quando houver uma build válida:
- Baixe a ISO e o `SHA256SUMS` na página de Releases.
- Verifique: `sha256sum -c SHA256SUMS`

## Como construir (ambiente isolado)

Veja [docs/installation/BUILD.md](docs/installation/BUILD.md). O build deve rodar em ambiente isolado (GitHub Actions ou contêiner Debian). **Não execute `lb build` diretamente no Linux Mint do host.**

## Documentação

- [Arquitetura](docs/architecture/ARCHITECTURE.md)
- [Build](docs/installation/BUILD.md)
- [Instalador](docs/installation/INSTALLER.md)
- [Testes](docs/testing/TESTING.md)
- [Segurança](docs/security/SECURITY.md)
- [Decisões](docs/decisions/)

## Licença

MIT — veja [LICENSE](LICENSE).
