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
| Build ISO | GitHub Actions (Debian container) | TESTADO | [Run 52082171934](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52082171934) — commit `2298cf7`, sucesso, ~7m28s, artefato `fox-linux-iso` + SHA256SUMS |
| Boot BIOS (QEMU) | VM | AUTOMATIZADO (no CI, aguardando execução) | Smoke test no workflow "Build ISO (M1)" |
| Boot UEFI (QEMU+OVMF) | VM | AUTOMATIZADO (no CI, aguardando execução) | Smoke test no workflow "Build ISO (M1)" |
| Boot BIOS hardware real | USB | NÃO TESTADO | - |
| Boot UEFI hardware real | USB | NÃO TESTADO | - |
| Checksum SHA256 | GitHub Actions | TESTADO (no build) | SHA256SUMS gerado no run 52082171934 |
| Tamanho ISO <= 1.5GB | GitHub Actions | TESTADO (no build) | Checado automaticamente no workflow |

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
