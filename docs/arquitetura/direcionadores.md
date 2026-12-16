# BusinessFlow AI — Direcionadores Arquiteturais

## 1. Objetivo

Identificar as necessidades que influenciam
as decisões de arquitetura do sistema.

## DA-001 — Isolamento empresarial

### Origem

- RF-008.
- RNF-003.
- RN-003.
- RN-004.

### Necessidade

Impedir acesso indevido aos dados
de outras empresas.

### Impacto arquitetural

- TenantContext.
- Identificação empresarial.
- Autorização.
- Filtros de persistência.
- Avaliação de PostgreSQL RLS.
- Testes de isolamento.

## DA-002 — Controle de acesso

### Origem

- RF-007.
- RNF-004.
- RN-018.

### Necessidade

Restringir operações conforme as permissões
dos usuários e agentes.

### Impacto arquitetural

- Autenticação.
- Autorização.
- RBAC.
- Políticas de execução.

## DA-003 — Inteligência artificial

### Origem

- RF-016.
- RF-017.
- RF-018.
- RF-019.

### Necessidade

Integrar diferentes provedores de IA.

### Impacto arquitetural

- AI Gateway.
- Contratos de provedores.
- Adaptadores.
- Monitoramento de consumo.

## DA-004 — Recuperação documental

### Origem

- RF-022 a RF-029.

### Necessidade

Consultar informações empresariais
utilizando documentos autorizados.

### Impacto arquitetural

- Armazenamento de documentos.
- Extração de texto.
- Chunking.
- Embeddings.
- PostgreSQL e pgvector.
- Pipeline RAG.

## DA-005 — Automação empresarial

### Origem

- RF-038 a RF-057.

### Necessidade

Executar tarefas utilizando agentes
de inteligência artificial.

### Impacto arquitetural

- LangGraph.
- Orquestração.
- Registro de ferramentas.
- Persistência de estado.
- Controle de execução.

## DA-006 — Aprovação humana

### Origem

- RF-051.
- RNF-061.
- RN-044.
- RN-045.

### Necessidade

Impedir operações críticas sem
autorização humana válida.

### Impacto arquitetural

- Serviço de aprovação.
- Checkpoints.
- Políticas de execução.
- Auditoria.
- Revalidação de permissões.

## DA-007 — Processamento assíncrono

### Origem

- RNF-013.
- RNF-014.
- RNF-020.
- RNF-021.

### Necessidade

Executar operações demoradas sem
bloquear as requisições principais.

### Impacto arquitetural

- Filas de mensagens.
- Workers.
- Controle de repetição.
- Idempotência.
- Monitoramento de tarefas.

## DA-008 — Integrações externas

### Origem

- RF-064.
- RF-065.
- RF-066.
- RF-067.

### Necessidade

Permitir comunicação com sistemas
e ferramentas empresariais.

### Impacto arquitetural

- Integration Gateway.
- REST.
- MCP Client.
- Webhooks.
- Adaptadores.
- Gerenciamento de credenciais.

## DA-009 — Observabilidade

### Origem

- RNF-045 a RNF-051.

### Necessidade

Identificar falhas e acompanhar
o comportamento operacional.

### Impacto arquitetural

- Logs estruturados.
- Métricas.
- Rastreamento distribuído.
- Alertas.
- CloudWatch.
- OpenTelemetry.

## DA-010 — Controle de custos

### Origem

- RF-070.
- RF-071.
- RNF-062 a RNF-067.

### Necessidade

Controlar custos de inteligência
artificial e infraestrutura.

### Impacto arquitetural

- Usage Service.
- Limites de consumo.
- Controle de tokens.
- AWS Budgets.
- Monitoramento financeiro.

## DA-011 — Manutenibilidade

### Origem

- RNF-033 a RNF-039.

### Necessidade

Facilitar alterações, testes
e evolução do sistema.

### Impacto arquitetural

- Monólito modular.
- Separação de responsabilidades.
- Contratos internos.
- Testes automatizados.
- Princípios SOLID.

## DA-012 — Implantação em nuvem

### Origem

- RT-001.
- RT-002.
- RT-005.
- RT-006.

### Necessidade

Disponibilizar o sistema utilizando
infraestrutura AWS.

### Impacto arquitetural

- Containers.
- Infraestrutura como código.
- CI/CD.
- Ambientes separados.
- Monitoramento operacional.

## Observações

Os direcionadores deverão orientar
a avaliação das alternativas arquiteturais.

As soluções propostas ainda deverão
ser analisadas quanto aos seus trade-offs.
