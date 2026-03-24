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

class DescontoPage extends StatefulWidget {
  @override
  _DescontoPageState createState() => _DescontoPageState();
}

class _DescontoPageState extends State<DescontoPage> {
  TextEditingController valorController = TextEditingController();
  TextEditingController descontoController = TextEditingController();

  final NumberFormat moeda =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  double valorFinal = 0;
  double valorDesconto = 0;

  void calcularDesconto() {
    String valorTexto = valorController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    double valor = double.tryParse(valorTexto) ?? 0;
    double desconto = double.tryParse(descontoController.text) ?? 0;

    setState(() {
      valorDesconto = valor * desconto / 100;
      valorFinal = valor - valorDesconto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoPadrao(
      titulo: 'Calcular Desconto',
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
            controller: descontoController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: '% Desconto',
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
            onPressed: calcularDesconto,
            child: Text(
              'Calcular',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
          SizedBox(height: 30),

          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Text(
                  'Valor do desconto',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  moeda.format(valorDesconto),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Valor final',
                  style: TextStyle(fontSize: 16),
                ),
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