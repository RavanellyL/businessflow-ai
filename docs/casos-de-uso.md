# Casos de Uso — BusinessFlow AI

## 1. Identificação

Projeto: BusinessFlow AI
Versão: 1.0
Etapa: Engenharia de Software
Status: Proposta inicial

## 2. Objetivo

Especificar as interações entre os atores
e a plataforma BusinessFlow AI.

## 3. Catálogo de casos de uso

### Plataforma empresarial

| ID | Caso de uso |
|---|---|
| UC-001 | Cadastrar empresa |
| UC-002 | Cadastrar funcionário |
| UC-003 | Autenticar usuário |
| UC-004 | Encerrar sessão |
| UC-005 | Recuperar senha |
| UC-006 | Gerenciar perfil |
| UC-007 | Gerenciar permissões |
| UC-008 | Desativar funcionário |
| UC-009 | Consultar dashboard |
| UC-010 | Consultar histórico de atividades |

### Engenharia de IA

| ID | Caso de uso |
|---|---|
| UC-011 | Configurar modelo de IA |
| UC-012 | Interagir com modelo de IA |
| UC-013 | Gerenciar templates de prompts |
| UC-014 | Enviar documento empresarial |
| UC-015 | Consultar documentos utilizando RAG |
| UC-016 | Gerar resposta estruturada |
| UC-017 | Avaliar respostas da IA |
| UC-018 | Consultar consumo de IA |

### Agentes de inteligência artificial

| ID | Caso de uso |
|---|---|
| UC-019 | Solicitar execução de agente |
| UC-020 | Executar fluxo multiagente |
| UC-021 | Aprovar operação crítica |
| UC-022 | Rejeitar operação crítica |
| UC-023 | Cancelar execução |
| UC-024 | Consultar estado da execução |
| UC-025 | Consultar resultado da execução |
| UC-026 | Configurar limites dos agentes |

### Integrações empresariais

| ID | Caso de uso |
|---|---|
| UC-027 | Configurar integração externa |
| UC-028 | Revogar integração |
| UC-029 | Configurar servidor MCP |
| UC-030 | Executar ferramenta externa |
| UC-031 | Receber evento por webhook |

### Administração e monitoramento

| ID | Caso de uso |
|---|---|
| UC-032 | Consultar custos empresariais |
| UC-033 | Configurar limites de consumo |
| UC-034 | Consultar registros de auditoria |
| UC-035 | Gerenciar empresas clientes |
| UC-036 | Suspender empresa cliente |
| UC-037 | Consultar indicadores operacionais |
| UC-038 | Exportar relatório empresarial |

## 4. Especificação detalhada

### UC-001 — Cadastrar empresa

Ator principal:
AT-002 — Proprietário empresarial.

Precondições:
- O cadastro de empresas está disponível.
- O solicitante possui uma identidade válida
  ou realiza seu cadastro inicial.

Gatilho:
Solicitação de cadastro de uma nova empresa.

Fluxo principal:

1. O ator informa os dados empresariais.
2. O sistema valida os dados recebidos.
3. O sistema cria um identificador empresarial.
4. O sistema registra a empresa.
5. O sistema cria o vínculo administrativo inicial.
6. O sistema registra a operação.
7. O sistema confirma o cadastro.

Fluxos alternativos:
- O solicitante já possui uma conta.
- O sistema utiliza a identidade existente,
  após autenticação e validação.

Fluxos de exceção:
- Dados inválidos.
- Identidade não validada.
- Falha na persistência dos dados.

Pós-condições:
- Empresa cadastrada.
- Administrador inicial vinculado.
- Operação registrada.

Requisitos relacionados:
RF-001, RF-008.

Regras relacionadas:
RN-001, RN-002, RN-004, RN-073.

---

### UC-002 — Cadastrar funcionário

Ator principal:
AT-003 — Administrador empresarial.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Permissão de cadastro válida.

Gatilho:
Solicitação de cadastro de funcionário.

Fluxo principal:

1. O ator informa os dados do funcionário.
2. O sistema valida a identidade do solicitante.
3. O sistema verifica o contexto empresarial.
4. O sistema verifica as permissões.
5. O sistema valida os dados recebidos.
6. O sistema cria a identidade quando necessária.
7. O sistema cria o vínculo empresarial.
8. O sistema atribui permissões autorizadas.
9. O sistema registra a operação.
10. O sistema confirma o cadastro.

Fluxos alternativos:
- O funcionário já possui identidade cadastrada.
- O sistema inicia um processo autorizado
  de vinculação à empresa.

Fluxos de exceção:
- Permissão insuficiente.
- Empresa suspensa.
- Dados inválidos.
- Vínculo empresarial duplicado.
- Falha na persistência.

Pós-condições:
- Funcionário vinculado à empresa.
- Permissões registradas.
- Operação auditável.

