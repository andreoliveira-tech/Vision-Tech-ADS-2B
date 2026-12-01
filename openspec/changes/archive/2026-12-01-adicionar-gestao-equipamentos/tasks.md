# Tarefas arquivadas

Os estados refletem a revisão e os aceites registrados; consulte a documentação pública de progresso para as limitações de homologação.

- [x] 1.1 Conferir o schema da tabela e o contrato publicado da função de validação, sem consultar registros.
- [x] 1.2 Revisar os seis atributos, operações, vínculo obrigatório e decisão atual de bloqueio com OS; verificar coerência entre proposta, design e cenários.
- [x] 2.1 Preparar grupo e cinco endpoints XanoScript locais, sem duplicar tabela/função existentes; revisar mapeamentos e ordem de validação antes da escrita.
- [x] 2.2 Preparar consulta de dependências e DELETE que interrompe a operação em falha; documentar a referência provisória à tabela de OS e a impossibilidade de publicação atual.
- [x] 2.3 Documentar contratos HTTP propostos e recursos remotos necessários, distinguindo preparação de validação no runtime em documentação de evidências e no README do frontend.
- [x] 3.1 Implementar configuração externa e cliente HTTP de CRUD, com contratos estritos, uma tentativa por ação, timeout e redirecionamentos desativados; verificar com HTTP simulado.
- [x] 3.2 Implementar página Streamlit com campos nullable, carregamento para edição/exclusão, confirmação explícita, recuperação de resultados incertos e controles de DELETE desabilitados até validação explícita; verificar por AppTest.
- [x] 3.3 Executar suíte local com rede bloqueada, corrigir falhas e conferir regressão de Clientes; registrar resultados reais na documentação.
- [x] 3.4 Validar estrutura OpenSpec e referências locais; conferir preservação das onze Changes anteriores e ausência de alterações remotas.
- [x] 4.1 Resolver e verificar a consulta real de OS contra o schema aprovado, sem criar OS antecipadamente; validar XanoScript no contexto do dados de teste.
- [x] 4.2 Reconferir inventário e publicar apenas grupo, endpoints e função necessários, reutilizando os recursos existentes; confirmar as definições publicadas.
- [x] 4.3 Testar CRUD, rejeição sem escrita, bloqueio com OS e ausência sem dependências com dados de teste autorizadas; conferir persistência e não cascata.
- [x] 4.4 Revisar os contratos publicados e as evidências integradas para encerramento.
- [x] 5.1 Revisar proposta, design e spec para perfis funcionais, dependência atual de OS e limites de publicação.
- [x] 5.2 Proteger os cinco endpoints com auth Xano e guard colaborador antes do acesso a dados de negócio; validar sintaxe.
- [x] 5.3 Encaminhar Bearer da sessão em todo o CRUD e confirmações; tratar 401/403 sem perder recuperação de incerteza.
- [x] 5.4 Verificar regressão local de CRUD/exclusão e contratos de autenticação; preparar seleção revisável para publicação.
