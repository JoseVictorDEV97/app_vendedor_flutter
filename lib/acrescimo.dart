import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'fundo.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat formatter =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue) {
    String numbers = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (numbers.isEmpty) return newValue.copyWith(text: '');

    double value = double.parse(numbers) / 100;
    String newText = formatter.format(value);

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

class AcrescimoPage extends StatefulWidget {
  @override
  _AcrescimoPageState createState() => _AcrescimoPageState();
}

class _AcrescimoPageState extends State<AcrescimoPage> {
  TextEditingController valorController = TextEditingController();
  TextEditingController acrescimoController = TextEditingController();

  final NumberFormat moeda =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  double valorFinal = 0;
  double valorAcrescimo = 0;
  double porcentagem = 0;

  void calcularAcrescimo() {
    String valorTexto = valorController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    double valor = double.tryParse(valorTexto) ?? 0;
    porcentagem = double.tryParse(acrescimoController.text) ?? 0;

    setState(() {
      valorAcrescimo = valor * porcentagem / 100;
      valorFinal = valor + valorAcrescimo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoPadrao(
      titulo: 'Acréscimo',
      child: Column(
        children: [
          TextField(
            controller: valorController,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: InputDecoration(
              labelText: 'Valor do produto',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            controller: acrescimoController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: '% Acréscimo',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: calcularAcrescimo,
            child: Text(
              'Calcular',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
          SizedBox(height: 30),

          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Text('Valor do acréscimo', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(valorAcrescimo),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(height: 10),
                Text('Valor final', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(valorFinal),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}