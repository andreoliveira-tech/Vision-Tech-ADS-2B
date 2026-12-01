# Proposal





## Estado atualizado das dependências (2026-11-13)

As tabelas Técnico/OS, os guards e os grupos já estão publicados. A etapa 06 tem
os Grupos 1–4 concluídos; o perfil é resolvido por `user_application_profile` e o
vínculo por `user_tecnico`, mantendo `user.role=admin/member` intacto. As referências
abaixo à inexistência dessas estruturas ou à extensão de `user` são históricas e
foram substituídas pela arquitetura aprovada. Os endpoints de negócio e a
integração Streamlit desta Change continuam pendentes, assim como concorrência e
rollback do provisionador. Ver [estado e plano](../../../docs/progresso-mvp.md).

## Decisão aprovada: uma única assistência técnica (2026-11-13)

O MVP atende uma única assistência técnica. Clientes, Equipamentos, Técnicos,
Ordens de Serviço e Serviços pertencem ao mesmo ambiente operacional, compartilhado
pelos usuários funcionalmente autorizados. Não há isolamento entre empresas neste
MVP. A tabela `tecnico` não possui `account_id` por essa decisão; os quatro endpoints
da etapa 07 permanecem inalterados e a gestão exige autenticação Xano válida e
perfil funcional `colaborador` no backend.



Esta atualização é documental: não modifica endpoints, tabelas, usuários ou dados,
nem comprova integração remota, concorrência ou rollback por falha de banco.

## Why



## What Changes

- Criar no Xano a entidade Técnico usando somente os campos definidos pelo professor: `id_tecnico`, `nome`, `especialidade`, `telefone` e `email`.
- Disponibilizar cadastro, listagem, consulta e atualização de técnicos por APIs Xano protegidas para colaboradores.
- Criar módulo Streamlit para colaboradores gerenciarem os campos do cadastro Técnico.
- Para o MVP, tratar `nome`, `especialidade`, `telefone` e `email` como obrigatórios; validar o formato de `email`, sem impor unicidade.
- Usar os perfis funcionais `colaborador` e `tecnico`; exigir token Xano e autorização de colaborador nas APIs. O provisionamento de contas será restrito a responsável autorizado.
- Não incluir credenciais, perfil de login ou atributos adicionais na entidade Técnico.
- Adiar exclusão de técnicos até que a entidade Ordem de Serviço e sua integridade referencial existam; não permitir exclusão que possa deixar OS órfã.

Fora do escopo: implementar login e provisionamento de usuários, alterar perfis, usuários ou endpoints de autenticação existentes, associação persistida entre conta e técnico, criação de Ordens de Serviço ou Serviços, painel do técnico e publicação remota. Os endpoints locais dependem de implementação autorizada dos perfis e provisionamento na Change de autenticação.

## Capabilities

### New Capabilities

- `gestao-tecnicos`: cadastro, listagem, consulta e atualização da entidade Técnico, mantendo os campos do modelo global e o acesso restrito a colaboradores autenticados.

### Modified Capabilities

Nenhuma. As capacidades especificadas atualmente cobrem Clientes e acesso individual do Técnico; esta Change define uma nova capacidade de gestão da entidade Técnico.

## Impact
