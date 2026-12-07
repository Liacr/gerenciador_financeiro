import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:test/test.dart';

void main() {
  test('Cadastra uma movimentação', () {
    final gerenciador = GerenciadorFinanceiro();
    gerenciador.adicionar('Salário', 1000, 'receita', 'trabalho');
    expect(gerenciador.movimentacoes.length, 1);
  });
}