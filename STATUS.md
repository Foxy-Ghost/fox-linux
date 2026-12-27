# STATUS — Fox Linux

**Data:** 2026-12-27  
**Marco atual:** M1 — ISO que inicializa em BIOS e UEFI  
**Estado geral:** EM DESENVOLVIMENTO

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
