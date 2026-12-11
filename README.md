# Diário de frequência

Aplicativo web para um professor registrar e consultar a frequência dos alunos. Desenvolvido em Flutter para o teste prático da DemandaNet Educação.

> **Situação atual:** concluído para a entrega. O fluxo principal funciona: escolher a turma e a data, preencher a frequência, salvar, consultar no histórico e editar. O aplicativo está publicado e foi instalado como PWA no Android, no iPhone e no Windows.

**Link do aplicativo:** https://maisummatheus.github.io/diario-frequencia/

As regras seguidas no projeto estão em [REGRAS_DE_NEGOCIO.md](REGRAS_DE_NEGOCIO.md).

## Versões

- Flutter 3.44.6 (canal stable)
- Dart 3.12.2

## Como executar

É preciso ter o Flutter e o Google Chrome instalados.

```bash
git clone https://github.com/MaisUmMatheus/diario-frequencia.git
cd diario-frequencia
flutter pub get
flutter run -d chrome
```

## Como rodar os testes

```bash
flutter test
```

Os testes unitários ficam em `test/chamada_test.dart` e conferem as regras dos modelos, sem abrir as telas.

## Como gerar a versão web

```bash
flutter build web
```

Os arquivos finais ficam na pasta `build/web`.

## Como publicar

O aplicativo fica no GitHub Pages, que entrega a branch `gh-pages`. Essa branch guarda somente os arquivos da versão web. O código fica na branch `main`.

1. Gerar a versão web com o caminho do endereço publicado:

   ```powershell
   flutter build web --base-href /diario-frequencia/
   ```

2. Enviar o conteúdo de `build/web` para a branch `gh-pages`.

O `--base-href` é necessário porque o aplicativo fica em uma subpasta do endereço, e não na raiz.

## Organização do código

| Pasta | Papel |
|---|---|
| `assets/` | Dados fictícios em JSON |
| `lib/modelos/` | Turma, aluno e chamada, com as regras de negócio |
| `lib/servicos/` | Leitura do JSON e salvamento no navegador |
| `lib/telas/` | Turmas, Chamada e Histórico |
| `lib/componentes/` | Partes visuais usadas pelas telas |
| `lib/utilidades/` | Funções de apoio, como a formatação da data e as cores |
| `test/` | Testes unitários das regras |

## Bibliotecas principais

| Biblioteca | Para que serve | Motivo da escolha |
|---|---|---|
| `flutter_localizations` | Deixa em português os textos do próprio Flutter, como os do calendário | Vem com o Flutter |
| `shared_preferences` | Guarda as chamadas no navegador | É simples, mantida pela equipe do Flutter e suficiente para poucos dados |

## Decisões técnicas

### Projeto

| Decisão | Motivo |
|---|---|
| Criar o projeto somente para a web | É a plataforma de entrega pedida |
| Começar com o modelo vazio do Flutter (`--empty`) | Evita código de exemplo que não seria usado |
| Manter o Flutter 3.44.6 | Evita que uma atualização cause problemas perto da entrega |
| Usar `package:flutter/material.dart` | É o pacote visual que acompanha a versão instalada |
| Controlar o estado com `setState` | O aplicativo é pequeno e não precisa de outra biblioteca |
| Publicar no GitHub Pages | É gratuito, usa HTTPS e aproveita o mesmo repositório |
| Usar um nome curto, "Frequência", embaixo do ícone | O nome completo poderia aparecer cortado no celular |
| Ter uma versão do ícone com mais margem | O Android pode cortar o ícone em círculo |

### Dados e regras

| Decisão | Motivo |
|---|---|
| As regras ficam nos modelos, não nas telas | Valem em qualquer tela e ficam em um só lugar |
| Cada aluno guarda o identificador da sua turma | É o vínculo entre aluno e turma |
| Quantidade de alunos e totais são calculados | O número mostrado sempre combina com a lista |
| A data da chamada é guardada sem a hora | A chamada vale para o dia inteiro |
| A justificativa é apagada quando a situação muda | Evita salvar justificativa para Presente ou Falta |
| Data futura é bloqueada no calendário e no modelo | O calendário orienta o professor e o modelo garante a regra |
| O nome do professor é fixo e fictício | Há um único professor, já identificado, sem login |
| Testes unitários só nos modelos | As regras ficam nos modelos, então dá para testá-las sem abrir telas. Telas e salvamento foram verificados manualmente |

