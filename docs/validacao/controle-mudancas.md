# BusinessFlow AI — Controle de Mudanças

## 1. Objetivo

Controlar alterações nos requisitos,
regras de negócio, arquitetura e escopo.

## 2. Identificação

Cada solicitação deverá possuir
um identificador no formato CR-XXX.

CR significa Change Request.

## 3. Informações obrigatórias

- Identificador.
- Data.
- Solicitante.
- Descrição.
- Justificativa empresarial.
- Requisitos afetados.
- Regras de negócio afetadas.
- Impacto arquitetural.
- Impacto financeiro.
- Impacto de segurança.
- Impacto nos testes.
- Prioridade.
- Decisão.
- Responsável.

## 4. Estados

- PROPOSED
- IN_ANALYSIS
- APPROVED
- REJECTED
- IMPLEMENTING
- VALIDATED
- CLOSED

## 5. Processo

1. Registrar a solicitação.
2. Identificar sua necessidade.
3. Analisar impactos.
4. Avaliar riscos.
5. Avaliar dependências.
6. Aprovar ou rejeitar.
7. Atualizar documentação.
8. Atualizar backlog.
9. Implementar.
10. Executar testes.
11. Registrar evidências.
12. Encerrar solicitação.

## 6. Restrições

Nenhuma mudança poderá eliminar
controles críticos de segurança.

Alterações de arquitetura relevantes
deverão ser registradas em ADRs.

## 7. Modelo de solicitação

### CR-XXX — Título

- Data:
- Solicitante:
- Estado: PROPOSED
- Prioridade:
- Responsável:

### Descrição

Descrever a alteração solicitada.

### Justificativa

Descrever o valor empresarial.

### Impactos

- Requisitos:
- Regras de negócio:
- Arquitetura:
- Segurança:
- Infraestrutura:
- Custos:
- Testes:

### Decisão

Registrar aprovação ou rejeição.

### Evidências

Relacionar documentos, commits e testes.

## 8. Histórico

Nenhuma solicitação formal registrada
na criação deste documento.