Requisitos relacionados:
RF-002, RF-007, RF-008.

Regras relacionadas:
RN-003, RN-010, RN-011, RN-012,
RN-015, RN-018.

---

### UC-003 — Autenticar usuário

Ator principal:
Usuário da plataforma.

Precondições:
- Identidade cadastrada.

Gatilho:
Solicitação de autenticação.

Fluxo principal:

1. O ator informa suas credenciais.
2. O sistema valida os dados recebidos.
3. O sistema verifica as credenciais.
4. O sistema verifica o status do usuário.
5. O sistema identifica os vínculos autorizados.
6. O sistema estabelece uma sessão autenticada.
7. O sistema retorna o resultado.

Fluxos alternativos:
- Usuário possui múltiplos vínculos empresariais.
- O sistema permite selecionar um contexto
  empresarial autorizado.

Fluxos de exceção:
- Credenciais inválidas.
- Usuário desativado.
- Limite de tentativas excedido.

Pós-condições:
- Sessão autenticada estabelecida.
- Acesso condicionado às permissões
  e ao contexto empresarial.

Requisitos relacionados:
RF-003, RF-007, RF-008.

Regras relacionadas:
RN-004, RN-011, RN-014, RN-018.

---

### UC-007 — Gerenciar permissões

Ator principal:
AT-003 — Administrador empresarial.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Permissão administrativa válida.

Fluxo principal:

1. O ator seleciona um funcionário.
2. O sistema verifica o vínculo empresarial.
3. O ator solicita alteração das permissões.
4. O sistema valida a autorização do solicitante.
5. O sistema verifica as restrições aplicáveis.
6. O sistema registra as novas permissões.
7. O sistema registra a alteração na auditoria.

Fluxos de exceção:
- Tentativa de acesso a outra empresa.
- Elevação indevida de privilégios.
- Remoção indevida do último administrador.

Pós-condições:
- Permissões atualizadas.
- Alteração auditável.

Requisitos relacionados:
RF-007, RF-008, RF-078.

Regras relacionadas:
RN-003, RN-013, RN-015,
RN-016, RN-017.

---

### UC-014 — Enviar documento empresarial

Ator principal:
Usuário empresarial autorizado.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Permissão de envio válida.

Fluxo principal:

1. O ator seleciona um documento.
2. O sistema valida o contexto empresarial.
3. O sistema valida formato e tamanho.
4. O sistema armazena o documento.
5. O sistema registra seus metadados.
6. O sistema agenda o processamento.
7. O sistema retorna o identificador do documento.
8. O processamento extrai e fragmenta o conteúdo.
9. O sistema gera e armazena embeddings.
10. O sistema atualiza o status do documento.

Fluxos de exceção:
- Formato não permitido.
- Tamanho excedido.
- Permissão insuficiente.
- Falha no armazenamento.
- Falha na extração ou geração de embeddings.

Pós-condições:
- Documento registrado na empresa.
- Status de processamento disponível.
- Documento pesquisável somente após
  processamento bem-sucedido.

Requisitos relacionados:
RF-022, RF-023, RF-024, RF-025, RF-026.

Regras relacionadas:
RN-019, RN-020, RN-021,
RN-022, RN-023, RN-025.

---

### UC-015 — Consultar documentos utilizando RAG

Ator principal:
AT-005 — Funcionário.

Ator secundário:
AT-007 — Provedor de IA.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Permissão de consulta válida.
- Modelo habilitado.
- Limite de consumo disponível.

Fluxo principal:

1. O ator envia uma pergunta.
2. O sistema valida a autorização.
3. O sistema verifica os limites de consumo.
4. O sistema gera a representação vetorial da consulta.
5. O sistema recupera fragmentos autorizados.
6. O sistema organiza o contexto.
7. O sistema envia a solicitação ao modelo.
8. O sistema valida a resposta recebida.
9. O sistema associa as referências verificáveis.
10. O sistema registra o consumo.
11. O sistema retorna a resposta.

Fluxos alternativos:
- Nenhum documento relevante encontrado.
- O sistema informa que não possui
  informações suficientes.

Fluxos de exceção:
- Limite de consumo excedido.
- Provedor indisponível.
- Resposta inválida.
- Falha na recuperação dos documentos.

Pós-condições:
- Resposta ou falha registrada.
- Consumo contabilizado quando aplicável.
- Isolamento empresarial preservado.

Requisitos relacionados:
RF-027, RF-028, RF-029, RF-031,
RF-034, RF-035, RF-036.

Regras relacionadas:
RN-025, RN-026, RN-027, RN-029,
RN-030, RN-031, RN-034, RN-067.

---

### UC-019 — Solicitar execução de agente

Ator principal:
Usuário empresarial autorizado.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Agente habilitado.
- Permissão de execução válida.
- Limite de consumo disponível.

Fluxo principal:

