# Regras de Negócio — BusinessFlow AI

## 1. Identificação

Projeto: BusinessFlow AI
Versão: 1.0
Etapa: Engenharia de Software
Status: Proposta inicial

## 2. Objetivo

Definir as regras, condições e políticas que
governam as operações da plataforma BusinessFlow AI.

## 3. Empresas e Multi-tenancy

| ID | Regra de negócio |
|---|---|
| RN-001 | Cada empresa deverá possuir um identificador único |
| RN-002 | Cada empresa deverá possuir pelo menos um administrador ativo |
| RN-003 | Os dados privados de uma empresa não poderão ser acessados por outra empresa |
| RN-004 | Cada operação empresarial deverá possuir um contexto de empresa validado |
| RN-005 | Empresas suspensas não poderão executar novas operações empresariais |
| RN-006 | A desativação de uma empresa deverá respeitar as políticas de retenção de dados |
| RN-007 | Documentos, embeddings, agentes e integrações deverão estar vinculados à empresa responsável |
| RN-008 | O contexto empresarial não poderá ser determinado exclusivamente por informações enviadas pelo frontend |

## 4. Usuários e permissões

| ID | Regra de negócio |
|---|---|
| RN-009 | Cada usuário deverá possuir um identificador único |
| RN-010 | O e-mail de autenticação deverá ser único na plataforma |
| RN-011 | O acesso empresarial dependerá de um vínculo ativo entre usuário e empresa |
| RN-012 | Somente usuários autorizados poderão cadastrar funcionários |
| RN-013 | Somente usuários autorizados poderão alterar permissões |
| RN-014 | Usuários desativados não poderão realizar operações protegidas |
| RN-015 | Usuários não poderão conceder permissões superiores às que estão autorizados a administrar |
| RN-016 | O último administrador ativo de uma empresa não poderá ser removido sem substituição |
| RN-017 | Alterações de permissões deverão ser registradas |
| RN-018 | Toda operação protegida deverá passar por validação de autorização |

## 5. Documentos empresariais

| ID | Regra de negócio |
|---|---|
| RN-019 | Somente usuários autorizados poderão enviar documentos |
| RN-020 | Cada documento deverá pertencer a uma empresa |
| RN-021 | Documentos deverão respeitar formatos e limites de tamanho permitidos |
| RN-022 | Documentos deverão possuir um status de processamento |
| RN-023 | Documentos com processamento incompleto não poderão ser utilizados como fontes válidas no RAG |
| RN-024 | A exclusão de documentos deverá remover sua disponibilidade para novas consultas |
| RN-025 | Embeddings deverão respeitar as permissões dos documentos de origem |
| RN-026 | Consultas deverão recuperar somente documentos autorizados |

## 6. Engenharia de inteligência artificial

| ID | Regra de negócio |
|---|---|
| RN-027 | Somente modelos habilitados poderão ser utilizados |
| RN-028 | A utilização de modelos deverá respeitar as configurações da empresa |
| RN-029 | Respostas fundamentadas em documentos deverão apresentar referências das fontes utilizadas |
| RN-030 | A IA deverá informar quando não possuir informações suficientes para responder com fundamentação |
| RN-031 | Conteúdos recuperados de documentos não poderão substituir instruções autorizadas do sistema |
| RN-032 | Respostas estruturadas deverão respeitar o schema esperado |
| RN-033 | Dados confidenciais somente poderão ser enviados a provedores autorizados conforme as políticas aplicáveis |
| RN-034 | Cada utilização de IA deverá possuir um registro de consumo |
| RN-035 | A seleção de modelos deverá respeitar limites de custo e permissões |

## 7. Agentes de inteligência artificial

| ID | Regra de negócio |
|---|---|
| RN-036 | Cada agente deverá possuir responsabilidades definidas |
| RN-037 | Cada agente deverá possuir ferramentas explicitamente autorizadas |
| RN-038 | Agentes não poderão exceder as permissões concedidas à execução |
| RN-039 | Cada execução deverá estar vinculada a uma empresa e a uma identidade responsável |
| RN-040 | Cada execução deverá possuir um identificador único |
| RN-041 | Cada execução deverá possuir um estado definido |
| RN-042 | Agentes deverão respeitar limites de tempo, etapas e consumo |
| RN-043 | A delegação de tarefas não poderá ampliar permissões indevidamente |
| RN-044 | Operações classificadas como críticas deverão exigir aprovação humana |
| RN-045 | Agentes não poderão aprovar suas próprias operações críticas |
| RN-046 | Execuções canceladas não poderão iniciar novas operações |
| RN-047 | Falhas deverão ser registradas com informações suficientes para investigação |
| RN-048 | Novas tentativas não poderão duplicar efeitos de operações críticas |
| RN-049 | Resultados deverão ser disponibilizados somente a usuários autorizados |

