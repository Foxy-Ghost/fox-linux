# Arquitetura — Fox Linux

## Visão geral

Fox Linux é uma distribuição baseada no Debian 13 (Trixie), AMD64/x86_64, construída com `live-build`. O sistema roda como Live carregado em RAM, com console textual como interface padrão e Openbox opcional.

## Decisões base

| Item | Decisão |
|---|---|
| Base | Debian 13 (Trixie) |
| Arquitetura | amd64 (x86_64) |
| Boot | BIOS Legacy + UEFI (GRUB), Secure Boot desativado na v1 |
| Live | SquashFS + OverlayFS + tmpfs, opção `toram` |
| Init | systemd (conjunto mínimo de serviços) |
| Acesso | root, senha definida no primeiro uso (sem senha fixa) |
| Interface padrão | Console (Bash, Fox Terminal) |
| Desktop | Openbox opcional, início manual (`startx`) |
| Rede | NetworkManager + wpa_supplicant + iproute2 |
| Localidade | pt_BR.UTF-8, teclado ABNT2 |
| Tamanho ISO | <= 1.5 GB |

## Componentes

### Bootloader (M1)
- GRUB para BIOS Legacy e UEFI, gerado pelo live-build.
- Entradas: boot Live (padrão), boot com `toram` (M2 — carrega na RAM; USB pode ser removido), failsafe.
- Auto-boot após 5 segundos no menu (BIOS e UEFI).
- Opções não implementadas não aparecem como funcionais.

### Kernel e firmware (M1/M2)
- `linux-image-amd64` (Debian).
- Firmwares: amd-graphics, realtek, atheros e outros comuns (conforme licenciamento Debian).
- Sem kernel personalizado na v1.

### Initramfs / Live (M1/M2)
- `live-boot`/`live-config` do Debian Live.
- Detecta USB, localiza squashfs, verifica integridade, carrega para RAM com `toram`.
- Após `toram`, o sistema não depende da mídia de origem.

### Sistema de arquivos (M2/M4)
- SquashFS: base somente leitura.
- OverlayFS + tmpfs: camada gravável temporária (perde ao desligar).
- Persistência (M4): partição ext4 com label `fox` e `persistence.conf`
  (`/ union`), criada pelo `fox-installer persist` e ativada pelo bootappend
  padrão (`persistence persistence-label=fox`). Sem volume `fox`, o boot é
  idêntico ao volátil.

### Serviços (M2)
- systemd com serviços mínimos.
- NetworkManager para rede.

### Fox Terminal (M2)
- Bash com PS1 personalizado, banner ASCII, cores tema Fox.
- Comandos: `fox help|system|hardware|network|storage|installer|about|version`.
- Comandos executam ação real ou informam claramente "não implementado".
- `fox network` sugere `nmtui` para configurar Wi-Fi/Ethernet.

### fox-firstboot (M2)
- `/etc/profile.d/fox-firstboot.sh`: no primeiro login interativo de root, se a
  senha ainda não estiver definida, exige `passwd root` em loop até sucesso.
- Sem senha fixa, sem senha no repositório; senha vazia deixa de funcionar
  após a definição. Login não-root só recebe aviso.

### Desktop (M3, opcional)
- Openbox + tint2 + pcmanfm + lxterminal (`fox-desktop.list.chroot`).
- Usuário comum `fox` criado pelo live-config (`username=fox` no bootappend;
  grupo sudo). Sessão gráfica nunca como root; ações administrativas via sudo.
- Início manual: `startx` lê `/etc/skel/.xinitrc` (copiado ao criar o usuário)
  e executa `openbox-session`. Console continua principal.
- Tema Fox: `menu.xml` com comandos `fox`, tint2 escuro/laranja, GTK dark,
  wallpaper em `/usr/share/backgrounds/fox/`.
- fox-firstboot também troca a senha padrão do usuário `fox` no primeiro login.

### Instalador (M4-M6)
- `fox-installer`: modos persistente, completo, mesmo pendrive.
- Identifica discos por atributos estáveis; bloqueia discos internos por padrão.
- Confirmação digitada para ações destrutivas.

## Fluxo de boot (alvo)

1. Firmware (BIOS/UEFI) -> GRUB
2. GRUB carrega kernel + initramfs
3. live-boot localiza mídia Live, (opcional) copia para RAM (`toram`)
4. Monta SquashFS + OverlayFS
5. systemd inicia serviços mínimos
6. `fox-firstboot`/getty solicita definição/entrada de senha root (M2)
7. Shell Bash com Fox Terminal

## Segurança (resumo)

- Sem senha fixa, sem autologin.
- Instalador nunca formata disco interno automaticamente.
- Operações destrutivas exigem confirmação explícita e identificação do dispositivo.
- Ver detalhes em [../security/SECURITY.md](../security/SECURITY.md).
