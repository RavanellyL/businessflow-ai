# BusinessFlow AI — User Stories

## US-003 — Cadastro de empresa

### História

Como proprietário empresarial,
quero cadastrar minha empresa,
para utilizar um ambiente empresarial isolado.

### Rastreabilidade

- Épico: EP-002
- Requisito: RF-001
- Caso de uso: UC-001
- Regras: RN-001, RN-002, RN-003
- Prioridade: Must Have

### Critérios de aceitação

- Criar identificador único.
- Criar empresa com estado válido.
- Criar vínculo administrativo inicial.
- Garantir consistência transacional.
- Registrar auditoria.

### Tarefas técnicas

- Modelar entidade Company.
- Modelar entidade Membership.
- Criar repositórios.
- Criar CreateCompanyUseCase.
- Criar endpoint de cadastro.
- Criar formulário React.
- Implementar testes.

---

## US-004 — Cadastro de funcionário

### História

Como administrador empresarial,
quero cadastrar funcionários,
para permitir acesso autorizado à plataforma.

### Rastreabilidade

- Épico: EP-002
- Requisito: RF-002
- Caso de uso: UC-002
- Regras: RN-009 a RN-012
- Prioridade: Must Have

### Critérios de aceitação

- Validar identidade do administrador.
- Validar permissão de cadastro.
- Validar empresa ativa.
- Impedir vínculos duplicados.
- Registrar auditoria.

### Tarefas técnicas

- Modelar User e Membership.
- Criar CreateEmployeeUseCase.
- Implementar validações.
- Criar endpoint.
- Criar formulário.
- Implementar testes.

---

## US-005 — Autenticação

### História

Como usuário empresarial,
quero autenticar minha identidade,
para acessar recursos autorizados.

### Rastreabilidade

- Épico: EP-003
- Requisito: RF-003
- Caso de uso: UC-003
- Prioridade: Must Have

### Critérios de aceitação

- Validar credenciais.
- Proteger senhas com hashing.
- Impedir acesso de usuários desativados.
- Validar vínculos empresariais.
- Criar sessão autenticada.

### Tarefas técnicas

- Implementar serviço de hashing.
- Implementar serviço de autenticação.
- Implementar gerenciamento de tokens.
- Criar endpoint de login.
- Criar tela de login.
- Implementar testes.

---

## US-007 — Isolamento empresarial

### História

Como proprietário empresarial,
quero que os dados da minha empresa sejam isolados,
para impedir acessos de outras organizações.

### Rastreabilidade

- Épico: EP-003
- Requisito: RF-008
- Requisito não funcional: RNF-003
- Regras: RN-003, RN-004, RN-007, RN-008
- Prioridade: Must Have

### Critérios de aceitação

- Validar contexto empresarial no backend.
- Impedir acesso entre empresas.
- Aplicar isolamento aos documentos.
- Aplicar isolamento às consultas vetoriais.
- Aplicar isolamento às execuções de agentes.

### Tarefas técnicas

- Implementar TenantContext.
- Implementar filtros empresariais.
- Avaliar políticas PostgreSQL RLS.
- Implementar validações de autorização.
- Criar testes com múltiplas empresas.

---

## US-013 — Consulta documental com RAG

### História

Como funcionário empresarial,
quero consultar documentos internos,
para encontrar informações relevantes rapidamente.

### Rastreabilidade

- Épico: EP-006
- Requisitos: RF-027, RF-028, RF-029
- Caso de uso: UC-015
- Regras: RN-026, RN-029, RN-030
- Prioridade: Must Have

### Critérios de aceitação

- Recuperar somente documentos autorizados.
- Gerar resposta utilizando contexto recuperado.
- Apresentar referências verificáveis.
- Informar quando o contexto for insuficiente.
- Registrar consumo e latência.

### Tarefas técnicas

- Implementar serviço de embeddings.
- Implementar recuperação vetorial.
- Implementar construção de contexto.
- Integrar AI Gateway.
- Implementar validação de referências.
- Criar endpoint de consulta.
- Implementar testes e avaliações.

---

## US-014 — Upload de documentos

### História

Como funcionário autorizado,
quero enviar documentos empresariais,
para disponibilizá-los para consultas inteligentes.

