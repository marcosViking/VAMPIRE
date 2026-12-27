# Visão de arquitetura

## Estado
Arquitetura inicial, independente de engine e sujeita a ADRs antes da implementação do runtime.

## Limites
- **Cliente de jogo:** câmera, apresentação, input, animação, áudio, VFX e interação local.
- **Domínio do jogo:** regras, atributos, recursos, combate, progressão, entidades e contratos sem dependência obrigatória da engine.
- **Backend:** identidade, sessões, estado persistente e autoridade multiplayer, a definir em ADRs próprias.
- **Conteúdo e assets:** modelos, rigs, animações, áudio, UI, textos e manifests com origem/licença registrada.
- **Ferramentas e qualidade:** importação, validação, testes, profiling e pipeline de build.

## Princípios
1. O cliente solicita ações; não decide resultados críticos no multiplayer.
2. O backend valida dano, sangue, cooldowns, inventário, progressão e persistência.
3. Contratos de domínio são versionados antes de sincronizar estado entre clientes.
4. Dados persistentes são alterados por operações transacionais e auditáveis.
5. Engine, transporte de rede, banco e hospedagem são decisões substituíveis enquanto não aprovadas.

## Fluxo de ação multiplayer
Input do jogador → validação local de formato → comando ao servidor → autorização e validação de regras → persistência/atualização autoritativa → evento de resultado → atualização de clientes.

## Não objetivos desta fundação
Nenhum servidor de produção, protocolo de rede, banco, cena ou runtime de engine é implementado nesta PR.