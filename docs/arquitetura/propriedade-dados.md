# BusinessFlow AI — Propriedade dos Dados

## 1. Objetivo

Definir responsabilidades lógicas
sobre os dados empresariais.

## 2. Estratégia

Utilizar inicialmente PostgreSQL
como infraestrutura compartilhada.

Cada módulo deverá controlar
as operações sobre seus dados.

## 3. Catálogo preliminar

| Módulo | Dados candidatos |
|---|---|
| identity | users, sessions |
| companies | companies |
| employees | memberships |
| authorization | roles, permissions, role_permissions, membership_roles |
| dashboard | dashboard_projections |
| documents | documents, document_metadata |
| rag | document_chunks, embeddings |
| ai_gateway | ai_configurations, ai_interactions |
| agents | agent_executions, agent_states |
| approvals | approval_requests |
| integrations | integrations, credential_references |
| notifications | notifications |
| audit | audit_logs |
| usage | usage_records, usage_limits |

## 4. Regras de propriedade

### PD-001

Cada conjunto de dados deverá
possuir um módulo responsável.

### PD-002

Alterações deverão ocorrer
por operações autorizadas
do módulo responsável.

### PD-003

Evitar alterações diretas
nas tabelas de outros módulos.

### PD-004

Preservar integridade referencial.

### PD-005

Preservar o isolamento empresarial.

### PD-006

Dados privados deverão possuir
vínculo empresarial apropriado.

### PD-007

Identidades globais deverão respeitar
as regras de associação empresarial.

### PD-008

Credenciais deverão ser protegidas
por mecanismos apropriados.

### PD-009

Registros de auditoria deverão
ser protegidos contra alterações
não autorizadas.

### PD-010

Operações de exclusão deverão
considerar retenção e privacidade.

## 5. Dados compartilhados

Consultas entre módulos deverão
utilizar contratos públicos
ou mecanismos de leitura aprovados.

Projeções de leitura poderão
ser utilizadas para indicadores.

Exceções deverão ser documentadas.

## 6. Documentos e embeddings

Fragmentos e embeddings deverão
preservar o vínculo com:

- Empresa.
- Documento de origem.
- Permissões aplicáveis.
- Estado de processamento.

Documentos indisponíveis ou excluídos
não deverão ser utilizados
em novas consultas.

## 7. Transações

Operações relacionadas poderão
utilizar transações locais.

A coordenação deverá ocorrer
na camada de aplicação.

## 8. Modelagem futura

Definir posteriormente:

- Chaves primárias.
- Chaves estrangeiras.
- Índices.
- Restrições.
- Relacionamentos.
- Migrações.
- Políticas de acesso.
- Estratégia de RLS.

## 9. Limitações

O catálogo não representa
o modelo físico definitivo.

As tabelas ainda não foram criadas.

A propriedade dos dados deverá
ser revisada durante a modelagem
do banco de dados.
