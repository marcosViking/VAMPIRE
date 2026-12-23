# Configurações recomendadas do GitHub

## Proteção de main
Configurar ruleset ou branch protection para exigir:
- Pull Request antes de integrar.
- CI obrigatória e atualizada para o último SHA.
- Bloqueio de force-push e exclusão da branch.
- Revisão antes do merge, conforme tamanho da equipe.
- Resolução de conversas e checks obrigatórios.

## Actions
- Permissões mínimas por workflow.
- Actions de terceiros revisadas e versões fixadas conforme política do projeto.
- Segredos apenas no escopo estritamente necessário.
- Evitar executar código não confiável com credenciais privilegiadas.

## Observação
Esta PR adiciona o workflow de CI, mas não altera automaticamente rulesets, secrets, permissões administrativas ou configurações de segurança da conta.