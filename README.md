# Meu Gerenciador Financeiro 💰

Gerenciador financeiro que roda no terminal, feito em Dart. Permite registrar receitas e despesas, consultar as movimentações e acompanhar o saldo.

## Integrante

Lianna Cavalcante

**Trilha:** Desenvolvimento Mobile

## Sobre o projeto

O programa mostra um menu interativo no terminal. O usuário cadastra receitas (dinheiro que entra) e despesas (dinheiro que sai), lista, filtra e remove movimentações e consulta um resumo com o total de receitas, o total de despesas, o saldo e os gastos por categoria. Os valores aparecem em reais, com duas casas decimais, e o saldo pode ficar negativo.

As movimentações ficam guardadas em memória enquanto o programa está rodando, sem banco de dados e sem APIs externas. Os testes foram feitos com dados fictícios.

## Funcionalidades

- Cadastrar receitas e despesas, com identificador único, descrição, valor, tipo e categoria
- Listar todas as movimentações, com os identificadores
- Filtrar por tipo (receitas ou despesas) ou por categoria
- Remover uma movimentação pelo identificador, com os totais atualizados
- Resumo financeiro com total de receitas, total de despesas, saldo e gastos por categoria
- Mensagem de carregamento antes do resumo, simulada com programação assíncrona
- Validação das entradas: só aceita valores numéricos, positivos e finitos, e não aceita descrição ou categoria vazias
- Tratamento de opções inválidas e de identificadores que não existem, sem encerrar o programa
- Menu em execução até o usuário escolher sair

## Como executar

Com o Dart instalado, abra o terminal dentro da pasta do projeto e execute:

```bash
dart run
```

## Estrutura do projeto

- `bin/gerenciador_financeiro.dart`: o menu e o fluxo principal do programa
- `lib/movimentacao.dart`: a classe `Movimentacao`
- `lib/gerenciador_financeiro.dart`: a classe `GerenciadorFinanceiro`, com as regras financeiras (cadastro, remoção, filtros, totais e gastos por categoria)
- `lib/terminal_utils.dart`: funções de leitura (`stdin.readLineSync()`), validação das entradas e formatação em reais
- `test/gerenciador_financeiro_test.dart`: teste simples do cadastro de movimentações

## Conceitos de Dart utilizados

- Classes, atributos e construtor (`Movimentacao`) e uma classe de serviço (`GerenciadorFinanceiro`)
- `List` para armazenar as movimentações e `Map` para agrupar as despesas por categoria
- Funções, condicionais e repetições
- `Future`, `async`, `await` e `Future.delayed` no resumo financeiro
- `try/catch` na validação dos números digitados

## Como a IA ajudou

- **Como ajudou:** a IA ajudou na minha linha de raciocínio, corrigiu erros, explicou o código das partes em que eu travei, melhorou a parte dos filtros e ajudou nas descrições.
- **O que adaptei:** ajustei o filtro, que estava confuso, e corrigi o problema dos acentos nas categorias.
- **Como verifiquei:** rodei o programa várias vezes com `dart run` no terminal, com dados fictícios. Testei o cadastro e a listagem, os filtros por tipo e categoria, a remoção e a atualização do resumo, o saldo negativo e os gastos por categoria, a mensagem de carregamento e entradas inválidas (opção inexistente, identificador inexistente, valores como `abc`, `-5`, `Infinity` e `NaN`, e textos vazios).