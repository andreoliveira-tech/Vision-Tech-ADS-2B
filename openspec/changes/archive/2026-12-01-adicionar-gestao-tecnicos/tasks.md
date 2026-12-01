# Tarefas arquivadas

Os estados refletem a revisão e os aceites registrados; consulte a documentação pública de progresso para as limitações de homologação.

- [x] 1.1 Concluir a verificação de autorização de colaborador alinhada a acesso-tecnico-ordens-servico.
- [x] 1.2 Registrar a decisão aprovada pelo responsável para o MVP: `nome`, `especialidade`, `telefone` e `email` obrigatórios, email válido, sem unicidade; verificar mapeamento para os cinco campos do domínio.
- [x] 1.3 Confirmar que a ausência de DELETE nesta Change e a dependência de integridade Técnico–OS estão documentadas; verificar referências às dependências de identidade e painel.
- [x] 2.1 Criar tabela `tecnico` com os cinco campos do modelo e ID físico mapeado para `id_tecnico`; verificar XanoScript e correspondência integral ao modelo, sem atributos adicionais.
- [x] 2.2 Criar APIs locais autenticadas para POST, GET de lista, GET por identificador e PUT; verificar contratos de entrada/saída, guarda de colaborador e preservação do ID.
- [x] 2.3 Adicionar testes/validações locais dos contratos de API para cadastro, lista vazia, consulta existente/inexistente, atualização e guarda de autorização; verificar que DELETE não foi criado.
- [x] 2.4 Documentar rotas, campos, autenticação e dependências do backend; verificar exemplos contra as definições XanoScript e não declarar publicação sem evidência.
- [x] 3.1 Implementar configuração externa e cliente HTTP de Técnicos autenticado; verificar URL ausente/inválida, envio de token e validação estrita das respostas com transporte simulado.
- [x] 3.2 Implementar página Streamlit para cadastrar, listar, consultar e atualizar Técnicos; verificar que apresenta somente os campos do domínio, preserva o ID e respeita falhas de autorização.
- [x] 3.3 Adicionar testes da interface e documentar configuração/uso; verificar fluxos permitidos, sessão expirada, acesso negado, campos e ausência de ação de exclusão.
- [x] 4.1 Verificar backend e Streamlit integrados em ambiente autorizado; testar acesso de colaborador e rejeição de técnico/usuário anônimo sem consultar ou alterar registros não autorizados.
- [x] 4.2 Revisar diff, contratos e documentação contra documentação de evidências; verificar que nenhuma entidade ou atributo além dos cinco definidos foi adicionado.
- [x] 4.3 Registrar evidências de execução real, manter tarefas sem comprovação abertas e arquivar somente após critérios remotos aprovados; verificar que publicação não ocorreu sem autorização específica.
- [x] 5.1 Preparar roteiro revisável de cenários, identidades, payloads, dados de teste, orçamento, evidências e interrupção; sem executar chamadas reais.
- [x] 5.2 Preparar e verificar localmente executor de homologação com transporte real serializado, intervalo mínimo, limites de destino/método/chamadas, proteção de segredos e interrupção sem retry; necessário antes do grupo E, sem alterar código do produto.
- [x] 5.3 Executar grupo A autorizado: reconferir destino, URLs, definições, identidades e dados de teste; até dez chamadas somente leitura.
- [x] 5.4 Reconciliar o alcance funcional do grupo B com evidências de cadastro e autenticação obtidas em lotes distintos; não se declara execução literal em lote único.
- [x] 5.5 Executar grupo C autorizado: testar quatro rotas para anônimo/técnico/sem perfil e token inválido com conferência de preservação; até 26 chamadas.
- [x] 5.6 Executar grupo D autorizado: rejeições de entrada, preservação de ID, atualização válida e inexistente.
- [x] 5.7 Executar grupo E autorizado pelo portal real: três perfis, dados de teste B, troca de cadastro, confirmação de edição e navegação negada.
- [x] 5.8 Reconciliar grupo F pelas evidências existentes de dados de teste, dados de teste, perfis/vínculos e definições; responsável aceitou expressamente auditoria parcial.
