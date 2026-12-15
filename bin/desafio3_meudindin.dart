import 'dart:io';
import 'package:desafio3_meudindin/movimentacao.dart';
import 'package:desafio3_meudindin/gerenciador.dart';
import 'package:desafio3_meudindin/entradas.dart';
import 'dart:convert';

Future<void> main() async {
  GerenciadorFinanceiro gerenciador = GerenciadorFinanceiro();

  print('==========================================');
  print('               MEU DINDIN');
  print('    Seu gerenciador financeiro pessoal');
  print('==========================================');
  print('Bem-vindo(a)! Vamos organizar seu dinheiro?');

  String opcao = '';

  // O menu repete até o usuário escolher 0
  do {
    mostrarMenu();
    stdout.write('Escolha uma opção: ');
    opcao = (stdin.readLineSync(encoding: utf8) ?? '').trim();

    switch (opcao) {
      case '1':
        cadastrarMovimentacao(gerenciador, 'receita');
      case '2':
        cadastrarMovimentacao(gerenciador, 'despesa');
      case '3':
        listarMovimentacoes(gerenciador.movimentacoes);
      case '4':
        filtrarMovimentacoes(gerenciador);
      case '5':
        removerMovimentacao(gerenciador);
      case '6':
        await mostrarResumo(gerenciador);
      case '0':
        print('\nAté logo! Cuide bem do seu dindin.');
      default:
        print('Opção inválida! Escolha um número do menu.');
    }
    if (opcao != '0') {
      pausar();
    }
  } while (opcao != '0');

}

void mostrarMenu() {
  print('\n---------------- MENU ----------------');
  print('1 - Cadastrar receita');
  print('2 - Cadastrar despesa');
  print('3 - Listar movimentações');
  print('4 - Filtrar movimentações');
  print('5 - Remover movimentação');
  print('6 - Ver resumo financeiro');
  print('0 - Sair');
  print('--------------------------------------');
}

void cadastrarMovimentacao(GerenciadorFinanceiro gerenciador, String tipo) {
  print('\nNova $tipo:');
  String descricao = lerTexto('Descrição: ');
  double valor = lerValor('Valor (R\$): ');
  String categoria = formatarCategoria(lerTexto('Categoria: '));

  gerenciador.cadastrar(descricao, valor, tipo, categoria);
  print('Movimentação cadastrada com sucesso!');
}

void listarMovimentacoes(List<Movimentacao> lista) {
  print('');
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (Movimentacao movimentacao in lista) {
    movimentacao.exibir();
  }
}

void filtrarMovimentacoes(GerenciadorFinanceiro gerenciador) {
  print('\nFiltrar por:');
  print('1 - Receitas');
  print('2 - Despesas');
  print('3 - Categoria');
  stdout.write('Escolha: ');
  String escolha = (stdin.readLineSync(encoding: utf8) ?? '').trim();

  if (escolha == '1') {
    listarMovimentacoes(gerenciador.filtrarPorTipo('receita'));
  } else if (escolha == '2') {
    listarMovimentacoes(gerenciador.filtrarPorTipo('despesa'));
  } else if (escolha == '3') {
    String categoria = lerTexto('Digite a categoria: ');
    listarMovimentacoes(gerenciador.filtrarPorCategoria(categoria));
  } else {
    print('Opção inválida!');
  }
}

void removerMovimentacao(GerenciadorFinanceiro gerenciador) {
  int id = lerId('\nDigite o ID da movimentação que deseja remover: ');
  Movimentacao? movimentacao = gerenciador.buscarPorId(id);

  if (movimentacao == null) {
    print('Não existe movimentação com o ID $id.');
    return;
  }
  print('\nVocê selecionou:');
  movimentacao.exibir();
  stdout.write('Tem certeza que deseja remover? (s/n)');
  String resposta = (stdin.readLineSync(encoding: utf8) ?? '').trim().toLowerCase();
  if (resposta == 's') {
    gerenciador.remover(id);
    print('Movimentação $id removida com sucesso!');
  } else {
    print('Remoção cancelada');
  }
}

Future<void> mostrarResumo(GerenciadorFinanceiro gerenciador) async {
  print('\nCarregando resumo financeiro...');
  await gerenciador.carregarResumo();

  print('\n=========== RESUMO FINANCEIRO ===========');
  print('Total de receitas: ${formatarReais(gerenciador.totalReceitas())}');
  print('Total de despesas: ${formatarReais(gerenciador.totalDespesas())}');
  print('Saldo:             ${formatarReais(gerenciador.saldo())}');
  if (gerenciador.saldo() < 0){
    print('\n Atenção: voce gastou mais do que ganhou!');
  }

  print('\nGastos por categoria:');
  Map<String, double> gastos = gerenciador.gastosPorCategoria();
  if (gastos.isEmpty) {
    print('Nenhuma despesa cadastrada.');
  } else {
    for (String categoria in gastos.keys) {
      print('- $categoria: ${formatarReais(gastos[categoria]!)}');
    }
  }
  print('=========================================');
}