# BusinessFlow AI — Comunicação Interna

## 1. Objetivo

Definir mecanismos de comunicação
entre os componentes da plataforma.

## 2. Comunicação síncrona

Utilizar contratos internos
para operações que necessitam
de resposta imediata.

Exemplos:

- Autenticação.
- Autorização.
- Cadastro empresarial.
- Consultas de funcionários.
- Validação de limites.

## 3. Comunicação assíncrona

Utilizar processamento independente
quando apropriado.

Exemplos:

- Processamento documental.
- Geração de embeddings.
- Execução de agentes.
- Notificações.
- Relatórios demorados.

## 4. Eventos candidatos

- CompanyCreated.
- EmployeeRegistered.
- DocumentUploaded.
- DocumentProcessed.
- AgentExecutionRequested.
- ApprovalRequested.
- OperationApproved.
- AgentExecutionCompleted.

## 5. Estrutura de eventos

Considerar:

- event_id.
- event_type.
- event_version.
- tenant_id, quando aplicável.
- correlation_id.
- occurred_at.
- payload.

Minimizar informações sensíveis.

## 6. Transações locais

Operações que exigem atomicidade
deverão utilizar transações
de banco de dados.

Os serviços envolvidos deverão
compartilhar a unidade de trabalho
quando necessário.

## 7. Transactional Outbox

Avaliar o armazenamento de eventos
na mesma transação da operação
empresarial correspondente.

Um publicador deverá encaminhar
os eventos pendentes à mensageria.

## 8. Confiabilidade

Considerar:

- Idempotência.
- Retry limitado.
- Backoff exponencial.
- Timeout.
- Dead Letter Queue.
- Controle de duplicidade.
- Reconciliação de falhas.

## 9. Segurança

A comunicação deverá preservar
o contexto empresarial.

Workers deverão revalidar
permissões quando necessário.

Operações críticas deverão
verificar aprovação válida.

Mensagens não deverão conter
credenciais ou segredos.

## 10. Mensageria

Amazon SQS será utilizado
como candidato para filas de trabalho.

SNS e EventBridge poderão
ser avaliados para distribuição
de eventos entre consumidores.

## 11. Observabilidade

Registrar:

- Identificador da operação.
- Identificador de correlação.
- Estado do processamento.
- Tentativas.
- Falhas.
- Tempo de processamento.

## 12. Validação

- Testes de integração.
- Testes de duplicidade.
- Testes de falha.
- Testes de recuperação.
- Testes de isolamento empresarial.
- Testes de aprovação humana.

## 13. Estado atual

Estratégia conceitual.

Mensageria, eventos e transações
ainda não foram implementados.
