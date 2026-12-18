# BusinessFlow AI — Métricas de Modularidade

## 1. Objetivo

Estabelecer métricas para avaliar
a estrutura e as dependências
dos componentes da plataforma.

## 2. MM-001 — Acoplamento aferente

Símbolo: Ca.

Quantidade de componentes externos
que dependem do componente analisado.

## 3. MM-002 — Acoplamento eferente

Símbolo: Ce.

Quantidade de componentes externos
dos quais o componente depende.

## 4. MM-003 — Instabilidade

Fórmula:

I = Ce / (Ca + Ce)

Intervalo: 0 a 1.

Quando Ca e Ce forem iguais a zero,
a métrica deverá ser considerada
não definida.

## 5. MM-004 — Abstração

Fórmula:

A = Na / Nc

Na: quantidade de tipos abstratos.

Nc: quantidade total de tipos
considerados no componente.

Quando Nc for igual a zero,
a métrica será considerada
não definida.

## 6. MM-005 — Distância da sequência principal

Fórmula:

D = |A + I - 1|

Intervalo: 0 a 1.

A métrica deverá ser interpretada
considerando o contexto arquitetural.

## 7. MM-006 — Dependências circulares

Identificar ciclos entre módulos.

Objetivo inicial:

Nenhum ciclo não autorizado
entre os módulos de negócio.

## 8. MM-007 — Violação de fronteiras

Identificar acessos indevidos
a componentes internos de outros módulos.

Objetivo inicial:

Nenhuma violação não autorizada.

## 9. Exemplo didático

Componente: AI Gateway.

Valores hipotéticos:

- Ca: 6.
- Ce: 2.
- Na: 7.
- Nc: 10.

Instabilidade:

I = 2 / 8 = 0,25.

Abstração:

A = 7 / 10 = 0,70.

Distância:

D = |0,70 + 0,25 - 1| = 0,05.

## 10. Estratégia de medição

Definir uma unidade de análise
consistente para cada avaliação.

As dependências deverão ser contadas
entre componentes distintos.

As métricas deverão ser coletadas
após a implementação dos módulos.

## 11. Ferramentas candidatas

- Ruff.
- Pylint.
- Import Linter.
- Pydeps.
- Pytest.

A seleção dependerá das necessidades
de análise e das capacidades
de cada ferramenta.

## 12. Limitações

As métricas não substituem
revisões arquiteturais.

Uma distância reduzida não garante
segurança, qualidade ou desempenho.

Os valores apresentados são didáticos.

Não existem medições reais
do backend nesta etapa.
