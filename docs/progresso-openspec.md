# Progresso OpenSpec

Gestão de Ordens de Serviço, Gestão de Equipamentos e Gestão de Técnicos foram arquivadas após revisão e aceite das limitações. Permanecem quatro changes ativas, com 22 tarefas pendentes: acesso técnico às ordens, exclusão segura de ordens, exclusão segura de técnicos e integridade concorrente nas exclusões.

As exclusões seguras e as garantias de concorrência permanecem abertas; implementação local não equivale a publicação ou homologação.

## Limitações de homologação aceitas

- Equipamentos: falha ou retorno inválido da consulta de dependências não foram homologados diretamente no runtime; testes simulados não executam XanoScript. A auditoria integrada tem ressalva temporal, sem prova de causalidade individual dos eventos.
- Técnicos: auditoria parcial, sem comprovação de completude histórica, correlação individual ou origem dos eventos posteriores; identidades foram testadas em lotes distintos, sem execução literal do roteiro em lote único.
- Ordens: identificadores positivos inexistentes, colisão entre identificadores do corpo e da rota e fornecimento de identificador no cadastro não foram homologados remotamente. Cadastro pela interface e mudança efetiva de status após a correção também não foram demonstrados remotamente. A avaliação combinou inspeção do código, testes locais e evidências reais existentes.
- Acesso técnico: vínculo com cadastro de técnico inexistente não foi homologado diretamente; a mudança efetiva de status foi demonstrada antes da correção, enquanto o PATCH válido posterior manteve o mesmo status.
