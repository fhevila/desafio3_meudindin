// Formata um valor em reais com duas casas decimais. Ex.: R$ 25,50
String formatarReais(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

// Representa uma receita ou uma despesa
class Movimentacao {
  int id;
  String descricao;
  double valor;
  String tipo; // 'receita' ou 'despesa'
  String categoria;

  Movimentacao(this.id, this.descricao, this.valor, this.tipo, this.categoria);

  // Mostra os dados da movimentação na tela
  void exibir() {
    print('[$id] ${tipo.toUpperCase()} | $categoria | $descricao | ${formatarReais(valor)}');
  }
}