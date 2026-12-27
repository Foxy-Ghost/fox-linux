# SECURITY — Fox Linux

## Modelo de segurança (v1)

- **Acesso Live:** root com senha definida no primeiro uso. Sem senha padrão/fixa. Sem autologin.
- **Desktop:** sessão gráfica roda como usuário sem privilégios; ações administrativas exigem autenticação.
- **Instalador:** operações destrutivas exigem confirmação digitada; discos internos bloqueados por padrão; destino identificado por atributos estáveis.
- **Segredos:** nenhum segredo/token/senha no repositório ou na ISO.

## Regras obrigatórias

- Não publicar credenciais no GitHub.
- Não armazenar senhas Wi-Fi em logs/scripts públicos.
- Não usar `dd`/`mkfs`/`parted` em dispositivos físicos sem validação e autorização explícita.
- Não sobrescrever RootFS/builder histórico sem autorização.
- Logs do instalador não devem conter senhas.

## Vulnerabilidades

Relate problemas de segurança de forma privada ao mantenedor (não abrir issue pública com exploit antes da correção). Quando houver canal público definido, será documentado aqui.

## Limitações conhecidas (v1)

- Secure Boot desativado (planejado).
- ISO de teste M1 pode não ter fluxo completo de senha de primeiro boot (será implementado no M2).
