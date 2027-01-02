#!/usr/bin/env sh
# Fox Linux — fox-firstboot (M2)
# Instalado em /etc/profile.d/fox-firstboot.sh pelo sync do live-build.
# Regra do projeto (docs/security/SECURITY.md): root SEM senha fixa;
# a senha é definida no primeiro uso, e nunca sai do repositório.

# Só shells interativos
case "$-" in
  *i*) ;;
  *) return 0 2>/dev/null || exit 0 ;;
esac

# Uma vez por sessão
if [ -n "${FOX_FIRSTBOOT_DONE:-}" ]; then
  return 0 2>/dev/null || exit 0
fi
FOX_FIRSTBOOT_DONE=1
export FOX_FIRSTBOOT_DONE

# Estado da senha de root: P = definida, NP = vazia, L = travada
fox_firstboot_root_state() {
  passwd -S root 2>/dev/null | awk '{print $2}'
}

_STATE="$(fox_firstboot_root_state)"

if [ "$(id -u)" -eq 0 ]; then
  if [ "${_STATE}" != "P" ]; then
    echo ""
    echo -e "\033[1;38;5;208m   /\\   /\\    \033[0;37mprimeiro acesso\033[0m"
    echo -e "\033[1;38;5;208m  ( o   o )   \033[0;37mdefina a senha de root\033[0m"
    echo ""
    echo "  O Fox Linux não vem com senha fixa. Por segurança, defina"
    echo "  agora a senha do root (obrigatório para continuar):"
    echo ""
    while ! passwd root; do
      echo ""
      echo "  Falha ao definir a senha — tente novamente."
      echo ""
    done
    echo ""
    echo "  Senha de root definida. Guarde-a bem."
    echo ""
  fi
else
  if [ "${_STATE}" != "P" ]; then
    echo ""
    echo "  Aviso: a senha de root ainda não foi definida neste sistema."
    echo "  Defina-a no primeiro acesso root com: passwd root"
    echo ""
  fi

  # Usuário live 'fox': o live-config cria com senha padrão 'live'
  # (hash 8Ab05sVQ4LLps). Exigir troca no primeiro login.
  _FOX_HASH="$(grep '^fox:' /etc/shadow 2>/dev/null | cut -d: -f2)"
  if [ "$(id -un)" = "fox" ] && [ "${_FOX_HASH}" = "8Ab05sVQ4LLps" ]; then
    echo ""
    echo "  Sua senha de usuário é a padrão ('live')."
    echo "  Defina uma senha própria agora:"
    echo ""
    while ! passwd; do
      echo ""
      echo "  Falha ao definir a senha — tente novamente."
      echo ""
    done
    echo ""
    echo "  Senha atualizada. Guarde-a bem."
    echo ""
  fi
fi

unset _STATE
