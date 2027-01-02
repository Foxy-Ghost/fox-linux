# TESTING — Fox Linux

## Regra

Nenhuma funcionalidade é marcada como testada sem evidência. Registrar data, ambiente, resultado e logs.

## Estados

- IMPLEMENTADO: código/config existe.
- TESTADO: executado com evidência.
- VALIDADO: passou nos critérios do marco.
- NÃO TESTADO / NÃO VERIFICADO: pendente.

## M1 — Boot

| Teste | Ambiente | Resultado | Evidência |
|---|---|---|---|
| Build ISO | GitHub Actions (Debian container) | TESTADO | [Run 52082171934](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52082171934) (build isolado) e [Run 52922317227](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52922317227) (build + smoke tests) — sucesso |
| Boot BIOS (QEMU) | VM | VALIDADO | [Run 52922317227](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52922317227) — smoke test: boot completo até "foxlinux login:" no console serial (log `serial-bios.log` no artefato `fox-linux-serial-logs`) |
| Boot UEFI (QEMU+OVMF) | VM | VALIDADO | [Run 52922317227](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52922317227) — smoke test: boot completo até "foxlinux login:" no console serial (log `serial-uefi.log` no artefato) |
| Boot BIOS hardware real | USB | NÃO TESTADO | - |
| Boot UEFI hardware real | USB | NÃO TESTADO | - |
| Checksum SHA256 | GitHub Actions | TESTADO (no build) | SHA256SUMS gerado em cada run do workflow |
| Tamanho ISO <= 1.5GB | GitHub Actions | TESTADO (no build) | Checado automaticamente no workflow (895 MB no run 52919850098) |

### Registro de boot (M1) — run 52922317227 (2026-12-31)

```
Data: 2026-12-31
Marco: M1
Teste: Smoke test de boot BIOS e UEFI (QEMU, TCG)
Ambiente: GitHub Actions, contêiner debian:trixie, QEMU 9.x (BIOS) + OVMF (UEFI)
Resultado: PASSOU (os dois)
Evidência: run 52922317227; logs seriais serial-bios.log / serial-uefi.log
  terminam em "foxlinux login:" após boot systemd completo
Observações: exige timeout de auto-boot nos menus (corrigido em cc31695;
  isolinux timeout 0 e GRUB sem timeout esperavam ENTER para sempre)
```

## M2 — Live/RAM/Rede/Terminal

| Teste | Resultado | Evidência |
|---|---|---|
| Root autenticado | IMPLEMENTADO (fox-firstboot); VALIDAÇÃO MANUAL PENDENTE | `fox-terminal/firstboot/fox-firstboot.sh` |
| Senha vazia recusada após definição | VALIDAÇÃO MANUAL PENDENTE | - |
| Bash + prompt Fox | VALIDAÇÃO MANUAL PENDENTE (banner verificado em shell local) | - |
| UTF-8/ABNT2 | VALIDAÇÃO MANUAL PENDENTE | - |
| Ethernet | VALIDAÇÃO MANUAL PENDENTE | - |
| Wi-Fi (nmtui) | VALIDAÇÃO MANUAL PENDENTE | - |
| `fox` comandos | IMPLEMENTADO; verificação em hardware pendente | `fox-terminal/commands/fox` |
| toram até o login | VALIDADO | [Run 53122710250](https://github.com/Foxy-Ghost/fox-linux/actions/runs/53122710250) — log `serial-toram.log`: `Copying whole medium to RAM` → boot completo até "foxlinux login:" |
| toram + remoção do USB | VALIDAÇÃO MANUAL PENDENTE | - |
| Consumo de memória | VALIDAÇÃO MANUAL PENDENTE | - |

## M3 — Desktop (opcional)

| Teste | Resultado | Evidência |
|---|---|---|
| Pacotes desktop na ISO | VALIDADO | [Run 53285602081](https://github.com/Foxy-Ghost/fox-linux/actions/runs/53285602081) — step "Check desktop packages": openbox/tint2/pcmanfm/lxterminal/xinit/feh presentes; ISO 997 MB |
| Openbox inicia (startx, usuário fox) | VALIDAÇÃO MANUAL PENDENTE | - |
| Menu/barra/wallpaper funcionam | VALIDAÇÃO MANUAL PENDENTE | - |
| Ações administrativas pedem sudo | VALIDAÇÃO MANUAL PENDENTE | - |
| Retorno ao console | VALIDAÇÃO MANUAL PENDENTE | - |
| fox: senha padrão trocada no 1º login | VALIDAÇÃO MANUAL PENDENTE | `fox-firstboot.sh` |

## M4 — Persistência

| Teste | Resultado | Evidência |
|---|---|---|
| `fox-installer persist` cria USB persistente | AUTOMATIZADO (no CI, aguardando execução) | Smoke test "persistência (M4)" (loop + ISO real) |
| USB resultante boota até o login | AUTOMATIZADO (no CI, aguardando execução) | Boot 1 do smoke test |
| Persistência preservada após reinício | AUTOMATIZADO (no CI, aguardando execução) | Boot 2: marcador escrito no boot 1 sobrevive |
| Recusa de disco interno | IMPLEMENTADO (RM≠1 aborta); teste unitário pendente | `installer/fox-installer` |
| Confirmação digitada exigida | IMPLEMENTADO; CI usa FOX_INSTALLER_ASSUME_YES | `installer/fox-installer` |
| Hardware real (pendrive) | VALIDAÇÃO MANUAL PENDENTE | - |

## M5/M6 — Instalação completa / mesmo USB

Pendente. Testes destrutivos apenas em VM primeiro; hardware real somente com autorização explícita.

## Modelo de registro

```
Data:
Marco:
Teste:
Ambiente (VM/hardware, BIOS/UEFI):
Resultado: PASSOU/FALHOU/NÃO TESTADO
Evidência (log/foto/checksum):
Observações:
```
