import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:gerenciador_financeiro/movimentacao.dart';
import 'package:gerenciador_financeiro/terminal_utils.dart';

Future<void> main() async {
  final gerenciador = GerenciadorFinanceiro();
  var rodando = true;

  print('========================================');
  print('  MEU GERENCIADOR FINANCEIRO');
  print('========================================');
  print('Organize suas receitas e despesas direto no terminal.');

  while (rodando) {
    print('\n1) Cadastrar movimentação');
    print('2) Listar movimentações');
    print('3) Filtrar movimentações');
    print('4) Remover movimentação');
    print('5) Resumo financeiro');
    print('0) Sair');
    final opcao = lerTexto('Escolha uma opção: ');

    if (opcao == '1') {
      cadastrar(gerenciador);
    } else if (opcao == '2') {
      mostrarLista(gerenciador.movimentacoes);
    } else if (opcao == '3') {
      filtrar(gerenciador);
    } else if (opcao == '4') {
      remover(gerenciador);
    } else if (opcao == '5') {
      await mostrarResumo(gerenciador);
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
      '[${m.id}] ${m.tipo} | ${m.descricao} | ${m.categoria} | $sinal ${formatarReais(m.valor)}',
    );
  }
}

void filtrar(GerenciadorFinanceiro gerenciador) {
  print('\nFiltrar por tipo:');
  print('1) Receitas');
  print('2) Despesas');
  print('\nFiltrar por categoria:');
  print('3) Escolher uma categoria');
  final opcao = lerTexto('Escolha uma opção: ');

  if (opcao == '1') {
    mostrarLista(gerenciador.filtrarPorTipo('receita'));
  } else if (opcao == '2') {
    mostrarLista(gerenciador.filtrarPorTipo('despesa'));
  } else if (opcao == '3') {
    final categoria = lerTexto('Categoria: ');
    mostrarLista(gerenciador.filtrarPorCategoria(categoria));
  } else {
    print('Opção inválida!');
  }
}

void remover(GerenciadorFinanceiro gerenciador) {
  if (gerenciador.movimentacoes.isEmpty) {
    print('Nenhuma movimentação para remover.');
    return;
  }

  mostrarLista(gerenciador.movimentacoes);
  final id = lerInteiro('Identificador a remover: ');

  if (gerenciador.remover(id)) {
    print('Movimentação removida!');
  } else {
    print('Identificador não encontrado.');
  }
}

Future<void> mostrarResumo(GerenciadorFinanceiro gerenciador) async {
  print('\nCarregando resumo financeiro...');
  await Future.delayed(Duration(seconds: 2));

  print('\n======= RESUMO FINANCEIRO =======');
  print('Total de receitas: ${formatarReais(gerenciador.totalReceitas())}');
  print('Total de despesas: ${formatarReais(gerenciador.totalDespesas())}');
  print('Saldo: ${formatarReais(gerenciador.saldo())}');

  print('\nGastos por categoria:');
  final gastos = gerenciador.gastosPorCategoria();

  if (gastos.isEmpty) {
    print('  Nenhuma despesa cadastrada.');
  }

  gastos.forEach((categoria, total) {
    print('  $categoria: ${formatarReais(total)}');
  });
}
