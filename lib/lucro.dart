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

class LucroPage extends StatefulWidget {
  @override
  _LucroPageState createState() => _LucroPageState();
}

class _LucroPageState extends State<LucroPage> {
  TextEditingController custoController = TextEditingController();
  TextEditingController vendaController = TextEditingController();

  final NumberFormat moeda =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  double lucro = 0;
  double margem = 0;

  void calcularLucro() {
    String custoTexto = custoController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    String vendaTexto = vendaController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    double custo = double.tryParse(custoTexto) ?? 0;
    double venda = double.tryParse(vendaTexto) ?? 0;

    setState(() {
      lucro = venda - custo;
      if (venda > 0) {
        margem = (lucro / venda) * 100;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoPadrao(
      titulo: 'Lucro e Margem',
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
            controller: vendaController,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: InputDecoration(
              labelText: 'Preço de venda',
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
            onPressed: calcularLucro,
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
                Text('Lucro', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(lucro),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Text('Margem', style: TextStyle(fontSize: 16)),
                Text(
                  '${margem.toStringAsFixed(2)}%',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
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