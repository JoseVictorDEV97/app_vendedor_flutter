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

class PrecoPage extends StatefulWidget {
  @override
  _PrecoPageState createState() => _PrecoPageState();
}

class _PrecoPageState extends State<PrecoPage> {
  TextEditingController custoController = TextEditingController();
  TextEditingController margemController = TextEditingController();

  final NumberFormat moeda =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  double preco = 0;
  double lucro = 0;

  void calcularPreco() {
    String custoTexto = custoController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    double custo = double.tryParse(custoTexto) ?? 0;
    double margem = double.tryParse(margemController.text) ?? 0;

    setState(() {
      preco = custo / (1 - margem / 100);
      lucro = preco - custo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoPadrao(
      titulo: 'Preço Ideal',
      child: Column(
        children: [
          TextField(
            controller: custoController,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: InputDecoration(
              labelText: 'Custo do produto',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            controller: margemController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: '% Margem desejada',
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
            onPressed: calcularPreco,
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
                Text('Preço de venda ideal', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(preco),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                SizedBox(height: 10),
                Text('Lucro', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(lucro),
                  style: TextStyle(
                    fontSize: 22,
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