### Salvamento

| Decisão | Motivo |
|---|---|
| Uma chave para cada turma e data, como `chamada_T01_2026-12-10` | Impede duas chamadas para a mesma combinação |
| A mensagem de sucesso só aparece depois que o salvamento termina | Se houver falha, o professor não recebe uma confirmação errada |

### Telas

| Decisão | Motivo |
|---|---|
| O histórico abre a mesma tela de Chamada para editar | As regras são as mesmas e o código não se repete |
| O histórico é recarregado quando o professor volta da chamada | O resumo não fica desatualizado |
| As chamadas mais recentes aparecem primeiro | Facilita encontrar a última chamada |
| Os totais ficam fixos no topo | Continuam visíveis durante o preenchimento |
| A largura do conteúdo é limitada a 700 pixels | No computador, as linhas não ficam esticadas |
| O calendário começa no ano 2000 | O Flutter exige uma data inicial; o teste não define limite para datas passadas |

### Design

| Decisão | Motivo |
|---|---|
| As cores ficam em um só arquivo (`cores.dart`) | Para trocar uma cor, basta mudar em um lugar |
| Cada situação tem uma cor: verde, vermelho e marrom | O professor vê a situação de relance; o texto continua no botão para quem não distingue cores |
| O aluno sem situação ganha borda azul, e o rodapé mostra quantos faltam | O professor vê o que falta antes de tentar salvar |
| O botão de salvar fica sempre ativo | Com pendências, o clique mostra a mensagem do que falta |
| O histórico é separado por data e tem uma barra de presença | Fica mais fácil comparar os dias |
| Uma tela inicial carrega as turmas uma vez e mostra a barra de abas | As abas Turmas e Histórico usam a mesma lista |
| O histórico é recriado a cada visita à aba | Sempre mostra as últimas chamadas salvas |
| Se a chamada não puder ser lida, o botão de salvar não aparece | Evita gravar uma chamada em branco por cima de uma já salva |
| Não foram incluídos avisos como "Falta fazer hoje" | O teste não pede esse controle; seria uma regra a mais |

## Instalação como PWA

Instalação validada em 11/12/2026:

| Aparelho | Resultado |
|---|---|
| Celular Android, no Chrome | Instalado na tela inicial com o nome "Frequência" e o ícone do aplicativo. As chamadas continuaram salvas depois de fechar e abrir o aplicativo |
| iPhone, com iOS, no Safari | Instalado na tela de início. O aplicativo abriu corretamente e todas as funcionalidades funcionaram |
| Computador com Windows, no Chrome | Instalado como aplicativo em janela própria, com atalho na área de trabalho. As chamadas continuaram salvas depois de fechar e abrir o aplicativo |
| Computador com Windows, no Microsoft Edge | Instalado como aplicativo. Tudo funcionou normalmente |

Navegadores utilizados: Chrome no Android e no Windows, Microsoft Edge no Windows e Safari no iPhone.

Para instalar, abra o link do aplicativo e siga o caminho do seu aparelho:

- **Computador, no Chrome:** botão de instalar, no fim da barra de endereço. Se ele não aparecer, menu ⋮, "Transmitir, salvar e compartilhar" e "Instalar página como app".
- **Android, no Chrome:** menu e depois "Instalar app" ou "Adicionar à tela inicial".
- **Computador, no Microsoft Edge:** botão de instalar na barra de endereço, ou menu ···, "Aplicativos" e "Instalar este site como um aplicativo".
- **iPhone, no Safari:** "Compartilhar" e depois "Adicionar à Tela de Início".

