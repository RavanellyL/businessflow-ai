# BusinessFlow AI — Estratégia Arquitetural

## 1. Objetivo

Definir a combinação inicial
de estilos arquiteturais
da plataforma empresarial.

## 2. Arquitetura predominante

Monólito modular.

O backend deverá possuir módulos
com responsabilidades, contratos
e propriedade lógica dos dados.

## 3. Organização interna

Os módulos poderão utilizar:

- Domain.
- Application.
- Infrastructure.
- Presentation.

As direções de dependência
serão detalhadas posteriormente.

## 4. AI Engineering

O processamento documental
deverá utilizar etapas explícitas:

1. Recebimento.
2. Extração.
3. Normalização.
4. Chunking.
5. Embeddings.
6. Persistência.
7. Disponibilização para recuperação.

O AI Gateway deverá centralizar
as integrações com modelos de IA.

## 5. Agentes de inteligência artificial

Os agentes deverão utilizar
workflows controlados.

Responsabilidades:

- Planejamento.
- Delegação.
- Execução de ferramentas.
- Controle de estados.
- Supervisão.
- Aprovação humana.
- Auditoria.

LangGraph será avaliado
como mecanismo de orquestração.

## 6. Extensibilidade

Utilizar contratos explícitos para:

- Provedores de IA.
- Ferramentas.
- Agentes.
- Integrações.
- Servidores MCP.

Evitar carregamento de extensões
não autorizadas.

## 7. Comunicação

### Síncrona

Utilizar para operações
com duração previsível.

Exemplos:

- Autenticação.
- Consultas empresariais.
- Cadastro de funcionários.

### Assíncrona

Utilizar para operações demoradas
ou processamento independente.

Exemplos:

- Processamento documental.
- Embeddings em lote.
- Execução de agentes.
- Relatórios extensos.

## 8. Eventos candidatos

| ID | Evento |
|---|---|
| EVT-001 | CompanyCreated |
| EVT-002 | EmployeeRegistered |
| EVT-003 | DocumentUploaded |
| EVT-004 | DocumentProcessed |
| EVT-005 | AgentExecutionRequested |
| EVT-006 | ApprovalRequested |
| EVT-007 | OperationApproved |
| EVT-008 | AgentExecutionCompleted |

## 9. Controle de eventos

Os eventos deverão considerar:

- Identificador único.
- Identificador da empresa.
- Tipo e versão do evento.
- Identificador de correlação.
- Data e hora.
- Minimização de dados sensíveis.

## 10. Confiabilidade

Avaliar mecanismos de:

- Idempotência.
- Retry limitado.
- Dead Letter Queue.
- Transactional Outbox.
- Persistência de estados.
- Recuperação de falhas.

A publicação de eventos deverá
preservar a consistência
com as operações persistidas.

## 11. Infraestrutura

### Desenvolvimento

- Docker Compose.
- PostgreSQL.
- FastAPI.
- React.

### Primeira implantação

- Amazon EC2.
- Linux.
- Docker.
- HTTPS.
- Monitoramento.

### Evolução planejada

- ECS Fargate.
- Amazon RDS.
- Amazon S3.
- Amazon SQS.
- Terraform.
- GitHub Actions.

## 12. Segurança

Nenhum estilo arquitetural
deverá permitir a execução
de operações sem autorização.

A comunicação assíncrona
não elimina a necessidade
de validar permissões.

Operações críticas deverão
respeitar aprovação humana.

## 13. Evolução

A extração de módulos
para serviços independentes
dependerá de evidências técnicas
e necessidades empresariais.

## 14. Estado atual

Estratégia arquitetural proposta.

Implementação e validação pendentes.

As decisões relevantes serão
formalizadas posteriormente em ADRs.
