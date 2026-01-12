import 'dart:convert';
import 'dart:io';

class ConsoleUtils {
  static String exibirTela(String Texto) {
    print(Texto);
    return lerDados();
  }

  static String lerDados() {
    return stdin.readLineSync(encoding: utf8) ?? "";
  }

  static double lerPesoAltura(String Texto) {
    print(Texto);
    String entrada = lerDados();
    return double.tryParse(entrada) ?? 0.0;
  }


}
