# Atores — BusinessFlow AI

## 1. Identificação

Projeto: BusinessFlow AI
Versão: 1.0
Etapa: Engenharia de Software
Status: Proposta inicial

## 2. Objetivo

Identificar os papéis humanos e sistemas externos
que interagem com a plataforma BusinessFlow AI.

## 3. Atores humanos

| ID | Ator | Stakeholder relacionado |
|---|---|---|
| AT-001 | Administrador SaaS | STK-003 |
| AT-002 | Proprietário empresarial | STK-004 |
| AT-003 | Administrador empresarial | STK-005 |
| AT-004 | Gestor empresarial | STK-006 |
| AT-005 | Funcionário | STK-007 |
| AT-006 | Analista de negócios | STK-008 |

## 4. Atores externos

| ID | Ator | Responsabilidade |
|---|---|---|
| AT-007 | Provedor de IA | Processar solicitações de IA |
| AT-008 | Sistema externo | Disponibilizar dados e operações |
| AT-009 | Servidor MCP | Disponibilizar ferramentas externas |
| AT-010 | Serviço de identidade externo | Autenticar integrações quando aplicável |

## 5. Responsabilidades

### AT-001 — Administrador SaaS

- Gerenciar empresas clientes.
- Monitorar disponibilidade.
- Monitorar custos operacionais.
- Administrar a plataforma.

### AT-002 — Proprietário empresarial

- Gerenciar configurações empresariais autorizadas.
- Consultar indicadores.
- Consultar custos de utilização.
- Administrar acessos conforme suas permissões.

### AT-003 — Administrador empresarial

- Cadastrar funcionários.
- Gerenciar vínculos empresariais.
- Gerenciar permissões.
- Configurar integrações.
- Consultar registros de auditoria autorizados.

### AT-004 — Gestor empresarial

- Supervisionar processos.
- Aprovar operações críticas autorizadas.
- Consultar indicadores.
- Acompanhar execuções de agentes.

### AT-005 — Funcionário

- Consultar documentos autorizados.
- Interagir com modelos de IA.
- Solicitar execução de agentes.
- Consultar resultados autorizados.

### AT-006 — Analista de negócios

- Consultar indicadores.
- Gerar relatórios.
- Solicitar análises empresariais.
- Interpretar resultados.

### AT-007 — Provedor de IA

- Processar solicitações de modelos de linguagem.
- Gerar respostas.
- Gerar embeddings quando suportado.
- Disponibilizar informações de consumo.

### AT-008 — Sistema externo

- Disponibilizar informações empresariais.
- Receber operações autorizadas.
- Enviar eventos por webhooks.

### AT-009 — Servidor MCP

- Disponibilizar ferramentas autorizadas.
- Receber solicitações de execução.
- Retornar resultados das ferramentas.

### AT-010 — Serviço de identidade externo

- Autenticar usuários em fluxos de integração.
- Disponibilizar tokens de acesso.
- Permitir renovação e revogação quando suportadas.

## 6. Considerações

Um usuário poderá desempenhar diferentes papéis,
conforme seus vínculos e permissões.

A identificação de um ator não concede
automaticamente permissões no sistema.

Os agentes internos são componentes da plataforma
e serão modelados separadamente na arquitetura.

Os atores poderão ser revisados durante a
especificação dos casos de uso.
