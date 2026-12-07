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
}