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

## Marco M2 — Root, rede, RAM e terminal (PLANEJADO)
- [ ] Acesso root com senha definida no primeiro uso (sem senha fixa)
- [ ] Fox Terminal (`fox help/system/hardware/network/storage/installer/about/version`)
- [ ] Rede: NetworkManager + wpa_supplicant + nmtui
- [ ] Toram: sistema carrega na RAM e USB pode ser removido
- [ ] Testes de Live/RAM aprovados

## Marco M3 — Desktop opcional (PLANEJADO, não bloqueia M4)
- [ ] Openbox + tint2 + pcmanfm + terminal gráfico leve
- [ ] Início manual (`startx`), sessão gráfica sem root
- [ ] Tema Fox (escuro/laranja)

## Marco M4 — Persistência (PLANEJADO)
- [ ] Instalador Fox USB Persistente
- [ ] Persistência preservada após reinício (BIOS/UEFI)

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