1. O ator informa uma tarefa.
2. O sistema valida o contexto empresarial.
3. O sistema verifica as permissões.
4. O sistema verifica os limites de consumo.
5. O sistema registra uma nova execução.
6. O orquestrador interpreta a tarefa.
7. O sistema seleciona agentes autorizados.
8. Os agentes planejam e executam etapas permitidas.
9. O sistema valida cada utilização de ferramenta.
10. O supervisor avalia os resultados.
11. O sistema registra o estado final.
12. O resultado é disponibilizado ao ator.

Fluxos alternativos:
- Uma operação crítica é identificada.
- A execução entra em WAITING_APPROVAL.
- O sistema inicia o UC-021 ou UC-022,
  conforme a decisão humana.

Fluxos de exceção:
- Permissão insuficiente.
- Ferramenta não autorizada.
- Limite de consumo excedido.
- Tempo máximo excedido.
- Falha durante a execução.

Pós-condições:
- Execução registrada.
- Estado atualizado.
- Resultados e consumo rastreáveis.

Requisitos relacionados:
RF-038, RF-044, RF-047, RF-049,
RF-050, RF-051, RF-053, RF-054,
RF-055, RF-056, RF-057.

Regras relacionadas:
RN-036, RN-037, RN-038, RN-039,
RN-041, RN-042, RN-043, RN-044,
RN-048, RN-049.

---

### UC-021 — Aprovar operação crítica

Ator principal:
AT-004 — Gestor empresarial autorizado.

Precondições:
- Usuário autenticado.
- Permissão de aprovação válida.
- Execução aguardando aprovação.
- Solicitação de aprovação dentro da validade.

Fluxo principal:

1. O ator consulta a solicitação.
2. O sistema apresenta a operação pretendida.
3. O ator analisa os dados e efeitos esperados.
4. O ator confirma a aprovação.
5. O sistema valida a autorização.
6. O sistema registra a aprovação.
7. O sistema agenda a retomada da execução.
8. O sistema revalida permissões e limites.
9. A operação autorizada é executada.
10. O sistema registra o resultado.

Fluxos de exceção:
- Aprovação expirada.
- Permissão insuficiente.
- Operação alterada após a aprovação.
- Execução cancelada.
- Falha na operação externa.

Pós-condições:
- Decisão humana registrada.
- Execução retomada quando autorizada.
- Resultado da operação auditável.

Requisitos relacionados:
RF-051, RF-053, RF-079.

Regras relacionadas:
RN-044, RN-045, RN-050, RN-051,
RN-052, RN-054, RN-055, RN-056,
RN-057.

---

### UC-022 — Rejeitar operação crítica

Ator principal:
AT-004 — Gestor empresarial autorizado.

Precondições:
- Usuário autenticado.
- Permissão de aprovação válida.
- Solicitação pendente.

Fluxo principal:

1. O ator consulta a solicitação.
2. O ator analisa a operação.
3. O ator informa a rejeição.
4. O sistema valida a autorização.
5. O sistema registra a decisão.
6. O sistema impede a operação rejeitada.
7. O sistema atualiza o estado da execução.

Fluxos de exceção:
- Solicitação inexistente.
- Permissão insuficiente.
- Solicitação já finalizada.

Pós-condições:
- Rejeição registrada.
- Operação crítica não executada.

Requisitos relacionados:
RF-051, RF-053, RF-079.

Regras relacionadas:
RN-051, RN-053, RN-056.

---

### UC-027 — Configurar integração externa

Ator principal:
AT-003 — Administrador empresarial.

Ator secundário:
AT-008 — Sistema externo.

Precondições:
- Usuário autenticado.
- Empresa ativa.
- Permissão de configuração válida.

Fluxo principal:

1. O ator seleciona uma integração.
2. O sistema apresenta os escopos solicitados.
3. O ator inicia a autorização.
4. O serviço externo valida a autorização.
5. O sistema recebe as credenciais autorizadas.
6. O sistema protege as credenciais.
7. O sistema vincula a integração à empresa.
8. O sistema valida a conexão.
9. O sistema registra a operação.

Fluxos de exceção:
- Autorização recusada.
- Credenciais inválidas.
- Escopos insuficientes.
- Serviço externo indisponível.

Pós-condições:
- Integração configurada quando bem-sucedida.
- Credenciais protegidas.
- Escopos autorizados registrados.

Requisitos relacionados:
RF-064, RF-068, RF-069.

Regras relacionadas:
RN-058, RN-059, RN-060,
RN-061, RN-062.

## 5. Considerações

O catálogo representa uma identificação inicial
dos casos de uso da plataforma.

Os casos de uso detalhados deverão ser revisados
durante a definição do MVP e da arquitetura.

Os demais casos deverão ser detalhados antes
de suas respectivas implementações.

A rastreabilidade completa com os requisitos
será validada posteriormente.
