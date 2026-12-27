# Decisão: Decisões oficiais do prompt mestre

- **Data:** 2026-12-27
- **Decisão:** Adotar as decisões oficiais do prompt mestre Fox Linux.
- **Problema:** Definir base técnica e escopo da v1.
- **Alternativas consideradas:** Outras bases (Ubuntu/Arch), outros desktops, ARM64, Secure Boot na v1.
- **Solução escolhida:** Debian 13 (Trixie) AMD64, Live+toram, console padrão, Openbox opcional, instalador próprio USB, sem Secure Boot na v1, sem Fox AI até M6.
- **Justificativa:** Estabilidade, compatibilidade de hardware x86_64, reprodutibilidade com live-build, leveza.
- **Impacto:** Estrutura de build baseada em live-build; marcos M1-M6.
- **Testes necessários:** Boot BIOS/UEFI, RAM/toram, rede, instalador, persistência, checksum.
