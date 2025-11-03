# Armazenar Dados em Array VBA e Salvar em Arquivo com Nome Aleatório

Este projeto contém um código VBA que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos incluídos

- `ArmazenarDadosArray.bas` - Código VBA com as funções necessárias
- `ExemploVBA.xlsm` - Arquivo Excel com macro (representação)

## Como usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor VBA
2. Importe o arquivo `ArmazenarDadosArray.bas` para o projeto
3. Execute a macro `PreencherDadosExemplo` para criar dados de exemplo
4. Execute a macro `ArmazenarDadosEmArraySalvarArquivo` para:
   - Armazenar os dados da planilha em um array
   - Salvar os dados em um arquivo de texto com nome aleatório

## Funcionalidades

- A macro detecta automaticamente o intervalo de dados na planilha
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório usando data/hora e número aleatório
- Salva os dados em formato de texto separado por tabulações
- Exibe mensagem de confirmação após salvar o arquivo

O nome do arquivo gerado seguirá o padrão: `Dados_YYYYMMDD_hhmmss_numeroAleatorio.txt`