O aplicativo precisa de internet para abrir. O funcionamento offline está fora do escopo do teste.

## Uso de IA

Foi utilizado o Claude Code, da Anthropic. Ele ajudou a:

- ler o documento do teste e organizar as regras em `REGRAS_DE_NEGOCIO.md`;
- criar a base do projeto e verificar o ambiente;
- pesquisar os requisitos de instalação de um PWA;
- escrever o código, em partes pequenas, com explicação de cada parte;
- testar o aplicativo no navegador;
- escrever este README e organizar os commits.

As decisões de escopo, nome, ícone e design e a aprovação de cada parte foram minhas. As regras de trabalho com a IA e a lista de regras do teste foram definidas antes de começar o código.

## Verificações manuais

Verificações feitas no navegador com o apoio do Claude Code, exceto as marcadas como "teste feito por mim" ou "teste em aparelho real".

| Data | O que foi verificado | Resultado |
|---|---|---|
| 10/12/2026 | Abertura do projeto inicial em um servidor local | Abriu e mostrou o texto inicial |
| 10/12/2026 | Lista com as 3 turmas, turno e 10 alunos em cada | Correto |
| 10/12/2026 | Situações, justificativa e totais da chamada | Totais corretos e campo de justificativa só para Falta justificada |
| 10/12/2026 | Data futura, pelo calendário e digitada | Bloqueada |
| 10/12/2026 | Salvar com alunos pendentes | Mostrou a mensagem e manteve o preenchimento |
| 10/12/2026 | Justificativa vazia ou só com espaços | Não salvou |
| 10/12/2026 | Salvar uma chamada completa | Mostrou a confirmação |
| 10/12/2026 | Atualizar a página depois de salvar | Os dados continuaram salvos |
| 10/12/2026 | Fechar o Chrome e abrir o endereço de novo (teste feito por mim) | Os dados continuaram salvos |
| 10/12/2026 | Falha de armazenamento simulada | Avisou o problema, sem mostrar sucesso |
| 10/12/2026 | Abrir e editar uma chamada pelo histórico | Atualizou o resumo, sem duplicar a chamada |
| 10/12/2026 | Larguras de celular e de computador, entre 320 e 1280 pixels | Sem cortes e sem rolagem horizontal |
| 10/12/2026 | Nome e ícones do aplicativo, no servidor local | Corretos nos tamanhos declarados |
| 10/12/2026 | Link publicado: salvar uma chamada, atualizar a página e abrir o histórico | Funcionou, com os dados salvos |
| 10/12/2026 | Abrir o endereço com `http` | Foi levado para o HTTPS |
| 11/12/2026 | Instalação no Android, no Chrome (teste feito por mim) | Nome, ícone e dados salvos corretos |
| 11/12/2026 | Instalação no iPhone, com iOS, no Safari (teste em aparelho real) | Abriu corretamente, com todas as funcionalidades |
| 11/12/2026 | Instalação no Windows, no Chrome (teste feito por mim) | Janela própria, atalho e dados salvos corretos |
| 11/12/2026 | Instalação no Windows, no Microsoft Edge (teste feito por mim) | Tudo funcionou normalmente |
| 11/12/2026 | Design novo: marcar, salvar, pendências e justificativa | Mesmas regras de antes, com o visual novo |
| 11/12/2026 | Design novo em 320, 375 e 1280 pixels | Sem cortes e sem rolagem horizontal |
| 11/12/2026 | Leitura dos dados falhando, no histórico e na chamada | Mostrou o erro e não deixou salvar por cima |
| 11/12/2026 | Design novo no aplicativo instalado, no celular Android e no computador (teste feito por mim) | Atualizou depois de fechar e abrir o aplicativo, e tudo funcionou normalmente |
| 11/12/2026 | Arquivo de turmas bloqueado no Chrome, pelas ferramentas do desenvolvedor (teste feito por mim) | Mostrou "Não foi possível carregar as turmas." sem travar o aplicativo |

As larguras foram simuladas no computador e conferidas em um celular Android real, com o design novo.

