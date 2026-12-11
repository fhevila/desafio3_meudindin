# Meu Dindin

Gerenciador financeiro pessoal feito em Dart, que funciona no terminal do computador.

## Integrantes

- Hevila Sousa de Freitas
- Julyanna Silva Cacau

**Trilha:** Desenvolvimento Mobile

## Sobre o projeto

O **Meu Dindin** ajuda o usuário a organizar o próprio dinheiro. Com ele é possível registrar receitas e despesas, consultar as movimentações e acompanhar o saldo e os gastos por categoria.

As movimentações ficam guardadas na memória enquanto o programa está aberto.

## Funcionalidades

- Cadastro de receitas e despesas, com descrição, valor e categoria
- Identificador único (ID) gerado automaticamente para cada movimentação
- Listagem de todas as movimentações
- Filtro por tipo (receita ou despesa) ou por categoria
- Remoção de uma movimentação pelo ID
- Resumo financeiro com total de receitas, total de despesas, saldo e gastos por categoria
- Mensagem de carregamento antes do resumo, usando programação assíncrona
- Valores exibidos em reais, com duas casas decimais

## Validações

- O valor precisa ser um número positivo e finito (aceita `25,50` ou `25.50`)
- Descrição e categoria não podem ficar vazias
- Opções inválidas no menu são avisadas sem encerrar o programa
- Tentar remover um ID que não existe mostra um aviso
- Erros de digitação são tratados com `try/catch`

## Conceitos de Dart utilizados

- **Classes:** `Movimentacao` (dados de cada registro) e `GerenciadorFinanceiro` (regras e cálculos)
- **List:** guarda todas as movimentações
- **Map:** agrupa as despesas por categoria
- **Funções, condicionais e repetições:** controlam o menu e as operações
- **Programação assíncrona:** `Future`, `async`, `await` e `Future.delayed` para simular o carregamento do resumo
- **Tratamento de erros:** `try/catch` na leitura de valores e IDs

## Estrutura do projeto

- `bin/desafio3_meudindin.dart`: menu principal e interação com o usuário
- `lib/movimentacao.dart`: classe `Movimentacao` e função para formatar valores em reais
- `lib/gerenciador.dart`: classe `GerenciadorFinanceiro`, com cadastro, filtros, remoção e cálculos
- `lib/entradas.dart`: funções que leem e validam o que o usuário digita

## Como executar

1. Tenha o [Dart SDK](https://dart.dev/get-dart) instalado.
2. Clone o repositório:
   ```
   git clone https://github.com/Fhevila/desafio3_meudindin.git
   ```
3. Entre na pasta do projeto:
   ```
   cd desafio3_meudindin
   ```
4. Execute:
   ```
   dart run
   ```

## Exemplo de uso

```
---------------- MENU ----------------
1 - Cadastrar receita
2 - Cadastrar despesa
3 - Listar movimentações
4 - Filtrar movimentações
5 - Remover movimentação
6 - Ver resumo financeiro
0 - Sair
--------------------------------------
Escolha uma opção: 6

Carregando resumo financeiro...

=========== RESUMO FINANCEIRO ===========
Total de receitas: R$ 2000,00
Total de despesas: R$ 280,00
Saldo:             R$ 1720,00

Gastos por categoria:
- Alimentação: R$ 200,00
- Transporte: R$ 80,00
=========================================
```
