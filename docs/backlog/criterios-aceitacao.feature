# language: pt

# Descrever os comportamentos críticos do produto
Funcionalidade: Operações empresariais seguras

  # Validar o cadastro empresarial
  Cenário: Cadastrar uma empresa com dados válidos
    Dado que o proprietário possui identidade validada
    E fornece dados empresariais válidos
    Quando solicita o cadastro da empresa
    Então a empresa deve ser criada
    E um vínculo administrativo deve ser criado
    E a operação deve ser auditada

  # Validar consistência transacional
  Cenário: Falha durante o cadastro empresarial
    Dado que o cadastro de uma empresa foi iniciado
    Quando ocorre uma falha antes da confirmação da transação
    Então as alterações da transação devem ser revertidas
    E nenhuma empresa parcialmente configurada deve permanecer

  # Validar permissões de funcionários
  Cenário: Cadastrar funcionário autorizado
    Dado que o administrador está autenticado
    E possui permissão para cadastrar funcionários
    Quando solicita um cadastro válido
    Então o vínculo empresarial deve ser criado
    E a operação deve ser auditada

  # Impedir cadastro sem autorização
  Cenário: Cadastro de funcionário sem permissão
    Dado que o usuário está autenticado
    E não possui permissão de cadastro
    Quando solicita o cadastro de um funcionário
    Então a operação deve ser negada
    E nenhum vínculo deve ser criado

  # Validar autenticação
  Cenário: Autenticação com credenciais válidas
    Dado que o usuário possui uma conta ativa
    Quando apresenta credenciais válidas
    Então uma sessão autenticada deve ser criada

  # Impedir acesso de usuário desativado
  Cenário: Autenticação de usuário desativado
    Dado que o usuário possui uma conta desativada
    Quando solicita autenticação
    Então o acesso deve ser negado

  # Validar isolamento empresarial
  Cenário: Tentativa de acessar outra empresa
    Dado que o usuário pertence à empresa A
    E não possui vínculo autorizado com a empresa B
    Quando solicita um recurso privado da empresa B
    Então o acesso deve ser negado
    E nenhum dado privado deve ser retornado

  # Validar documentos
  Cenário: Documento ainda não processado
    Dado que um documento possui estado PENDING
    Quando o usuário realiza uma consulta documental
    Então o documento não deve ser utilizado como fonte

  # Validar recuperação vetorial
  Cenário: Consulta RAG autorizada
    Dado que existem documentos autorizados no estado READY
    Quando o usuário realiza uma pergunta relevante
    Então somente fragmentos autorizados devem ser recuperados
    E a resposta deve apresentar referências verificáveis

  # Evitar respostas sem fundamentação
  Cenário: Contexto documental insuficiente
    Dado que não existem informações suficientes
    Quando o usuário realiza uma consulta documental
    Então o sistema deve informar a limitação
    E não deve apresentar referências inexistentes

  # Validar isolamento dos embeddings
  Cenário: Consulta vetorial entre empresas
    Dado que existem documentos privados da empresa B
    E o usuário possui acesso somente à empresa A
    Quando realiza uma pesquisa semântica
    Então fragmentos da empresa B não devem ser recuperados

  # Validar limites de consumo
  Cenário: Limite de consumo excedido
    Dado que a empresa atingiu seu limite obrigatório
    Quando solicita uma nova operação de IA
    Então a operação deve ser bloqueada
    E nenhum novo consumo não autorizado deve ser iniciado

  # Validar ferramentas de agentes
  Cenário: Agente solicita ferramenta não autorizada
    Dado que uma execução de agente está ativa
    Quando o agente solicita uma ferramenta proibida
    Então a execução da ferramenta deve ser bloqueada
    E a tentativa deve ser registrada

  # Exigir aprovação humana
  Cenário: Operação crítica sem aprovação
    Dado que um agente preparou uma operação crítica
    E não existe aprovação humana válida
    Quando solicita a execução da operação
    Então a operação não deve ser executada
    E uma solicitação de aprovação deve ser registrada

  # Validar aprovação humana
  Cenário: Operação crítica aprovada
    Dado que existe uma solicitação de aprovação pendente
    E o gestor possui autorização para aprovar
    Quando o gestor aprova a operação dentro do prazo
    Então a decisão deve ser registrada
    E a execução deve ser agendada para retomada
    E as permissões devem ser revalidadas antes da operação

  # Impedir operação rejeitada
  Cenário: Operação crítica rejeitada
    Dado que existe uma solicitação de aprovação pendente
    Quando um gestor autorizado rejeita a operação
    Então a rejeição deve ser registrada
    E a operação não deve ser executada

  # Impedir utilização de aprovação expirada
  Cenário: Aprovação fora do prazo
    Dado que o prazo da solicitação expirou
    Quando o gestor tenta aprovar a operação
    Então a aprovação deve ser recusada
    E a operação deve permanecer bloqueada

  # Impedir alterações após aprovação
  Cenário: Parâmetros alterados após aprovação
    Dado que uma operação foi aprovada
    Quando seus parâmetros relevantes são modificados
    Então a aprovação anterior não deve autorizar a execução
    E uma nova aprovação deve ser exigida

  # Validar revogação de integração
  Cenário: Integração revogada
    Dado que uma integração empresarial foi revogada
    Quando um agente solicita sua utilização
    Então a operação deve ser bloqueada

  # Evitar efeitos externos duplicados
  Cenário: Repetição de operação crítica confirmada
    Dado que uma operação crítica já foi executada
    E seu resultado foi confirmado
    Quando a mesma operação é recebida novamente
    Então o efeito externo não deve ser duplicado