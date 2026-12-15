# BusinessFlow AI — Registro de Riscos

## 1. Objetivo

Identificar, avaliar e acompanhar riscos
técnicos, operacionais e empresariais.

## 2. Classificação

Pontuação = Probabilidade x Impacto

Cada fator utiliza uma escala de 1 a 5.

- 1 a 4: Baixo.
- 5 a 11: Moderado.
- 12 a 19: Alto.
- 20 a 25: Crítico.

## 3. Registro inicial

| ID | Risco | Probabilidade | Impacto | Pontuação |
|---|---|---|---|---|
| RSK-001 | Vazamento entre empresas | 4 | 5 | 20 |
| RSK-002 | Operação indevida de agente | 4 | 5 | 20 |
| RSK-003 | Resposta incorreta da IA | 5 | 4 | 20 |
| RSK-004 | Prompt injection | 4 | 5 | 20 |
| RSK-005 | Custos excessivos de IA | 4 | 4 | 16 |
| RSK-006 | Indisponibilidade de provedor | 3 | 4 | 12 |
| RSK-007 | Duplicação de operação | 3 | 5 | 15 |
| RSK-008 | Perda de dados | 3 | 5 | 15 |
| RSK-009 | Indisponibilidade da EC2 | 3 | 4 | 12 |
| RSK-010 | Vazamento de credenciais | 3 | 5 | 15 |
| RSK-011 | Escopo excessivo | 5 | 4 | 20 |
| RSK-012 | Custos excessivos de AWS | 4 | 4 | 16 |
| RSK-013 | Falha em integração MCP | 3 | 4 | 12 |
| RSK-014 | Baixa adesão empresarial | 4 | 4 | 16 |
| RSK-015 | Tratamento inadequado de dados | 3 | 5 | 15 |

## 4. Estratégias de tratamento

| ID | Estratégia |
|---|---|
| RSK-001 | Multi-tenancy, RLS e testes |
| RSK-002 | Autorização e aprovação humana |
| RSK-003 | RAG, avaliação e revisão humana |
| RSK-004 | Isolamento de instruções e políticas |
| RSK-005 | Limites e monitoramento de consumo |
| RSK-006 | Timeouts e tratamento de falhas |
| RSK-007 | Idempotência e reconciliação |
| RSK-008 | Backups e testes de recuperação |
| RSK-009 | Monitoramento e recuperação |
| RSK-010 | Gerenciamento seguro de segredos |
| RSK-011 | Priorização e entregas incrementais |
| RSK-012 | AWS Budgets e revisão de recursos |
| RSK-013 | Validação de servidores e ferramentas |
| RSK-014 | Validação com usuários representativos |
| RSK-015 | Minimização e proteção de dados |

## 5. Responsabilidade inicial

O responsável pelo projeto deverá acompanhar
os riscos durante o desenvolvimento.

Responsáveis específicos poderão ser definidos
conforme a evolução da equipe.

## 6. Monitoramento

Os riscos deverão ser revisados:

- Durante mudanças de arquitetura.
- Antes de novas integrações.
- Antes de implantações.
- Após incidentes.
- Durante avaliações de segurança.

## 7. Observações

As pontuações representam estimativas iniciais.

Não foram calculadas com dados históricos
ou incidentes reais do BusinessFlow AI.

Todos os riscos permanecem em acompanhamento.
