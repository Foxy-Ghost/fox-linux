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

| Teste | Resultado |
|---|---|
| Root autenticado | NÃO TESTADO |
| Senha incorreta recusada | NÃO TESTADO |
| Bash + prompt Fox | NÃO TESTADO |
| UTF-8/ABNT2 | NÃO TESTADO |
| Ethernet | NÃO TESTADO |
| Wi-Fi (nmtui) | NÃO TESTADO |
| `fox` comandos | NÃO TESTADO |
| toram + remoção do USB | NÃO TESTADO |
| Consumo de memória | NÃO TESTADO |

## M3 — Desktop (opcional)

| Teste | Resultado |
|---|---|
| Openbox inicia (startx) | NÃO TESTADO |
| Menu/barra funcionam | NÃO TESTADO |
| Retorno ao console | NÃO TESTADO |

## M4 — Persistência

| Teste | Resultado |
|---|---|
| Criar USB persistente | NÃO TESTADO |
| Arquivo/config/pacote preservados após reboot | NÃO TESTADO |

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
