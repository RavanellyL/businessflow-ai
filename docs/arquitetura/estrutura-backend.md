# BusinessFlow AI — Estrutura do Backend

## 1. Objetivo

Definir uma estrutura inicial
para implementação do backend
utilizando Python e FastAPI.

## 2. Organização principal

backend/
    app/
        main.py
        core/
        modules/
        infrastructure/
        workers/
    tests/
    migrations/

## 3. Módulos planejados

- identity
- companies
- employees
- authorization
- dashboard
- documents
- ai_gateway
- rag
- agents
- approvals
- integrations
- notifications
- audit
- usage

## 4. Estrutura interna candidata

modules/
    companies/
        domain/
            entities.py
            exceptions.py
        application/
            contracts.py
            dtos.py
            use_cases/
                create_company.py
        infrastructure/
            models.py
            postgres_repository.py
        presentation/
            routes.py
            schemas.py
        dependencies.py
        public.py

## 5. Domain

Entidades, invariantes,
objetos de valor e eventos.

## 6. Application

Casos de uso, DTOs,
contratos e políticas.

## 7. Infrastructure

Persistência, adaptadores,
integrações e serviços externos.

## 8. Presentation

Endpoints, schemas HTTP
e conversão de respostas.

## 9. Core

Componentes compartilhados
estritamente necessários.

Evitar transformar core
em um conjunto desorganizado
de funcionalidades genéricas.

## 10. Infrastructure compartilhada

Componentes candidatos:

- Configuração de banco de dados.
- Mensageria.
- Observabilidade.
- Configuração de armazenamento.
- Gerenciamento de segredos.

## 11. Workers

Processamentos candidatos:

- Processamento documental.
- Geração de embeddings.
- Execução de agentes.
- Publicação de eventos.
- Notificações.

## 12. Testes

tests/
    unit/
    integration/
    architecture/
    security/
    ai_evaluation/

## 13. Migrações

Utilizar Alembic para controle
das alterações do banco de dados.

## 14. Regras de organização

- Separar responsabilidades.
- Preservar contratos públicos.
- Evitar dependências circulares.
- Manter módulos coesos.
- Proteger regras empresariais.
- Aplicar abstrações proporcionalmente.

## 15. Estado atual

Estrutura proposta.

As pastas de implementação
serão criadas nas etapas posteriores.

Não representa código implementado.
