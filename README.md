# Diário de frequência

Aplicativo web para um professor registrar e consultar a frequência dos alunos. Desenvolvido em Flutter para o teste prático da DemandaNet Educação.

> **Situação atual:** em desenvolvimento. Por enquanto existe apenas a base do projeto, sem as telas.

**Link do aplicativo:** ainda não publicado.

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

## Como gerar a versão web

```bash
flutter build web
```

Os arquivos finais ficam na pasta `build/web`.

## Bibliotecas principais

Até o momento, o projeto usa somente o que vem com o Flutter. Novas bibliotecas serão listadas aqui com o motivo da escolha.

## Decisões técnicas

| Decisão | Motivo |
|---|---|
| Criar o projeto somente para a web | É a plataforma de entrega pedida |
| Começar com o modelo vazio do Flutter (`--empty`) | Evita código de exemplo que não seria usado |
| Manter o Flutter 3.44.6 | Evita que uma atualização cause problemas perto da entrega |
| Usar `package:flutter/material.dart` | É o pacote visual que acompanha a versão instalada |

## Instalação como PWA

Ainda não validada. O projeto já tem o arquivo `web/manifest.json` e os ícones padrão do Flutter. Faltam o nome e o ícone definitivos e a publicação em HTTPS. Depois da validação, esta seção informará o navegador utilizado e como instalar.

## Uso de IA

Foi utilizado o Claude Code, da Anthropic. Até o momento, ele ajudou a:

- ler o documento do teste e organizar as regras em `REGRAS_DE_NEGOCIO.md`;
- criar a base do projeto e verificar o ambiente;
- pesquisar os requisitos de instalação de um PWA;
- escrever este README.

## Verificações manuais

| Data | O que foi verificado | Resultado |
|---|---|---|
| 10/12/2026 | Abertura do projeto inicial em um servidor local | Abriu e mostrou o texto inicial |

Também foram executados `flutter analyze`, sem problemas encontrados, e `flutter build web`, concluído sem erros.

## Limitações e pendências

- Dados fictícios em JSON e modelos
- Telas de Turmas, Chamada e Histórico
- Validações e salvamento no navegador
- Ajustes para celular e computador
- Nome, ícone, publicação em HTTPS e validação da instalação como PWA

## Histórico de sessões

### 10/12/2026: base do projeto

- **O que foi feito:** leitura do documento do teste, criação do arquivo de regras, criação do projeto Flutter para a web e primeira versão deste README.
- **Decisões tomadas:** projeto somente para a web, modelo vazio e manutenção da versão instalada do Flutter.
- **Regras atendidas:** R19. Em parte: R21 (manifesto e ícones padrão), R28 (README) e R29 (registro de verificações).
- **O que ficou pendente:** os itens da seção "Limitações e pendências".
