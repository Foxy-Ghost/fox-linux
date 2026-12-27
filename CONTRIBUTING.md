# Contribuindo com o Fox Linux

## Princípios

- Mudanças pequenas, testáveis e documentadas.
- Não incluir segredos, tokens ou dados pessoais.
- Não adicionar binários grandes (ISOs/imagens) no Git; use Releases/Artifacts.
- Testes destrutivos apenas em VM; hardware real somente com autorização explícita.

## Fluxo

1. Crie uma branch.
2. Faça commits pequenos e descritivos.
3. Valide scripts (`sh -n`, shellcheck).
4. Atualize documentação e STATUS.md quando aplicável.
5. Abra PR descrevendo o que foi testado (ou marque como NÃO TESTADO).
