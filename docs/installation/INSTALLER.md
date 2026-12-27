# Instalador Fox USB

## Estado

**EM DESENVOLVIMENTO** — especificação definida; implementação pendente (M4-M6).

## Modalidades

### 1. Fox USB Persistente (M4)
- Mantém boot Live.
- Salva alterações em camada persistente (arquivos, configs, pacotes, rede).
- Compatível com persistência do live-boot.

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
