<div align="center">

<img src="branding/logo.png" alt="Fox Linux" width="220"/>

# 🦊 Fox Linux

**Distribuição Linux live de resgate baseada no Debian 13 — escura, laranja e feita para caber (e bootar) de um pendrive.**

[![Build ISO (M1)](https://github.com/Foxy-Ghost/fox-linux/actions/workflows/build-iso.yml/badge.svg)](https://github.com/Foxy-Ghost/fox-linux/actions/workflows/build-iso.yml)
[![Validate](https://github.com/Foxy-Ghost/fox-linux/actions/workflows/validate.yml/badge.svg)](https://github.com/Foxy-Ghost/fox-linux/actions/workflows/validate.yml)
[![boot](https://img.shields.io/badge/boot-BIOS%20%2B%20UEFI%20validado%20%E2%9C%93-2ea043)](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52927896654)
[![base](https://img.shields.io/badge/base-Debian%2013%20trixie-d70a53?logo=debian&logoColor=white)](https://www.debian.org/)
[![licença](https://img.shields.io/badge/licen%C3%A7a-MIT-F97316)](LICENSE)
[![ISO](https://img.shields.io/badge/ISO-%E2%89%A4%201.5%20GB-24292e)](docs/installation/BUILD.md)


```
   /\   /\ 
  /  \ /  \  
  F O X   L I N U X
   \     /
    \   / sistema live de resgate
     \ /
      ● 
```

Boot · Diagnóstico · Manutenção · Recuperação — em pt_BR, sem enfeites, sem Android.

</div>

---

## 📌 Sobre

O Fox Linux é uma distribuição própria, baseada no **Debian 13 (Trixie)**, com foco em **uso Live por USB**: uma caixa de ferramentas de bolso para administração, manutenção, diagnóstico e recuperação de máquinas. Interface padrão é o **console textual** (root autenticado); desktop Openbox opcional no futuro.

> **Estado atual:** EM DESENVOLVIMENTO — M1 quase fechado. A ISO **constrói e boota validada em BIOS e UEFI no CI** (QEMU) a cada push; falta validação em hardware real. Veja [STATUS.md](STATUS.md) e [ROADMAP.md](ROADMAP.md).

## 🗺️ Roadmap

| Marco | Escopo | Status |
|:---:|---|:---:|
| **M1** | ISO que inicializa em BIOS + UEFI | 🟢 ~90% — [validado no CI](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52927896654); falta hardware real |
| **M2** | Root com senha, rede, `toram`, Fox Terminal | 🟢 no CI ([boot toram validado](https://github.com/Foxy-Ghost/fox-linux/actions/runs/53122710250)); senha root/Wi-Fi exigem hardware real |
| **M3** | Desktop Openbox opcional (`startx`) | 🟢 no ISO ([validado no CI](https://github.com/Foxy-Ghost/fox-linux/actions/runs/53285602081)); sessão exige hardware real |
| **M4** | Persistência no USB | 🟡 em desenvolvimento — `fox-installer persist` + boot duplo no CI |
| **M5** | Instalação completa em USB | ⚪ planejado |
| **M6** | Instalação no mesmo pendrive de boot | ⚪ planejado |

## ✨ Funcionalidades

| | Funcionalidade | Estado |
|:---:|---|:---:|
| 🥏 | Boot BIOS Legacy + UEFI | 🟢 construído e validado no CI |
| 📦 | ISO ≤ 1,5 GB com ferramentas de resgate (`testdisk`, `smartmontools`, `cryptsetup`…) | 🟢 no build atual |
| 🦊 | Terminal Fox — tema escuro/laranja, banner, comandos `fox *` | 🟡 tema pronto; comandos no M2 |
| 🔐 | Root com senha definida no primeiro uso (sem senha fixa) | 🟡 implementado (`fox-firstboot`); validação manual pendente |
| 🌐 | Rede (Wi-Fi/Ethernet via NetworkManager) | 🟡 no ISO; Wi-Fi exige hardware real |
| 🐏 | Live em RAM (`toram`) — USB removível após boot | 🟢 [validado no CI](https://github.com/Foxy-Ghost/fox-linux/actions/runs/53122710250) |
| 🖥️ | Desktop Openbox opcional (tint2 + pcmanfm + lxterminal, tema raposa) | 🟡 no ISO (M3); sessão exige hardware real |
| 💾 | Instalador USB (`fox-installer persist` — USB persistente) | 🟡 M4 em desenvolvimento; validação de boot duplo no CI |
| 🧯 | Instalador seguro: recusa disco interno, confirmação digitada, nunca grava na origem | 🟢 implementado |

## 🧬 Identidade

| | |
|---|---|
| **Base** | Debian 13 (Trixie) — AMD64/x86_64 |
| **Modo principal** | Live carregado na RAM (`toram`) |
| **Interface padrão** | Console textual (root autenticado) |
| **Tema** | escuro com destaque laranja ([paleta oficial](branding/FOX.md)) |
| **Idioma/teclado** | pt_BR.UTF-8 / ABNT2 |

## 📥 Como obter a ISO

A ISO é gerada pelo CI ([aba Actions](https://github.com/Foxy-Ghost/fox-linux/actions/workflows/build-iso.yml) → artefato `fox-linux-iso`) e será publicada com `SHA256SUMS` na página de [Releases](https://github.com/Foxy-Ghost/fox-linux/releases) quando houver build validada em hardware real.

```bash
sha256sum -c SHA256SUMS   # sempre verifique antes de flashear
```

## 🛠️ Como construir

O build roda **somente em ambiente isolado** (GitHub Actions ou contêiner Debian) — nunca no seu sistema:

```bash
git clone https://github.com/Foxy-Ghost/fox-linux.git
cd fox-linux
./scripts/build/build-iso.sh   # dentro de um contêiner Debian 13
```

Detalhes em [docs/installation/BUILD.md](docs/installation/BUILD.md).

## 📁 Estrutura

```
fox-linux/
├── build/          # live-build, listas de pacotes, hooks, bootloaders
├── fox-terminal/   # comandos fox, firstboot e configuração do terminal
├── desktop/        # skel do Openbox/tint2/GTK + wallpaper (M3)
├── installer/      # fox-installer + persistência (M4)
├── branding/       # logo, arte ASCII, paleta de cores
├── docs/           # arquitetura, instalação, segurança, testes, decisões
├── scripts/        # build e sync de config (fonte única)
└── .github/        # CI: build da ISO + smoke tests de boot (BIOS/UEFI)
```

## 📚 Documentação

[Arquitetura](docs/architecture/ARCHITECTURE.md) ·
[Build](docs/installation/BUILD.md) ·
[Instalador](docs/installation/INSTALLER.md) ·
[Testes e evidências](docs/testing/TESTING.md) ·
[Segurança](docs/security/SECURITY.md) ·
[Decisões (ADR)](docs/decisions/) ·
[Identidade visual](branding/FOX.md)

## 🤝 Contribuindo

Mudanças pequenas, testáveis e documentadas. Nenhum segredo/token no repositório; testes destrutivos primeiro em VM; hardware real só com autorização explícita. Veja [CONTRIBUTING.md](CONTRIBUTING.md).

## 🔒 Segurança

Sem senha fixa, sem autologin, operações destrutivas com confirmação digitada e discos internos bloqueados por padrão no instalador. Relatos: [SECURITY.md](SECURITY.md).

---

<div align="center">

**Fox Linux** · MIT · feito com 🦊 e muito `lb build`

*Uma raposa que boota em 5 segundos (e espera ENTER em nenhuma).*

</div>
