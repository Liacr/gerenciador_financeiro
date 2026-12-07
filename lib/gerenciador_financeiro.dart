import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> movimentacoes = [];
  int proximoId = 1;

  void adicionar(
      String descricao, double valor, String tipo, String categoria) {
    final nova = Movimentacao(
      proximoId,
      descricao,
      valor,
      tipo,
      categoria.toLowerCase(),
    );
    movimentacoes.add(nova);
    proximoId++;
  }

  bool remover(int id) {
    for (var i = 0; i < movimentacoes.length; i++) {
      if (movimentacoes[i].id == id) {
        movimentacoes.removeAt(i);
        return true;
      }
    }
    return false;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    final resultado = <Movimentacao>[];
    for (final m in movimentacoes) {
      if (m.tipo == tipo) {
        resultado.add(m);
      }
    }
    return resultado;
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final resultado = <Movimentacao>[];
    for (final m in movimentacoes) {
      if (m.categoria == categoria.toLowerCase()) {
        resultado.add(m);
      }
    }
    return resultado;
  }

  double totalReceitas() {
    var total = 0.0;
    for (final m in movimentacoes) {
      if (m.tipo == 'receita') {
        total += m.valor;
      }
    }
    return total;
  }

  double totalDespesas() {
    var total = 0.0;
    for (final m in movimentacoes) {
      if (m.tipo == 'despesa') {
        total += m.valor;
      }
    }
    return total;
  }

  double saldo() {
    return totalReceitas() - totalDespesas();
  }

  Map<String, double> gastosPorCategoria() {
    final gastos = <String, double>{};
    for (final m in movimentacoes) {
      if (m.tipo == 'despesa') {
        gastos[m.categoria] = (gastos[m.categoria] ?? 0.0) + m.valor;
      }
    }
    return gastos;
  }
}