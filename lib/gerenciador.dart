import 'movimentacao.dart';

// Classe responsável pelas regras financeiras
class GerenciadorFinanceiro {
  List<Movimentacao> movimentacoes = [];
  int proximoId = 1;

  // Cadastra uma nova movimentação com um ID único
  void cadastrar(String descricao, double valor, String tipo, String categoria) {
    movimentacoes.add(Movimentacao(proximoId, descricao, valor, tipo, categoria));
    proximoId++;
  }

  // Retorna só as movimentações do tipo escolhido
  List<Movimentacao> filtrarPorTipo(String tipo) {
    List<Movimentacao> resultado = [];
    for (Movimentacao movimentacao in movimentacoes) {
      if (movimentacao.tipo == tipo) {
        resultado.add(movimentacao);
      }
    }
    return resultado;
  }

  // Retorna só as movimentações da categoria escolhida
  List<Movimentacao> filtrarPorCategoria(String categoria) {
    List<Movimentacao> resultado = [];
    for (Movimentacao movimentacao in movimentacoes) {
      if (movimentacao.categoria.toLowerCase() == categoria.toLowerCase()) {
        resultado.add(movimentacao);
      }
    }
    return resultado;
  }

  // Procura movimentação por ID
  Movimentacao? buscarPorId(int id){
    for (Movimentacao movimentacao in movimentacoes){
      if (movimentacao.id == id){
        return movimentacao;
      }
    }
    return null;
  }

  // Remove pelo ID. Retorna true se encontrou e removeu.
  bool remover(int id) {
    for (int i = 0; i < movimentacoes.length; i++) {
      if (movimentacoes[i].id == id) {
        movimentacoes.removeAt(i);
        return true;
      }
    }
    return false;
  }

  double totalReceitas() {
    double total = 0;
    for (Movimentacao movimentacao in movimentacoes) {
      if (movimentacao.tipo == 'receita') {
        total += movimentacao.valor;
      }
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (Movimentacao movimentacao in movimentacoes) {
      if (movimentacao.tipo == 'despesa') {
        total += movimentacao.valor;
      }
    }
    return total;
  }

  double saldo() {
    return totalReceitas() - totalDespesas();
  }

  // Agrupa as despesas por categoria usando um Map
  Map<String, double> gastosPorCategoria() {
    Map<String, double> gastos = {};
    for (Movimentacao movimentacao in movimentacoes) {
      if (movimentacao.tipo == 'despesa') {
        if (gastos.containsKey(movimentacao.categoria)) {
          gastos[movimentacao.categoria] = gastos[movimentacao.categoria]! + movimentacao.valor;
        } else {
          gastos[movimentacao.categoria] = movimentacao.valor;
        }
      }
    }
    return gastos;
  }

  // Simula o carregamento do resumo (programação assíncrona)
  Future<void> carregarResumo() async {
    await Future.delayed(Duration(seconds: 2));
  }
}