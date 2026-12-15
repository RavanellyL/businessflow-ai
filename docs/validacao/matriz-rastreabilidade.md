# BusinessFlow AI — Matriz de Rastreabilidade

## 1. Identificação

- Projeto: BusinessFlow AI
- Documento: Requirements Traceability Matrix
- Versão: 1.0
- Status: Rastreabilidade inicial

## 2. Objetivo

Relacionar requisitos, regras de negócio,
casos de uso, histórias e testes planejados.

## 3. Plataforma empresarial

| Requisito | Regra | Caso de uso | História |
|---|---|---|---|
| RF-001 | RN-001, RN-002 | UC-001 | US-003 |
| RF-002 | RN-009 a RN-012 | UC-002 | US-004 |
| RF-003 | RN-014 | UC-003 | US-005 |
| RF-004 | RN-018 | UC-004 | US-006 |
| RF-005 | RN-018 | UC-005 | US-006 |
| RF-007 | RN-013 a RN-017 | UC-007 | US-008 |
| RF-008 | RN-003, RN-004 | Transversal | US-007 |
| RF-011 | RN-018 | UC-009 | US-009 |
| RF-012 | RN-073 a RN-076 | UC-010 | US-010 |

## 4. AI Engineering

| Requisito | Regra | Caso de uso | História |
|---|---|---|---|
| RF-016 | RN-027, RN-028 | UC-012 | US-011 |
| RF-020 | RN-031 | UC-013 | US-012 |
| RF-021 | RN-031 | UC-012 | US-012 |
| RF-022 | RN-019 a RN-024 | UC-014 | US-014 |
| RF-023 | RN-022 | UC-014 | US-015 |
| RF-024 | RN-022 | UC-014 | US-015 |
| RF-025 | RN-025 | UC-014 | US-016 |
| RF-026 | RN-025 | UC-014 | US-016 |
| RF-027 | RN-026 | UC-015 | US-013 |
| RF-028 | RN-029, RN-030 | UC-015 | US-013 |
| RF-029 | RN-029 | UC-015 | US-017 |
| RF-031 | RN-029, RN-030 | UC-017 | US-037 |
| RF-034 | RN-034 | UC-018 | US-036 |
| RF-035 | RN-068 | UC-018 | US-036 |
| RF-036 | RNF-015 | UC-018 | US-036 |

## 5. Agentes de IA

| Requisito | Regra | Caso de uso | História |
|---|---|---|---|
| RF-038 | RN-036 | UC-019 | US-018 |
| RF-039 | RN-026, RN-036 | UC-020 | US-019 |
| RF-040 | RN-036, RN-037 | UC-020 | US-020 |
| RF-043 | RN-036 | UC-020 | US-021 |
| RF-044 | RN-037, RN-038 | UC-030 | US-026 |
| RF-047 | RN-041 | UC-024 | US-022 |
| RF-049 | RN-042 | UC-019 | US-018 |
| RF-050 | RN-043 | UC-020 | US-021 |
| RF-051 | RN-044 a RN-057 | UC-021, UC-022 | US-028, US-029 |
| RF-052 | RN-046 | UC-023 | US-030 |
| RF-053 | RN-079 | UC-024 | US-018 |
| RF-054 | RN-037 | UC-030 | US-026 |
| RF-055 | RN-047, RN-048 | UC-019 | US-018 |
| RF-056 | RN-049 | UC-025 | US-023 |
| RF-057 | RN-042 | UC-026 | US-031 |

## 6. Integrações

| Requisito | Regra | Caso de uso | História |
|---|---|---|---|
| RF-064 | RN-062 | UC-027 | US-024 |
| RF-065 | RN-064 | UC-029 | US-025 |
| RF-068 | RN-058 a RN-060 | UC-027 | US-024 |
| RF-069 | RN-061 | UC-028 | US-027 |

## 7. Governança

| Requisito | Regra | Caso de uso | História |
|---|---|---|---|
| RF-070 | RN-068 | UC-032 | US-036 |
| RF-071 | RN-066, RN-067 | UC-033 | US-031 |
| RF-078 | RN-073 a RN-080 | UC-034 | US-032 |
| RF-079 | RN-050 a RN-057 | UC-021 | US-028 |

## 8. Requisitos não funcionais

| Requisito | Estratégia planejada | História |
|---|---|---|
| RNF-001 | HTTPS e TLS | US-034 |
| RNF-002 | Hashing Argon2id | US-005 |
| RNF-003 | Isolamento multi-tenant | US-007 |
| RNF-004 | Menor privilégio | US-008 |
| RNF-026 | Backups | US-040 |
| RNF-027 | Testes de recuperação | US-040 |
| RNF-029 | Idempotência | US-026 |
| RNF-053 | Avaliação de fundamentação | US-037 |
| RNF-056 | Testes de prompt injection | US-039 |
| RNF-057 | Políticas de ferramentas | US-026 |
| RNF-061 | Aprovação humana | US-028 |
| RNF-062 | Custos por empresa | US-036 |

## 9. Testes planejados

| ID | História | Teste planejado |
|---|---|---|
| TST-001 | US-003 | Cadastro válido de empresa |
| TST-002 | US-003 | Rollback de cadastro |
| TST-003 | US-004 | Cadastro autorizado |
| TST-004 | US-004 | Cadastro sem permissão |
| TST-005 | US-005 | Autenticação válida |
| TST-006 | US-005 | Usuário desativado |
| TST-007 | US-007 | Isolamento entre empresas |
| TST-008 | US-014 | Documento não processado |
| TST-009 | US-013 | Consulta RAG autorizada |
| TST-010 | US-013 | Contexto insuficiente |
| TST-011 | US-007 | Isolamento vetorial |
| TST-012 | US-031 | Limite de consumo |
| TST-013 | US-026 | Ferramenta proibida |
| TST-014 | US-028 | Operação sem aprovação |
| TST-015 | US-028 | Aprovação válida |
| TST-016 | US-029 | Operação rejeitada |
| TST-017 | US-028 | Aprovação expirada |
| TST-018 | US-028 | Alteração de parâmetros |
| TST-019 | US-027 | Integração revogada |
| TST-020 | US-026 | Operação duplicada |

## 10. Estado dos testes

Todos os testes possuem estado PLANNED.

Nenhum teste foi considerado aprovado
sem execução e evidência correspondente.

## 11. Limitações

A matriz representa uma rastreabilidade inicial.

Os requisitos restantes deverão ser relacionados
durante o refinamento das funcionalidades.

Os identificadores deverão ser revisados
sempre que os documentos forem alterados.
