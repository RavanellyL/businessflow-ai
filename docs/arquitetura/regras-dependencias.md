# BusinessFlow AI — Regras de Dependências

## 1. Objetivo

Controlar dependências entre camadas
e preservar a independência
das regras de negócio.

## DEP-001 — Domain

Domain não deverá depender
das demais camadas do módulo.

## DEP-002 — Application

Application poderá depender
de entidades e contratos internos.

## DEP-003 — Infrastructure

Infrastructure deverá implementar
os contratos necessários
às operações da aplicação.

## DEP-004 — Presentation

Presentation deverá acessar
as funcionalidades empresariais
por meio de casos de uso
ou contratos públicos autorizados.

## DEP-005 — Frameworks

Entidades de domínio não deverão
depender diretamente de frameworks.

## DEP-006 — Persistência

Casos de uso não deverão depender
diretamente de repositórios concretos.

## DEP-007 — Provedores de IA

Isolar detalhes dos SDKs externos
em adaptadores apropriados.

## DEP-008 — Agentes

Separar políticas empresariais
dos detalhes do framework de agentes.

## DEP-009 — Contratos

Definir contratos com entradas,
saídas e comportamentos esperados.

## DEP-010 — Injeção de dependências

Fornecer implementações concretas
por mecanismos de composição.

## DEP-011 — Composição

A raiz de composição poderá conhecer
contratos e implementações concretas.

## DEP-012 — Comunicação entre módulos

Utilizar contratos públicos.

Evitar importação de componentes
privados de outros módulos.

## DEP-013 — Dependências circulares

Evitar ciclos entre camadas
e entre módulos.

## DEP-014 — Segurança

Nenhuma dependência deverá permitir
contornar autorização, isolamento
ou aprovação humana.

## DEP-015 — Contexto empresarial

Preservar o contexto empresarial
nas operações protegidas.

## DEP-016 — Transações

Coordenar operações atômicas
por unidades de trabalho apropriadas.

## DEP-017 — Testabilidade

Permitir substituição controlada
de dependências externas em testes.

## DEP-018 — Exceções

Documentar exceções arquiteturais
e seus respectivos trade-offs.

## 2. Matriz de dependências

| Origem | Destino | Permitida |
|---|---|---|
| Presentation | Application | Sim |
| Application | Domain | Sim |
| Infrastructure | Application | Sim |
| Infrastructure | Domain | Sim |
| Domain | Infrastructure | Não |
| Domain | Presentation | Não |
| Domain | Application | Não |
| Application | Infrastructure concreta | Não |
| Application | Presentation | Não |
| Composition Root | Implementações concretas | Sim |

## 3. Validação futura

Avaliar:

- Revisões de código.
- Análise de imports.
- Testes arquiteturais.
- Import Linter.
- Testes de contratos.
- Verificação de dependências circulares.

## 4. Estado atual

Regras documentadas.

Aplicação automatizada pendente.
