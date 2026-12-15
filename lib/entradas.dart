import 'dart:io';
import 'dart:convert';


// Lê um texto e não aceita vazio
String lerTexto(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    String texto = (stdin.readLineSync(encoding: utf8) ?? '').trim();
    if (texto.isNotEmpty) {
      return texto;
    }
    print('Esse campo não pode ficar vazio. Tente novamente.');
  }
}

// Lê um valor em dinheiro: só aceita número positivo e finito
double lerValor(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    // Troca vírgula por ponto, para aceitar 25,50 e 25.50
    String entrada = (stdin.readLineSync(encoding: utf8) ?? '').trim().replaceAll(',', '.');
    try {
      double valor = double.parse(entrada);
      if (valor > 0 && valor.isFinite) {
        return valor;
      }
      print('O valor precisa ser um número maior que zero.');
    } catch (erro) {
      print('Valor inválido! Digite apenas números, por exemplo: 25,50');
    }
  }
}

// Lê um ID: só aceita número inteiro
int lerId(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    String entrada = (stdin.readLineSync(encoding: utf8) ?? '').trim();
    try {
      return int.parse(entrada);
    } catch (erro) {
      print('ID inválido! Digite apenas números inteiros.');
    }
  }
}

// Espera o usuário apertar Enter antes de continuar
void pausar() {
  stdout.write('\nPressione Enter para voltar ao menu...');
  stdin.readLineSync(encoding: utf8);
}


// Deixa a categoria padronizada. Ex.: "aLIMENTAÇÃO" vira "Alimentação"
String formatarCategoria(String texto) {
  return texto[0].toUpperCase() + texto.substring(1).toLowerCase();
}