### Rastreabilidade

- Épico: EP-006
- Requisito: RF-022
- Caso de uso: UC-014
- Regras: RN-019 a RN-024
- Prioridade: Must Have

### Critérios de aceitação

- Validar permissões.
- Validar formato e tamanho.
- Associar documento à empresa.
- Armazenar arquivo e metadados.
- Registrar processamento pendente.
- Impedir consultas antes do estado READY.

### Tarefas técnicas

- Modelar entidade Document.
- Criar serviço de armazenamento.
- Criar UploadDocumentUseCase.
- Criar endpoint de upload.
- Criar interface de envio.
- Implementar testes.

---

## US-018 — Execução de agente

### História

Como gestor empresarial,
quero solicitar tarefas aos agentes de IA,
para automatizar atividades empresariais.

### Rastreabilidade

- Épico: EP-007
- Requisitos: RF-038, RF-049, RF-050, RF-053
- Caso de uso: UC-019
- Regras: RN-036 a RN-043
- Prioridade: Must Have

### Critérios de aceitação

- Validar identidade e permissões.
- Validar limites de consumo.
- Criar identificador de execução.
- Persistir estado inicial.
- Coordenar agentes autorizados.
- Registrar resultados e falhas.

### Tarefas técnicas

- Modelar AgentExecution.
- Implementar orquestrador LangGraph.
- Implementar estado de execução.
- Implementar fila de processamento.
- Criar endpoint de execução.
- Implementar testes de agentes.

---

## US-025 — Configuração MCP

### História

Como administrador empresarial,
quero configurar servidores MCP autorizados,
para disponibilizar ferramentas aos agentes.

### Rastreabilidade

- Épico: EP-008
- Requisito: RF-065
- Caso de uso: UC-029
- Regras: RN-058 a RN-064
- Prioridade: Must Have

### Critérios de aceitação

- Validar autorização do administrador.
- Validar servidor permitido.
- Proteger credenciais.
- Registrar ferramentas autorizadas.
- Restringir ferramentas por empresa.
- Registrar auditoria.

### Tarefas técnicas

- Modelar configuração MCP.
- Implementar MCP Client.
- Implementar descoberta de ferramentas.
- Implementar registro de ferramentas.
- Implementar validação de políticas.
- Criar testes de integração.

---

## US-028 — Aprovação humana

### História

Como gestor autorizado,
quero aprovar operações críticas,
para controlar os efeitos das automações.

### Rastreabilidade

- Épico: EP-009
- Requisito: RF-051
- Caso de uso: UC-021
- Regras: RN-044, RN-045, RN-050 a RN-057
- Prioridade: Must Have

### Critérios de aceitação

- Identificar a operação solicitada.
- Validar autorização do aprovador.
- Validar prazo de aprovação.
- Impedir alterações não aprovadas.
- Revalidar permissões antes da execução.
- Registrar decisão e auditoria.

### Tarefas técnicas

- Modelar ApprovalRequest.
- Implementar ApproveOperationUseCase.
- Implementar RejectOperationUseCase.
- Integrar interrupção do LangGraph.
- Implementar retomada de execução.
- Criar interface de aprovação.
- Implementar testes.

---

## US-033 — Implantação AWS

### História

Como administrador da plataforma,
quero disponibilizar o sistema na AWS,
para permitir acesso remoto e operação controlada.

### Rastreabilidade

- Épico: EP-010
- Restrição técnica: RT-001
- Prioridade: Must Have

### Critérios de aceitação

- Implantar containers em uma instância EC2.
- Configurar acesso HTTPS.
- Proteger credenciais.
- Configurar monitoramento.
- Configurar persistência.
- Validar recuperação de dados.

### Tarefas técnicas

- Configurar instância Linux.
- Configurar rede e Security Groups.
- Instalar Docker.
- Configurar Nginx.
- Configurar certificados TLS.
- Configurar monitoramento.
- Executar testes de implantação.

---

## Observações

As histórias representam entregas iniciais.

As tarefas serão detalhadas durante o refinamento.

As histórias restantes deverão ser refinadas
antes de entrarem em desenvolvimento.
