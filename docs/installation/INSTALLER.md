# Instalador Fox USB

## Estado

**EM DESENVOLVIMENTO** — especificação definida; implementação pendente (M4-M6).

## Modalidades

### 1. Fox USB Persistente (M4) — IMPLEMENTADO

```bash
fox-installer persist [--iso ARQUIVO.iso] /dev/sdX
# ou, dentro do Fox Linux booted de USB:
fox installer
```

- Grava a ISO (ou clona o próprio USB de boot, com `--iso` omitido em sistema live) no ALVO e adiciona partição ext4 com label `fox` e `persistence.conf` (`/ union` — persiste tudo: arquivos, configs, pacotes).
- O boot padrão já inclui `persistence persistence-label=fox`: USB criado pelo instalador persiste automaticamente; ISO "pura" (sem volume `fox`) continua volátil.
- Segurança: exibe origem/destino (modelo, tamanho, by-id), recusa discos não-removíveis, recusa o próprio disco de boot, exige confirmação digitada (`SIM`), loga em `/var/log/fox-installer.log`.
- Serviço `fox-persistence.service` informa no console a cada boot: `persistência: ATIVA/INATIVA`.

### 2. Fox USB Completo (M5)
- Instalação tradicional em pendrive.
- Partições: BIOS Boot (quando necessário), ESP (FAT32), raiz Linux, dados opcional.
- Boot independente BIOS/UEFI.

### 3. Instalação no mesmo pendrive (M6)
- Requer boot em modo `toram` sem persistência montada.
- Verifica que o sistema não depende da mídia.
- Identifica dispositivo origem, exibe aviso, exige confirmação digitada.
- Interrompe se qualquer verificação falhar.

## Segurança obrigatória

- Identificar discos por atributos estáveis (`/dev/disk/by-id`, tamanho, modelo, removível).
- Diferenciar USB removível de discos internos; **nunca** selecionar disco interno por padrão.
- Exibir origem/destino claramente antes de qualquer ação.
- Confirmação digitada para operações destrutivas.
- Verificar espaço, erros de escrita e integridade.
- Registrar logs.
- Não executar `dd`/`mkfs`/`parted`/`sfdisk` sem validação de destino e autorização.

## Fluxo M6 (resumo)

1. Boot com `toram`, sem persistência.
2. Verificar memória e dependências.
3. Confirmar que arquivos do instalador estão acessíveis.
4. Identificar USB origem e desmontar/liberar.
5. Mostrar modelo/capacidade/partições e aviso de perda total.
6. Exigir confirmação digitada.
7. Instalar, verificar integridade e bootloader.
8. Reportar conclusão.

## Testes

- Primeiro em discos virtuais (QEMU).
- Hardware real somente com autorização explícita do usuário.
