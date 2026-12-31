# Fox Linux — Identidade Visual

Tema: **escuro com destaque laranja**, inspirado na raposa.

## Paleta

| Papel | HEX | 256 cores | Uso |
|---|---|---|---|
| Laranja Fox (primária) | `#F97316` | `208` | Prompt, títulos, destaque principal |
| Gradiente topo (claro) | — | `220` | Orelhas do banner |
| Gradiente | — | `214` | Testa do banner |
| Gradiente (primária) | `#F97316` | `208` | Olhos/linha central do banner |
| Gradiente | — | `202` | Focinho |
| Gradiente base (escuro) | `#C2410C` | `166` | Queixo do banner |
| Branco suave (texto) | `#E7E5E4` | `7` | Texto comum do terminal |
| Azul (caminhos) | `#3B82F6` | `4` | `\w` no prompt |
| Fundo | `#0C0A09` | — | Consoles/wallpapers (tema escuro) |

## Logos ASCII

### Banner do terminal (gradiente, usado no `bashrc.fox.sh`)

```
   /\   /\      F O X   L I N U X
  /  \ /  \     sistema live de resgate
 |  (o o)  |
  \  \_/  /
   `-----'
```

Renderizado em gradiente laranja: orelhas `220` → queixo `166`.

### Mini raposa (referência; não usada no `/etc/issue`)

> O agetty processa escapes em `/etc/issue` e consome barras invertidas
> ("\ " desaparece) — arte com `\` não renderiza no prompt de login.
> O `/etc/issue` usa texto limpo; a raposa vive no banner do bash e no
> `/etc/motd` (renderizados sem processamento de escapes).

```
   /\   /\     Fox Linux
  ( o   o )    \n on \l
   \ \_/ /
    `---'
```

## Regras de uso

- Emoji 🦊 **não** renderiza no console do Linux (tty): use somente em
  terminais gráficos (Openbox/M3). No tty o glifo é `»`.
- Cores sempre via 256 cores (`\033[38;5;NNNm`) — não dependem de truecolor.
- Arte ASCII em caracteres puros (sem UTF-8 exótico) para renderizar em
  qualquer fonte de console.
- Futuro (M3): tema Openbox + tint2 com a mesma paleta; GRUB com fundo
  escuro e entradas em laranja.