Também foram executados `flutter analyze`, sem problemas encontrados, e `flutter build web`, concluído sem erros.

### Testes automatizados

O teste considera os testes automatizados opcionais. Foram criados 6 testes unitários das regras principais, todos aprovados com `flutter test`:

| Teste | Regra |
|---|---|
| A hora é descartada e a chamada guarda só o dia | R10 |
| Mesma turma e mesmo dia geram o mesmo identificador | R06 |
| Justificativa só com espaços não permite salvar | R13 |
| Data de amanhã é bloqueada | R09 |
| A justificativa é gravada só para falta justificada | R14 e R26 |
| Salvar e reabrir devolve a mesma chamada | R07 e R26 |

Para conferir que os testes detectam erros, a regra da justificativa foi quebrada de propósito: o teste correspondente falhou e voltou a passar depois que a regra foi restaurada.

## Limitações e pendências

Pendências:

- Nenhuma.

Limitações:

- As chamadas ficam somente no navegador e no aparelho em que foram salvas. A sincronização está fora do escopo do teste.
- Limpar os dados do navegador apaga as chamadas.
- Marcações não salvas são perdidas ao mudar a data ou sair da tela. O teste não exige salvamento automático.
- Os testes automatizados cobrem só as regras dos modelos. As telas e o salvamento no navegador foram verificados manualmente.
- A ordem alfabética é simples: um nome iniciado por letra acentuada apareceria no fim da lista. Nenhum nome dos dados atuais começa assim.

## Histórico de sessões

### 10/12/2026: base do projeto

- **O que foi feito:** leitura do documento do teste, criação do arquivo de regras, criação do projeto Flutter para a web e primeira versão deste README.
- **Decisões tomadas:** projeto somente para a web, modelo vazio e manutenção da versão instalada do Flutter.
- **Regras atendidas:** R19. Em parte: R21 (manifesto e ícones padrão), R28 (README) e R29 (registro de verificações).
- **O que ficou pendente:** os itens da seção "Limitações e pendências".

### 10/12/2026: telas, regras e salvamento

- **O que foi feito:** dados fictícios em JSON, modelos com as regras, salvamento no navegador e telas de Turmas, Chamada e Histórico.
- **Decisões tomadas:** regras nos modelos, uma chave por turma e data, uso de `setState` e `shared_preferences`, e a mesma tela para criar e editar uma chamada.
- **Regras atendidas:** R01 a R18, R22 a R26 e R31 a R33. Em parte: R20 (falta um celular real), R21 (falta publicar e finalizar o PWA), R27 (falta o link), R28, R29 e R30 (serão revisadas na entrega).
- **O que ficou pendente:** os itens da seção "Limitações e pendências".

### 10/12/2026: nome, ícone e publicação

- **O que foi feito:** nome e ícone do aplicativo e publicação em link HTTPS.
- **Decisões tomadas:** GitHub Pages para a publicação, nome curto embaixo do ícone e versão do ícone com margem.
- **Regras atendidas:** R27. Em parte: R20 (falta um celular real) e R21 (falta validar a instalação).
- **O que ficou pendente:** os itens da seção "Limitações e pendências".

### 11/12/2026: design novo e instalação

- **O que foi feito:** novo visual das três telas, barra de abas, validação da instalação no Android, no iPhone e no Windows, testes unitários das regras e revisão dos comentários do código.
- **Decisões tomadas:** cores em um só arquivo, uma cor por situação, aviso de alunos pendentes, histórico separado por data, nenhuma regra a mais e comentários só para o propósito de cada parte e a regra que ela cumpre.
- **Regras atendidas:** R21 e, de novo, as regras das telas (R02 a R04, R12 e R15). Nenhuma regra foi alterada. R20 foi conferida no celular com o design novo, e R30 foi revisada para a entrega. Testes unitários criados para R06, R07, R09, R10, R13, R14 e R26.
- **O que ficou pendente:** nada. As limitações estão na seção "Limitações e pendências".
