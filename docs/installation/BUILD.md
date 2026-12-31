# BUILD — Fox Linux

## Princípios

- Build **somente em ambiente isolado**: GitHub Actions ou contêiner/chroot Debian.
- **Nunca** executar `lb build` diretamente no Linux Mint do host.
- Não modificar bootloader/partições/swap do host.

## Dependências (ambiente Debian 13)

```bash
sudo apt-get update
sudo apt-get install -y \
  live-build debootstrap squashfs-tools xorriso \
  grub-pc-bin grub-efi-amd64-bin grub-efi-ia32-bin \
  mtools dosfstools isolinux syslinux-common \
  git ca-certificates curl
```

## Construir a ISO (dentro de contêiner Debian)

O caminho recomendado é o script auxiliar, que executa `lb config`, sincroniza as fontes (`build/`, `fox-terminal/`) em `config/` e roda `lb build`:

```bash
git clone https://github.com/Foxy-Ghost/fox-linux.git
cd fox-linux
./scripts/build/build-iso.sh
```

A ISO gerada é movida para `output/` acompanhada de `SHA256SUMS`.

> **Importante:** não rode `lb build` manualmente sem antes rodar
> `scripts/build/sync-config.sh` — as fontes vivem em `build/` e `fox-terminal/`,
> e o `config/` do live-build é sempre gerado por sincronização (não versionado).

## CI (GitHub Actions)

O workflow `.github/workflows/build-iso.yml` constrói a ISO em contêiner Debian e publica como artefato, com checksum. Veja também `validate.yml` para validações de sintaxe.

## Saída esperada

- `output/fox-linux-<versao>-amd64.hybrid.iso`
- `output/SHA256SUMS`
- logs em `output/logs/`

## Limites

- Tamanho máximo da ISO: **1.5 GB**.
- Compressão: balancear tempo/RAM/tamanho (zstd ou gzip conforme testes).

## Diagnóstico de falhas

- Verificar `build/live-build/` logs do live-build.
- Conferir listas em `build/package-lists/`.
- Validar hooks com `sh -n`.
- Verificar espaço em disco e memória do builder.
