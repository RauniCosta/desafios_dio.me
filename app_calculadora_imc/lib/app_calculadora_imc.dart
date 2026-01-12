import 'package:app_calculadora_imc/models/consoleUtils.dart';
import 'package:app_calculadora_imc/models/pessoa.dart';

void execute(){
  
  print ('----------------------------------------');
  print ('Executando a aplicação de cálculo de IMC');
  print ('----------------------------------------');
  

  String nome = ConsoleUtils.exibirTela ('Digite seu nome: ');
  if (nome.trim() == "") {
    throw Exception ('Nome inválido');

  }
  double altura = ConsoleUtils.lerPesoAltura ('Digite sua altura: ');
  double peso = ConsoleUtils.lerPesoAltura ('Digite seu peso: ');
  
  var pessoa = Pessoa(nome, altura, peso);

  print ('Seu IMC é: ${pessoa.calculate(peso, altura)}');
  
}