## 8. Aprovação humana

| ID | Regra de negócio |
|---|---|
| RN-050 | Solicitações de aprovação deverão identificar a operação pretendida |
| RN-051 | Somente usuários com permissão de aprovação poderão aprovar operações |
| RN-052 | Uma operação crítica somente poderá ser executada após aprovação válida |
| RN-053 | Operações rejeitadas não poderão ser executadas |
| RN-054 | Aprovações deverão possuir prazo de validade |
| RN-055 | Alterações relevantes na operação aprovada deverão exigir nova aprovação |
| RN-056 | Aprovações e rejeições deverão ser registradas |
| RN-057 | As permissões deverão ser verificadas novamente antes da execução da operação aprovada |

## 9. Integrações empresariais

| ID | Regra de negócio |
|---|---|
| RN-058 | Somente usuários autorizados poderão configurar integrações |
| RN-059 | Cada integração empresarial deverá estar vinculada a uma empresa |
| RN-060 | Credenciais não poderão ser compartilhadas indevidamente entre empresas |
| RN-061 | Integrações revogadas não poderão iniciar novas operações |
| RN-062 | Ferramentas externas deverão respeitar os escopos autorizados |
| RN-063 | Operações externas críticas deverão respeitar as regras de aprovação |
| RN-064 | Servidores MCP deverão ser autorizados antes da disponibilização de suas ferramentas |
| RN-065 | Eventos recebidos por webhooks deverão ter sua origem validada |

## 10. Custos e consumo

| ID | Regra de negócio |
|---|---|
| RN-066 | Cada empresa deverá possuir limites de consumo configuráveis |
| RN-067 | Operações que excedam limites obrigatórios deverão ser bloqueadas |
| RN-068 | O consumo deverá ser atribuído à empresa responsável |
| RN-069 | Alterações nos limites deverão exigir autorização |
| RN-070 | Alertas deverão ser emitidos conforme os limites configurados |
| RN-071 | Custos estimados e custos confirmados deverão ser identificados separadamente |
| RN-072 | Operações simultâneas deverão considerar reservas de consumo para evitar ultrapassar limites |

## 11. Auditoria

| ID | Regra de negócio |
|---|---|
| RN-073 | Operações críticas deverão gerar registros de auditoria |
| RN-074 | Registros deverão identificar a empresa, operação, responsável e momento da execução |
| RN-075 | Usuários comuns não poderão modificar registros de auditoria |
| RN-076 | Consultas aos registros deverão respeitar as permissões |
| RN-077 | Registros não deverão armazenar credenciais ou segredos |
| RN-078 | Alterações administrativas relevantes deverão ser registradas |
| RN-079 | Execuções de ferramentas por agentes deverão ser rastreáveis |
| RN-080 | Registros deverão respeitar as políticas de retenção e privacidade |

## 12. Estados de execução dos agentes

Estados planejados:

- PENDING: aguardando execução.
- RUNNING: em execução.
- WAITING_APPROVAL: aguardando aprovação.
- COMPLETED: execução concluída.
- FAILED: execução com falha.
- CANCELLED: execução cancelada.
- REJECTED: operação rejeitada.

As transições entre estados deverão ser controladas
pela aplicação.

Estados terminais não poderão retornar diretamente
ao estado de execução.

Uma nova tentativa deverá possuir registro próprio
e referência à execução anterior.

## 13. Rastreabilidade inicial

| Regra | Requisito funcional | Requisito não funcional |
|---|---|---|
| RN-003 | RF-008 | RNF-003 |
| RN-012 | RF-002 | RNF-004 |
| RN-013 | RF-007 | RNF-004 |
| RN-026 | RF-027 | RNF-003 |
| RN-029 | RF-029 | RNF-053 |
| RN-031 | RF-033 | RNF-056 |
| RN-037 | RF-054 | RNF-057 |
| RN-042 | RF-057 | RNF-058 |
| RN-044 | RF-051 | RNF-061 |
| RN-048 | RF-055 | RNF-029 |
| RN-064 | RF-065 | RNF-057 |
| RN-066 | RF-071 | RNF-063 |
| RN-073 | RF-078 | RNF-009 |

## 14. Considerações

As regras deverão ser revisadas durante a definição
dos casos de uso e da arquitetura de software.

Cada regra deverá possuir critérios de validação
e testes compatíveis com sua responsabilidade.

As regras de negócio deverão ser aplicadas pelo
backend, independentemente das validações realizadas
pelo frontend ou pelos modelos de inteligência artificial.
