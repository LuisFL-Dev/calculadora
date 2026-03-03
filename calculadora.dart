import 'dart:io';

void main() {

  while (true) {

    String? entrada;

    
    while (true) {
      print("\nDigite a expressão (ex: 2+3-5x7/8) ou digite 'sair' para encerrar:");
      entrada = stdin.readLineSync();

      if (entrada == null || entrada.isEmpty) {
        print("Entrada inválida. Tente novamente.");
        continue;
      }

      if (entrada.toLowerCase() == "sair") {
        print("Calculadora encerrada.");
        return; 
      }

      break;
    }

    try {
      double resultado = calcularExpressao(entrada);
      print("Resultado: $resultado");
    } catch (e) {
      print("Erro ao calcular. Verifique a expressão.");
    }

    
    print("\nDeseja calcular outra expressão? (s/n)");
    String? resposta = stdin.readLineSync();

    if (resposta == null || resposta.toLowerCase() != 's') {
      print("Calculadora encerrada.");
      break;
    }
  }
}

double calcularExpressao(String expressao) {
  List<double> numeros = [];
  List<String> operadores = [];

  String numeroAtual = "";

  for (int i = 0; i < expressao.length; i++) {
    String caractere = expressao[i];

    if (isOperador(caractere)) {
      numeros.add(double.parse(numeroAtual));
      operadores.add(caractere);
      numeroAtual = "";
    } else {
      numeroAtual += caractere;
    }
  }

  numeros.add(double.parse(numeroAtual));

 
  for (int i = 0; i < operadores.length; i++) {
    if (operadores[i] == 'x' || operadores[i] == '/') {
      double resultado;

      if (operadores[i] == 'x') {
        resultado = numeros[i] * numeros[i + 1];
      } else {
        resultado = numeros[i] / numeros[i + 1];
      }

      numeros[i] = resultado;
      numeros.removeAt(i + 1);
      operadores.removeAt(i);

      i--;
    }
  }

 
  double resultadoFinal = numeros[0];

  for (int i = 0; i < operadores.length; i++) {
    if (operadores[i] == '+') {
      resultadoFinal += numeros[i + 1];
    } else if (operadores[i] == '-') {
      resultadoFinal -= numeros[i + 1];
    }
  }

  return resultadoFinal;
}

bool isOperador(String c) {
  return c == '+' || c == '-' || c == 'x' || c == '/';
}