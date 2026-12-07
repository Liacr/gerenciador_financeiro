import 'dart:convert';
import 'dart:io';

String lerTexto(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    final entrada = stdin.readLineSync(encoding: utf8);

    if (entrada == null) {
      print('\nEntrada encerrada.');
      exit(0);
    }

    final limpa = entrada.trim();
    if (limpa.isNotEmpty) {
      return limpa;
    }

    print('Você não digitou nada. Tente novamente!');
  }
}

double lerValor(String mensagem) {
  while (true) {
    final texto = lerTexto(mensagem).replaceAll(',', '.');

    try {
      final valor = double.parse(texto);
      if (valor.isFinite && valor > 0) {
        return valor;
      }
      print('O valor deve ser um número positivo.');
    } on FormatException {
      print('Valor inválido! Digite apenas números.');
    }
  }
}

int lerInteiro(String mensagem) {
  while (true) {
    final texto = lerTexto(mensagem);

    try {
      return int.parse(texto);
    } on FormatException {
      print('Valor inválido! Digite apenas números inteiros.');
    }
  }
}

String lerTipo() {
  print('\n1) Receita (dinheiro que entra)');
  print('2) Despesa (dinheiro que sai)');

  while (true) {
    final opcao = lerTexto('Escolha o tipo: ');
    if (opcao == '1') {
      return 'receita';
    }
    if (opcao == '2') {
      return 'despesa';
    }
    print('Opção inválida! Digite 1 ou 2.');
  }
}

String formatarReais(double valor) {
  final texto = valor.toStringAsFixed(2).replaceAll('.', ',');
  return 'R\$ $texto';
}