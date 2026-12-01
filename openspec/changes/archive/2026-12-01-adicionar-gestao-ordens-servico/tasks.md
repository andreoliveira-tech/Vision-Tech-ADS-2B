# Tarefas arquivadas

Os estados refletem a revisão e os aceites registrados; consulte a documentação pública de progresso para as limitações de homologação.

- [x] 1.1 Criar `ordem_servico` com os oito campos originais, os cinco status exatos, ID nativo gerado e FKs para Técnico/Equipamento; verificar o esquema com o validador XanoScript e teste estático dos campos.
- [x] 1.2 Alinhar as definições locais à decisão arquitetural posterior: preservar user.role=admin/member e resolver perfil/vínculo por user_application_profile e user_tecnico, sem campos funcionais em user nem alteração de signup.
- [x] 1.3 Implementar função que valida existência de Equipamento e Técnico antes de escrita; verificar por teste estático as consultas e precondições de ambos os IDs, sem executar gravações remotas.
- [x] 2.1 Implementar POST, GET lista, GET por ID e PUT completos para colaborador; validar token/perfil no backend, refs, ID preservado e ausência de DELETE por testes de contrato e validação XanoScript.
- [x] 2.2 Implementar GET das próprias OS, GET por ID restrito e PATCH somente de status para técnico; derivar técnico de `$auth.id`, filtrar cada operação por `id_tecnico` e negar OS alheia; validar fonte e sintaxe, mantendo a associação remota pendente.
- [x] 2.3 Cobrir contratos permitidos e negados, incluindo perfil sem autorização, vínculo ausente, FKs inexistentes, status fora dos cinco valores e tentativa de outro técnico; usar testes estáticos locais sem registros reais ou execução remota.
- [x] 3.1 Implementar cliente HTTP Bearer e configuração externa; testar URL inválida/ausente, respostas, erros 401/403/404 e ausência de token sem HTTP.
- [x] 3.2 Implementar página Streamlit para CRUD permitido a colaboradores, com IDs protegidos e campos originais; testar cadastro, lista vazia, consulta, atualização e ausência de exclusão via AppTest.
- [x] 3.3 Documentar rotas, payloads, dependências de autenticação e limites de integração em documentação de evidências; conferir exemplos contra os XanoScripts locais.
- [x] 4.1 Executar a suíte local após a revisão final (102 testes), validador XanoScript (13 arquivos válidos) e validação estrita do OpenSpec; revisar que Clientes/Equipamentos e dados remotos não foram alterados.
- [x] 4.2 Integrar e validar em ambiente autorizado após publicação das tabelas, perfis e vínculo técnico; testar colaborador, técnico atribuído, técnico alheio e anônimo sem alterar registros existentes.
- [x] 5.1 Renovar campos de edição a cada carregamento de OS e descartar lista antiga antes de consultar novamente.
- [x] 5.2 Consumir o carregamento antes de atualizar e exigir recarga após resposta incerta, falha de confirmação ou rejeição; sem reenvio implícito.
- [x] 5.3 Cobrir correções e cenários negativos por testes locais com rede bloqueada.
- [x] 5.4 Preparar seleção exclusiva de sete endpoints, conferir hashes, fontes e dependências reutilizadas; apresentar preview local sem push ou consultas.
- [x] 5.5 Documentar a proteção necessária em Clientes, sem modificar seus endpoints nesta etapa.
- [x] 6.1 Identificar e validar localmente mecanismo XanoScript para conferir as chaves do corpo bruto antes de `db.edit`; manter auth, vínculo e contrato existente, sem aceitar como prova somente sintaxe ou mocks.
- [x] 6.2 Preparar seleção de UPDATE apenas do PATCH, revisão de impacto e preview para aprovação específica, preservando os recursos e dados existentes.
- [x] 6.3 Após autorização específica, publicar e homologar com requisições reais o PATCH válido e a rejeição de campo adicional, conferindo estado dos dados de teste e negações de acesso; registrar evidências e interromper em divergência.
