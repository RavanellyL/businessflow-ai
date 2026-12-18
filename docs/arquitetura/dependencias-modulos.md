# BusinessFlow AI — Dependências entre Módulos

## 1. Objetivo

Estabelecer fronteiras e dependências
conceituais entre os módulos.

## 2. Convenção

A depende de B significa que
A utiliza um contrato público de B.

A dependência não implica
necessariamente comunicação HTTP.

## 3. Dependências propostas

| Módulo | Dependências funcionais diretas |
|---|---|
| identity | Nenhuma |
| authorization | Nenhuma |
| audit | Nenhuma |
| usage | Nenhuma |
| notifications | Nenhuma |
| companies | authorization, audit |
| employees | identity, companies, authorization, audit |
| dashboard | companies, usage, authorization |
| documents | authorization, ai_gateway, audit |
| ai_gateway | usage |
| rag | documents, ai_gateway, authorization |
| approvals | authorization, audit |
| integrations | authorization, approvals, audit |
| agents | rag, ai_gateway, approvals, integrations, authorization, usage, audit |

## 4. Dependências de infraestrutura

A tabela anterior representa
dependências funcionais.

Dependências de infraestrutura
deverão ser avaliadas separadamente.

Exemplos:

- PostgreSQL.
- SQLAlchemy.
- Configuração.
- Mensageria.
- Armazenamento.
- Observabilidade.
- Provedores externos.

## 5. Regras arquiteturais

### DEP-001

Módulos deverão utilizar
contratos públicos de outros módulos.

### DEP-002

Evitar dependências circulares.

### DEP-003

Agentes não deverão acessar
diretamente APIs de provedores de IA
quando o AI Gateway for responsável
pela operação.

### DEP-004

Operações protegidas deverão
validar autorização.

### DEP-005

Operações críticas deverão
validar aprovação humana.

### DEP-006

Integrações externas deverão
utilizar mecanismos autorizados.

### DEP-007

O acesso aos dados deverá respeitar
a propriedade lógica dos módulos.

### DEP-008

Componentes compartilhados não deverão
se transformar em depósitos genéricos
de regras de negócio.

### DEP-009

A comunicação entre módulos
deverá preservar o contexto empresarial.

### DEP-010

Alterações relevantes nas dependências
deverão ser documentadas e revisadas.

## 6. Dependências proibidas

- AI Gateway dependendo de agentes.
- Auditoria dependendo de agentes.
- Consumo dependendo de RAG.
- Identidade dependendo de integrações.
- Regras de domínio dependendo
  diretamente de frameworks web.
- Módulos acessando detalhes privados
  de outros módulos sem contrato.

## 7. Contexto de autorização

Os contratos de autorização deverão
receber informações de identidade,
empresa e operação.

A origem e a validação dessas
informações deverão ser definidas
durante a modelagem detalhada.

## 8. Validação futura

- Análise de imports.
- Testes de fronteiras.
- Testes de autorização.
- Identificação de ciclos.
- Revisão de contratos.
- Testes de integração.

## 9. Observações

As dependências são propostas iniciais.

A tabela não representa
um grafo completo de implementação.

Os diagramas existentes deverão
ser reconciliados com este documento
durante a validação arquitetural.
