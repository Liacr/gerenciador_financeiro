import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:gerenciador_financeiro/movimentacao.dart';
import 'package:gerenciador_financeiro/terminal_utils.dart';

void main() {
  final gerenciador = GerenciadorFinanceiro();
  var rodando = true;

  print('========================================');
  print('  MEU GERENCIADOR FINANCEIRO');
  print('========================================');
  print('Organize suas receitas e despesas direto no terminal.');

  while (rodando) {
    print('\n1) Cadastrar movimentação');
    print('2) Listar movimentações');
    print('0) Sair');
    final opcao = lerTexto('Escolha uma opção: ');

    if (opcao == '1') {
      cadastrar(gerenciador);
    } else if (opcao == '2') {
      mostrarLista(gerenciador.movimentacoes);
    } else if (opcao == '0') {
      rodando = false;
    } else {
      print('Opção inválida! Tente novamente.');
    }
  }

  print('\nAté logo!');
}

void cadastrar(GerenciadorFinanceiro gerenciador) {
  final tipo = lerTipo();
  final descricao = lerTexto('Descrição: ');
  final valor = lerValor('Valor (R\$): ');
  final categoria = lerTexto('Categoria: ');

  gerenciador.adicionar(descricao, valor, tipo, categoria);
  print('Movimentação cadastrada com sucesso!');
}

void mostrarLista(List<Movimentacao> lista) {
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }

  for (final m in lista) {
    var sinal = '-';
    if (m.tipo == 'receita') {
      sinal = '+';
    }
    print(
        '[${m.id}] ${m.tipo} | ${m.descricao} | ${m.categoria} | $sinal ${formatarReais(m.valor)}');
  }
}