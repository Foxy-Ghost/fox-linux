# STATUS — Fox Linux

**Data:** 2026-12-27  
**Marco atual:** M1 — ISO que inicializa em BIOS e UEFI  
**Estado geral:** EM DESENVOLVIMENTO

## Atualização (2026-12-31)

- **Build da ISO no CI: EXECUTADO COM SUCESSO.** Run
  [52082171934](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52082171934)
  (commit `2298cf7`, workflow "Build ISO (M1)", ~7m28s, contêiner `debian:trixie`).
  ISO publicada como artefato `fox-linux-iso` com SHA256SUMS.
- A execução anterior (run [52081893858](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52081893858), commit `2e4ac7e`) falhou; corrigida no commit `2298cf7` ("Corrigir compressão da imagem live").
- **Boot BIOS e UEFI VALIDADOS no QEMU (CI).** Run
  [52922317227](https://github.com/Foxy-Ghost/fox-linux/actions/runs/52922317227):
  os dois smoke tests bootam a ISO completa até "foxlinux login:" no console
  serial. Causa raiz do primeiro fracasso corrigida: menus com `timeout 0`
  esperavam ENTER para sempre (isolinux e GRUB) — auto-boot de 5s agora.
- Deduplicação de arquivos concluída: fontes únicas em `build/` e `fox-terminal/`; `config/` do live-build é gerado por `scripts/build/sync-config.sh`.
- Pendência atual: validar boot em hardware real (BIOS e UEFI) — depende de ação manual.

## Atualização (2027-01-02 — M4 em desenvolvimento)

- **M4 iniciado:** `fox-installer persist` (instalador de USB persistente com
  todas as salvaguardas do INSTALLER.md), bootappend com
  `persistence persistence-label=fox`, serviço de status no boot e smoke test
  de boot duplo no CI.
- M3 mergeado (`cc110c5`): desktop Openbox + tema Fox no ISO (997 MB,
  pacotes validados no CI).

## Atualização (2027-01-01 — M2 em desenvolvimento)

- **M2 iniciado:** fox-firstboot (senha de root obrigatória no primeiro login
  interativo), entrada `toram` nos menus BIOS/UEFI, smoke test de toram no CI,
  `fox version` lendo `/etc/os-release` e `fox network` sugerindo `nmtui`.
- Rede (NetworkManager/wpa_supplicant/nmtui) já vem no ISO desde o M1/M2.
- Pendências M2: validação manual de senha root, Wi-Fi e remoção do USB no
  hardware de referência.

## O que foi feito (nesta sessão)

- Repositório `fox-linux` criado e estrutura inicial organizada.
- Documentação base criada (README, ARCHITECTURE, INSTALLER, BUILD, TESTING, SECURITY, CHANGELOG, ROADMAP, STATUS).
- Decisões oficiais do prompt mestre registradas em `docs/decisions/`.
- Configuração inicial do Fox Terminal criada (`fox-terminal/configuration/bashrc.fox.sh`) com tema escuro/laranja, prompt personalizado, cores para `ls`/`grep`/`ip`, banner ASCII.
- Esqueleto de configuração live-build e listas de pacotes iniciais criados (não validados por build ainda).
- Workflow de CI (validação de shell/config) adicionado.
- Estado anterior (`~/FoxLinux/`) **NÃO VERIFICADO** neste ambiente (caminho não acessível aqui).

## O que falta (M1)

- [ ] Confirmar/ajustar configuração live-build para Debian 13 (trixie) em ambiente isolado.
- [ ] Validar lista de pacotes e hooks (locale/teclado, usuário root, branding).
- [ ] Construir ISO em ambiente isolado (GitHub Actions ou Debian Builder).
- [ ] Testar boot BIOS (QEMU/OVMF não aplicável a BIOS) e UEFI (OVMF) em VM.
- [ ] Testar boot em hardware real (BIOS/UEFI, USB 2.0/3.0).
- [ ] Gerar SHA256SUMS e publicar artefato/release de teste.
- [ ] Registrar evidências em `docs/testing/`.

## Bloqueios / pendências

- Build da ISO não executado neste ambiente (ferramentas live-build/debootstrap e ambiente isolado Debian necessários). Build deve ocorrer via GitHub Actions ou builder Debian isolado.
- Testes em hardware real dependem de ação manual do usuário (NÃO TESTADO).
- Estado do projeto anterior em `~/FoxLinux/` não inspecionado (NÃO VERIFICADO).

## Próximo passo

1. Validar sintaxe dos scripts/hooks localmente.
2. Subir estrutura ao GitHub.
3. Configurar/rodar workflow de build em ambiente Debian isolado para gerar ISO de teste do M1.
4. Testar ISO em QEMU (BIOS/UEFI) e registrar resultado.
