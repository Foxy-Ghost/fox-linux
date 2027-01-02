# Changelog — Fox Linux

Todas as mudanças notáveis do projeto serão documentadas aqui.

Formato baseado em Keep a Changelog (adaptado).

## [Unreleased]

### Adicionado (2027-01-02 — M4)
- `fox-installer persist`: cria USB persistente (grava ISO + partição ext4 label `fox` com `persistence.conf`).
- Bootappend padrão com `persistence persistence-label=fox` (ISO pura segue volátil).
- Serviço `fox-persistence.service`: informa no console se a persistência está ATIVA a cada boot.
- CI: smoke test de persistência — cria "USB" (loop), boota 2× e valida que marcador escrito no boot 1 sobrevive.
- `fox installer` agora executa o fox-installer real.

### Adicionado (2027-01-01 — M3)
- Desktop opcional: Openbox + tint2 + pcmanfm + lxterminal + feh (lista `fox-desktop`).
- Usuário `fox` (live-config, grupo sudo) para sessão gráfica sem root (`startx`).
- Tema Fox no desktop: menu Openbox com comandos `fox`, tint2 escuro/laranja, GTK dark, wallpaper.
- fox-firstboot troca a senha padrão do usuário `fox` no primeiro login.
- CI: step "Check desktop packages" garante os pacotes do desktop na ISO.
- README: renderização da arte da raposa corrigida (bloco de código).

### Adicionado (2027-01-01 — M2)
- fox-firstboot: senha de root obrigatória no primeiro login interativo (sem senha fixa).
- Entrada "toram" (carrega na RAM; USB removível) nos menus BIOS e UEFI.
- Smoke test de toram no CI (boot com cópia do sistema para a RAM até o login).
- `fox version` lê a versão do `/etc/os-release`; `fox network` sugere `nmtui`.
- ROADMAP/TESTING/ARCHITECTURE/STATUS atualizados para o estado M2.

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
