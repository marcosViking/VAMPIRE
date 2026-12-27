# Registro de riscos

| Risco | Impacto | Mitigação |
|---|---|---|
| Engine escolhida sem protótipo | Retrabalho e custo | ADR-0001 e protótipo Godot 4.8 |
| Multiplayer sem autoridade de servidor | Trapaça e inconsistência | Servidor valida estado crítico; gameplay 0.2.0 permanece single-player |
| Escopo de cinco mapas antes da fatia vertical | Atraso e desperdício | Validar sistemas compartilhados na arena compacta |
| Assets sem licença rastreada | Risco legal | Manifesto de origem e licença; bloquear itens não autorizados |
| Dependência acidental do MestreRPG | Acoplamento indevido | Reimplementar contratos no runtime próprio |
| Falta de CI e revisão | Regressões | Actions fixadas em SHA, testes e revisão independente |
| Save local com schema evoluindo | Perda/incompatibilidade de progresso | Versionar schema e rejeitar formatos desconhecidos |
| IA sem navegação avançada | Inimigos podem contornar mal obstáculos | Arena compacta; introduzir NavigationAgent3D quando mapa exigir |
| Combate com valores iniciais | Balanceamento ruim | Ajustar parâmetros por playtest e telemetria, não por suposição |
| Ausência de hardware-alvo | Performance desconhecida | Benchmark Mobile/Compatibility na mesma cena e no mesmo equipamento |
