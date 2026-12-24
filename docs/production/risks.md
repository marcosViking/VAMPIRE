# Registro inicial de riscos

| Risco | Impacto | Mitigação inicial |
|---|---|---|
| Engine escolhida sem protótipo | Retrabalho e custo | ADR-0001 e protótipo comparável |
| Multiplayer sem autoridade de servidor | Trapaça e inconsistência | Servidor autoritativo para estado crítico |
| Escopo de cinco mapas antes da fatia vertical | Atraso e desperdício | Validar sistemas compartilhados primeiro |
| Assets sem licença rastreada | Risco legal | Manifesto de origem e licença |
| Dependência acidental do MestreRPG | Acoplamento indevido | Reimplementar contratos no runtime próprio |
| Falta de CI e revisão | Regressões | Checks e fluxo de PR |