# Regras de negócio: Diário de frequência

Fonte única: PDF "Teste prático de Flutter/PWA", DemandaNet Educação.
Este arquivo contém somente o que está no PDF. A seção de origem aparece entre parênteses.

## Cenário e telas

- **R01** (seção 2): Há um único professor, já identificado no aplicativo, com acesso a 3 turmas de uma escola fictícia. Cada turma tem 10 alunos.
- **R02** (seção 2): A tela Turmas lista as 3 turmas com nome, turno e quantidade de alunos e permite abrir a chamada de uma turma.
- **R03** (seção 2): A tela Chamada mostra turma, data e alunos em ordem alfabética. Permite informar a situação de cada aluno, visualizar os totais e salvar.
- **R04** (seção 2): A tela Histórico lista as chamadas salvas com turma, data e resumo de frequência e permite abrir e editar uma chamada.
- **R05** (seção 3): O fluxo principal é: selecionar turma, escolher data, preencher frequência, salvar, consultar no histórico e editar, se necessário.

## Regras da chamada

- **R06** (seção 4): Uma chamada é identificada pela combinação turma + data. Existe no máximo uma chamada salva para essa combinação.
- **R07** (seção 4): Abrir uma combinação já registrada carrega seus dados. Salvar novamente atualiza o registro.
- **R08** (seção 4): A data inicial é a data atual do dispositivo.
- **R09** (seção 4): Datas passadas são permitidas. Datas futuras são bloqueadas.
- **R10** (seção 4): A chamada vale para o dia inteiro, sem divisão por aula ou disciplina.
- **R11** (seção 4): Em uma chamada nova, todos os alunos começam como "Não informado". As opções são: Presente, Falta e Falta justificada.
- **R12** (seção 4): Só é possível salvar quando todos os alunos tiverem uma situação definida. Se houver pendências, o aplicativo exibe uma mensagem clara e preserva o preenchimento.
- **R13** (seção 4): Falta justificada exige observação com pelo menos um caractere diferente de espaço.
- **R14** (seção 4): Se a situação mudar, a justificativa deixa de ser obrigatória e não é salva para Presente ou Falta.
- **R15** (seção 4): O aplicativo exibe os totais de presentes, ausentes e não informados. O total de ausentes soma Falta e Falta justificada.

## Salvamento

- **R16** (seção 4): Ao salvar, a operação é confirmada visualmente.
- **R17** (seção 4): Se o armazenamento falhar, o aplicativo informa o problema sem sinalizar sucesso.
- **R18** (seção 4): Os registros salvos continuam disponíveis após atualizar ou fechar e reabrir o navegador, no mesmo dispositivo e perfil. Não é necessário salvar automaticamente alterações ainda não confirmadas.

## Requisitos técnicos

- **R19** (seção 5): O aplicativo usa Flutter com Dart, tendo a web como plataforma de entrega.
- **R20** (seção 5): A interface é utilizável no celular e no computador, sem cortes de conteúdo ou rolagem horizontal na tela inteira.
- **R21** (seção 5): O aplicativo é publicado em um link HTTPS acessível, com nome, ícone e os recursos necessários para instalação como PWA.
- **R22** (seção 5): São usados dados fictícios locais em JSON e persistência local.

## Dados

- **R23** (seção 6): O JSON local contém as turmas abaixo, com os identificadores informados.

| ID da turma | Nome | Turno | Alunos |
|---|---|---|---|
| T01 | 1º ano A | Manhã | 10 alunos: A01 a A10 |
| T02 | 2º ano A | Manhã | 10 alunos: A11 a A20 |
| T03 | 3º ano B | Tarde | 10 alunos: A21 a A30 |

- **R24** (seção 6): Os nomes dos alunos podem ser inventados. Não são utilizados dados reais de pessoas ou de clientes.
- **R25** (seção 6): Cada aluno tem identificador único, nome e vínculo com uma turma.
- **R26** (seção 6): Cada chamada guarda turma, data, situação de cada aluno e justificativa quando aplicável.

## Entrega

- **R27** (seção 7): São entregues o link do aplicativo publicado e o código-fonte, em repositório acessível à avaliação ou arquivo ZIP, sem senhas, tokens ou credenciais.
- **R28** (seções 1, 5 e 7): O README informa: versão do Flutter, passos para executar e gerar a versão web, bibliotecas principais, decisões técnicas, validação da instalação PWA (navegador utilizado e como instalar), uso de IA e limitações ou pendências.
- **R29** (seção 7): A entrega inclui um registro breve do que foi verificado manualmente. Testes automatizados são opcionais.
- **R30** (seção 8): Se alguma funcionalidade ficar pendente, a limitação é descrita na entrega.

## Fora do escopo

- **R31** (seções 2 e 5): Não fazem parte do escopo: login, cadastro de usuários, permissões, notificações, relatórios em PDF, publicação em lojas, sincronização entre dispositivos e funcionamento sem internet.
- **R32** (seção 5): Não é necessário cadastrar, excluir ou transferir alunos e turmas.
- **R33** (seção 5): Não é necessário backend, API, banco remoto ou integração com sistemas existentes.
