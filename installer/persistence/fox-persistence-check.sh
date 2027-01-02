#!/bin/sh
# fox-persistence-check — informa no boot se a persistência está ativa.
# Marcador em /var/lib/fox/persist-marker: se sobreviver a um reboot,
# a persistência está funcionando (mensagem FOX-PERSISTENCE-OK no console).
MARK="/var/lib/fox/persist-marker"

msg() { printf '\n[fox] %s\n\n' "$1" > /dev/console; printf '[fox] %s\n' "$1"; }

if [ -d /run/live/persistence ] && [ -n "$(ls -A /run/live/persistence 2>/dev/null)" ]; then
  if [ -e "$MARK" ]; then
    msg "persistência: ATIVA — arquivos preservados entre boots"
    printf 'FOX-PERSISTENCE-OK\n' > /dev/console
  else
    mkdir -p /var/lib/fox
    date > "$MARK"
    msg "persistência: ATIVA (primeiro boot com persistência)"
  fi
else
  msg "persistência: INATIVA — sessão volátil (alterações se perdem ao desligar)"
fi
