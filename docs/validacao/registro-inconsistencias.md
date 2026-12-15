# BusinessFlow AI — Registro de Inconsistências

## 1. Objetivo

Registrar problemas, divergências e lacunas
identificados durante a revisão documental.

## 2. Estados

- OPEN: problema identificado.
- IN_REVIEW: problema em análise.
- RESOLVED: tratamento definido e confirmado.
- DEFERRED: tratamento adiado justificadamente.

## INC-001 — Distribuição das prioridades

- Severidade: Baixa
- Estado: RESOLVED

### Resultado da conferência

- Must Have: 58.
- Should Have: 20.
- Could Have: 2.
- Total: 80 requisitos.

A distribuição foi confirmada.

## INC-002 — Dependências de autenticação

- Severidade: Alta
- Estado: OPEN

### Problema

O planejamento permite interpretar que operações
protegidas serão disponibilizadas antes da autenticação.

### Tratamento

Implementar identidade, autorização e isolamento
antes de disponibilizar operações protegidas.

Revisar o planejamento das Sprints 2 e 3.

## INC-003 — Governança dos agentes

- Severidade: Crítica
- Estado: OPEN

### Problema

A governança avançada aparece após a etapa
inicial de desenvolvimento dos agentes.

### Tratamento

Implementar controles básicos desde o início.

Utilizar ferramentas simuladas até que
a governança necessária esteja validada.

## INC-004 — Disponibilidade

- Severidade: Alta
- Estado: OPEN

### Problema

A implantação inicial em uma única EC2
não garante disponibilidade de 99,9%.

### Tratamento

Medir disponibilidade real.

Avaliar redundância e recuperação
na arquitetura de produção.

## INC-005 — Qualidade da IA

- Severidade: Alta
- Estado: OPEN

### Problema

Os critérios quantitativos de qualidade
ainda não foram completamente definidos.

### Tratamento

Criar datasets de avaliação.

Definir métricas de recuperação,
fundamentação e qualidade das respostas.

## INC-006 — Rastreabilidade parcial

- Severidade: Média
- Estado: OPEN

### Problema

Nem todos os requisitos possuem histórias
e testes individualmente relacionados.

### Tratamento

Expandir a matriz durante o refinamento.

## INC-007 — Idempotência

- Severidade: Alta
- Estado: OPEN

### Problema

Falhas de comunicação podem produzir
resultados externos incertos.

### Tratamento

Definir chaves de idempotência,
reconciliação e políticas de repetição.

## INC-008 — Concorrência documental

- Severidade: Alta
- Estado: OPEN

### Problema

Um documento pode ser excluído enquanto
seu processamento estiver em andamento.

### Tratamento

Revalidar estado e autorização antes
de publicar fragmentos e embeddings.

## 3. Diretrizes

Inconsistências críticas deverão ser tratadas
antes da disponibilização das operações afetadas.

O registro de um tratamento planejado
não comprova sua implementação.
