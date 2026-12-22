# BusinessFlow AI — Camadas Arquiteturais

## 1. Objetivo

Definir responsabilidades e limites
das camadas internas dos módulos.

## 2. Domain

Componentes candidatos:

- Company.
- User.
- Membership.
- Document.
- AgentExecution.
- ApprovalRequest.
- UsageLimit.

Responsabilidades:

- Validar invariantes.
- Representar conceitos empresariais.
- Controlar comportamentos de domínio.
- Representar eventos relevantes.

Restrições:

- Não depender de FastAPI.
- Não depender de SQLAlchemy.
- Não depender de SDKs externos.

## 3. Application

Componentes candidatos:

- CreateCompanyUseCase.
- CreateEmployeeUseCase.
- AuthenticateUserUseCase.
- UploadDocumentUseCase.
- QueryDocumentsUseCase.
- GenerateAIResponseUseCase.
- ExecuteAgentUseCase.
- ApproveOperationUseCase.

Responsabilidades:

- Coordenar operações empresariais.
- Utilizar contratos de persistência.
- Validar políticas de aplicação.
- Coordenar transações.
- Preservar o contexto empresarial.

## 4. Infrastructure

Componentes candidatos:

- PostgreSQLCompanyRepository.
- InMemoryCompanyRepository.
- OpenAIProvider.
- AnthropicProvider.
- GeminiProvider.
- S3DocumentStorage.
- SQSMessagePublisher.
- LangGraphAgentRuntime.
- MCPClientAdapter.

Responsabilidades:

- Implementar contratos internos.
- Converter dados externos.
- Executar operações de infraestrutura.
- Tratar falhas tecnológicas.

## 5. Presentation

Componentes candidatos:

- CompanyRouter.
- EmployeeRouter.
- AuthenticationRouter.
- DocumentRouter.
- AIRouter.
- AgentRouter.
- ApprovalRouter.

Responsabilidades:

- Receber requisições.
- Validar formatos de entrada.
- Invocar casos de uso.
- Converter resultados.
- Mapear erros HTTP.

## 6. Mapeamento por funcionalidade

| Funcionalidade | Domain | Application | Infrastructure | Presentation |
|---|---|---|---|---|
| Empresas | Company | CreateCompanyUseCase | CompanyRepositoryAdapter | CompanyRouter |
| Documentos | Document | UploadDocumentUseCase | DocumentStorageAdapter | DocumentRouter |
| IA | Políticas de IA | GenerateAIResponseUseCase | AIProviderAdapter | AIRouter |
| Agentes | AgentExecution | ExecuteAgentUseCase | AgentRuntimeAdapter | AgentRouter |
| Aprovação | ApprovalRequest | ApproveOperationUseCase | ApprovalRepositoryAdapter | ApprovalRouter |

## 7. Transferência de dados

Utilizar conforme necessário:

- Entidades de domínio.
- DTOs de aplicação.
- Schemas de apresentação.
- Modelos de persistência.
- Mapeadores.

## 8. Observações

Os componentes representam
propostas iniciais.

Módulos simples poderão utilizar
estruturas proporcionais à sua
complexidade.

A organização definitiva deverá
ser validada durante a implementação.
