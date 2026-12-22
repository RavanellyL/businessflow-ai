# BusinessFlow AI — Clean Architecture

## 1. Identificação

- Projeto: BusinessFlow AI
- Etapa: Arquitetura de Software
- Versão: 1.0
- Status: Proposta arquitetural
- Baseline: engineering-v1.0

## 2. Objetivo

Organizar os componentes da plataforma
de maneira que as regras de negócio
sejam protegidas contra dependências
desnecessárias de tecnologias externas.

## 3. Estratégia arquitetural

Combinar:

- Monólito modular.
- Clean Architecture.
- Princípios SOLID.
- Inversão de dependências.
- Contratos públicos entre módulos.
- Processamento assíncrono.

## 4. Camadas propostas

- Domain.
- Application.
- Infrastructure.
- Presentation.

## 5. Domain

Responsável por:

- Entidades.
- Objetos de valor.
- Regras de negócio.
- Invariantes.
- Eventos de domínio.
- Exceções de domínio.

## 6. Application

Responsável por:

- Casos de uso.
- Contratos.
- DTOs.
- Coordenação de operações.
- Políticas de aplicação.
- Coordenação transacional.

## 7. Infrastructure

Responsável por:

- Persistência.
- SQLAlchemy.
- PostgreSQL.
- pgvector.
- Armazenamento documental.
- Mensageria.
- Provedores de inteligência artificial.
- Adaptadores LangGraph.
- Integrações externas.
- Clientes MCP.

## 8. Presentation

Responsável por:

- Endpoints FastAPI.
- Schemas HTTP.
- Controllers.
- Conversão de requisições.
- Conversão de respostas.
- Tratamento de erros HTTP.

## 9. Regra de dependência

As dependências de código deverão
apontar para as políticas internas.

Domain não deverá depender
de frameworks ou infraestrutura.

Application deverá utilizar contratos
para operações externas relevantes.

## 10. Composição de dependências

Implementações concretas deverão
ser conectadas aos casos de uso
em mecanismos de composição.

## 11. Testabilidade

Avaliar:

- Testes unitários de domínio.
- Testes de casos de uso.
- Testes de contratos.
- Testes de integração.
- Testes de segurança.
- Testes arquiteturais.

## 12. Segurança

Preservar:

- Isolamento empresarial.
- Autorização.
- Aprovação humana.
- Limites de consumo.
- Auditoria.
- Proteção de credenciais.

## 13. Trade-offs

Evitar:

- Abstrações especulativas.
- Duplicação desnecessária.
- Fragmentação excessiva.
- Complexidade sem benefício.
- Dependências circulares.

## 14. Referências conceituais

- Clean Architecture — Robert C. Martin.
- Princípios SOLID.
- Fundamentos da Arquitetura de Software.
- Documentação arquitetural do BusinessFlow AI.

## 15. Estado atual

Arquitetura proposta.

Implementação, testes e validação
arquitetural ainda pendentes.
