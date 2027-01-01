# Changelog — Fox Linux

Todas as mudanças notáveis do projeto serão documentadas aqui.

Formato baseado em Keep a Changelog (adaptado).

## [Unreleased]

### Adicionado
- Estrutura inicial do repositório `fox-linux`.
- Documentação base: README, STATUS, ROADMAP, ARCHITECTURE, INSTALLER, BUILD, TESTING, SECURITY.
- Registro de decisões oficiais do prompt mestre.
- Configuração do terminal Fox (bashrc.fox.sh) com tema escuro/laranja, prompt, aliases de cor e banner.
- Esqueleto de configuração live-build (auto/config, package-lists, hook de locale/teclado).
- Workflow GitHub Actions para validação de scripts.
- .gitignore e LICENSE (MIT).

### Corrigido
- Deduplicação: fontes únicas em `build/` e `fox-terminal/`; sync de config unificado em `scripts/build/sync-config.sh`; diretório `ci/` removido.
- README: árvore de diretórios reflete o estado real (planejados marcados separadamente).
- STATUS/TESTING: evidência do build de ISO no CI registrada (run 52082171934, sucesso).

### Adicionado (2026-12-31)
- Smoke tests de boot BIOS/UEFI (QEMU/OVMF) no workflow de build, com logs seriais como artefato.
- Checagem automática de tamanho da ISO (<= 1.5 GB) no CI.
- Pacotes: `linux-image-amd64` explícito, `testdisk`, `nvme-cli`, `ethtool`, `openssh-client`.
- Console serial (`console=ttyS0`) no bootappend-live para observabilidade no QEMU.
- Auto-boot de 5s nos menus BIOS/UEFI (overrides em `build/bootloaders/`).
- Logo oficial (raposa minimalista, `branding/logo.png`) e README redesenhado com badges e roadmap.

### Estado
- M1 EM DESENVOLVIMENTO — ISO construída no CI com sucesso; boot BIOS/UEFI automatizado no CI; validação em hardware real pendente.
