
import 'package:app_calculadora_imc/models/consoleUtils.dart';
import 'package:app_calculadora_imc/models/pessoa.dart';
import 'package:test/test.dart';

void main() {

  test('Altura da pessoa é maior que 1.80', () {
    double resultado = ConsoleUtils.lerPesoAltura ('Digite sua altura: ');
    expect(resultado, greaterThanOrEqualTo( 1.80));
  });
 
 group('Calcula o valor dos IMC', (){

  var valuesToTest = {
    {'nome': 'João', 'peso': 55.0, 'altura': 1.70}: 20.76,
    {'nome': 'Maria', 'peso': 75.0, 'altura': 1.80}: 23.15,
    {'nome': 'Pedro', 'peso': 90.0, 'altura': 1.75}: 29.39,
    {'nome': 'Ana', 'peso': 110.0, 'altura': 1.65}: 40.40,
  };

  


  valuesToTest.forEach((input, expected) {

    
    var pessoa = Pessoa(input["nome"], input['altura'], input['peso']);

    test('Entrada: $input, esperado: $expected', () {
      expect(
        pessoa.calculate(input['peso'] as double, input['altura'] as double), closeTo(expected as double, 0.01));
    test('IMC abaixo do peso', () {
      double peso = 55.0;
      double altura = 1.75;
      double imc = peso / (altura * altura);
      expect(imc, lessThan(18.5));
    });

    test('IMC no peso normal', () {
      double peso = 70.0;
      double altura = 1.75;
      double imc = peso / (altura * altura);
      expect(imc, inInclusiveRange(18.5, 24.9));
    });

    test('IMC sobrepeso', () {
      double peso = 80.0;
      double altura = 1.75;
      double imc = peso / (altura * altura);
      expect(imc, inInclusiveRange(25.0, 29.9));
    });

    test('IMC obesidade', () {
      double peso = 95.0;
      double altura = 1.75;
      double imc = peso / (altura * altura);
      expect(imc, greaterThanOrEqualTo(30.0));
    }); 
 });

}
