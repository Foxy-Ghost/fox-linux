# CI workflows

Os arquivos de workflow do GitHub Actions estão aqui porque o token atual do `gh` não tem escopo `workflow` (o push em `.github/workflows/` foi rejeitado).

Para ativar o CI:
1. Reautentique o `gh` com escopo `workflow`: `gh auth refresh -h github.com -s workflow`
2. Mova os arquivos:
   - `ci/workflows/validate.yml` -> `.github/workflows/validate.yml`
   - `ci/workflows/build-iso.yml` -> `.github/workflows/build-iso.yml`
3. Faça commit e push.

Depois disso, o workflow **Build ISO (M1)** pode ser executado manualmente (Actions > Build ISO (M1) > Run workflow) para gerar a ISO em contêiner Debian isolado e publicar os artefatos (ISO + SHA256SUMS).
