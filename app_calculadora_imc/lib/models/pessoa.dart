class Pessoa {
  
  String _nome = "";
  double _altura = 0.0;
  double _peso  = 0.0;

  Pessoa(String nome, double altura, double peso) {
    _nome = nome;
    _altura = altura;
    _peso = peso;
  }

String calculate(double peso, double altura) {
  double imc = peso / (altura * altura);
  return resultaIMC(imc);
}

String resultaIMC(double imc) {
    if (imc < 18.5) {
      return "Abaixo do peso";
    } else if (imc >= 18.5 && imc < 24.9) {
      return "Peso normal";
    } else if (imc >= 25 && imc < 29.9) {
      return "Sobrepeso";
    } else if (imc >= 30 && imc < 34.9) {
      return "Obesidade grau I";
    } else if (imc >= 35 && imc < 39.9) {
      return "Obesidade grau II";
    } else {
      return "Obesidade grau III";
    }
  }
}