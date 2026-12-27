# Registro de riscos — migração Unreal

| Risco | Impacto | Mitigação |
|---|---|---|
| Engine/toolchain ainda não compilados no ambiente real | Erros UHT/UBT podem passar despercebidos pela CI estática | Compilar Editor e Game no runner Windows com Unreal 5.9; anexar logs |
| Hardware abaixo do recomendado para Lumen/Nanite | Editor lento, baixa taxa de quadros e limitações gráficas | Definir perfis Low/Medium/High/Epic, fallback e benchmark |
| Máquina de desenvolvimento incompatível | Falha ao iniciar Editor ou compilar | Validar Windows e Visual Studio conforme a matriz UE 5.9 |
| Assets sem licença rastreada | Risco legal e remoção de conteúdo | Manter ASSET-REGISTER e bloquear assets sem procedência/licença |
| Migração parcial de gameplay | Mecânicas inconsistentes entre referência Godot e runtime Unreal | Portar contratos, testar comportamento e preservar legado até paridade |
| IA inimiga simplificada | Inimigos atravessam obstáculos e não usam tática | Evoluir perseguição direta para AIController, NavMesh e Behavior Tree |
| Arte genérica/procedural apresentada como final | Qualidade visual abaixo do esperado | Exigir assets artísticos, materiais, rigs, animações e revisão manual |
| Multiplayer sem autoridade do servidor | Trapaça e inconsistência | Servidor valida estado crítico; cliente atual permanece single-player |
| Campanha ainda não portada | Conteúdo não disponível na versão Unreal | Migrar cinco regiões/quinze missões para Data Assets e testes |
| Save sem migração de schema | Perda/corrupção de dados entre versões | Schema versionado, validação estrita e testes de migração |
| Dependência acidental do MestreRPG | Acoplamento indevido | Reimplementar contratos no runtime próprio |
| CI sem Unreal instalado | Checks estáticos podem ser confundidos com compilação | Separar jobs Node/legado e build nativo; nunca declarar fonte validada como compilada |

## Gates externos

- Instalação autorizada de Unreal Engine 5.9 e toolchain.
- Assets/plugins com origem e licença verificadas.
- Avaliação de direitos de marcas, cenário e elementos identificadores.
- Benchmark/homologação manual em hardware definido.
- Revisão independente e autorização explícita para merge/release.
