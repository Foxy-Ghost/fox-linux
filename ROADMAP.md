# ROADMAP — Fox Linux

## Marco M1 — ISO que inicializa em BIOS e UEFI (EM DESENVOLVIMENTO)
- [x] Estrutura do repositório e documentação base
- [x] Decisões oficiais registradas
- [ ] Configuração live-build validada (Debian 13 trixie, amd64)
- [ ] Hooks de locale/teclado/branding funcionais
- [ ] Build de ISO em ambiente isolado (CI)
- [ ] Boot BIOS em QEMU — VALIDADO
- [ ] Boot UEFI em QEMU (OVMF) — VALIDADO
- [ ] Boot em hardware real (BIOS/UEFI) — VALIDADO
- [ ] SHA256SUMS publicado

**Critério de aprovação:** ISO inicia até o console em BIOS e UEFI no QEMU e no hardware real, com checksum. ISO do M1 é de teste (sem proteção de root completa).

## Marco M2 — Root, rede, RAM e terminal (EM DESENVOLVIMENTO)
- [x] Acesso root com senha definida no primeiro uso (`fox-firstboot`, sem senha fixa)
- [x] Fox Terminal (`fox help/system/hardware/network/storage/installer/about/version`)
- [x] Rede: NetworkManager + wpa_supplicant + nmtui (no ISO; `fox network` sugere `nmtui`)
- [x] Toram: entrada "toram" nos menus BIOS/UEFI + smoke test no CI
- [ ] Testes de Live/RAM aprovados (toram validado no CI; senha root e Wi-Fi exigem hardware real)

**Critério de aprovação:** boot toram chega ao login no CI; senha de root definida no primeiro login interativo e login com senha vazia recusado depois; Wi-Fi/Ethernet funcionais via `nmtui` no hardware de referência.

## Marco M3 — Desktop opcional (EM DESENVOLVIMENTO, não bloqueia M4)
- [x] Openbox + tint2 + pcmanfm + lxterminal (no ISO; lista `fox-desktop`)
- [x] Início manual (`startx`) como usuário comum (`fox`, criado pelo live-config)
- [x] Tema Fox: menu Openbox com comandos `fox`, tint2 escuro/laranja, GTK dark, wallpaper da raposa
- [ ] fox-firstboot troca a senha padrão do usuário `fox` no primeiro login
- [ ] Testes do desktop aprovados (CI valida presença dos pacotes; sessão exige hardware real)

**Critério de aprovação:** `startx` como usuário `fox` abre Openbox com tint2, wallpaper e menu funcionais; ações administrativas exigem sudo; console continua sendo a interface principal.

## Marco M4 — Persistência (EM DESENVOLVIMENTO)
- [x] Instalador Fox USB Persistente (`fox-installer persist`)
- [x] Partição de persistência compatível com live-boot (label `fox`, `persistence.conf`)
- [x] Boot com `persistence persistence-label=fox` no bootappend padrão
- [x] Serviço de status: informa no console se a persistência está ativa
- [ ] Persistência preservada após reinício (BIOS/UEFI) — CI valida com 2 boots; hardware real pendente

**Critério de aprovação:** `fox-installer persist` cria USB que boota e preserva arquivos entre reinícios; CI valida com boot duplo (marcador persiste); teste em pendrive real pendente de autorização.

## Marco M5 — Instalação completa (PLANEJADO)
- [ ] Instalador Fox USB Completo
- [ ] Boot independente BIOS/UEFI, sistema gravável

## Marco M6 — Instalação no mesmo pendrive (PLANEJADO)
- [ ] Fluxo seguro com toram + verificações + confirmação digitada
- [ ] Proteção contra sobrescrita acidental / discos internos
- [ ] Testes críticos em VM e depois em pendrive real (com autorização)

## Pós-M6 (PLANEJADO)
- [ ] Fox AI (fora do escopo até M6 concluído)
- [ ] Secure Boot (futuro)
