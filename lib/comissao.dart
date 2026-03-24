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

class ComissaoPage extends StatefulWidget {
  @override
  _ComissaoPageState createState() => _ComissaoPageState();
}

class _ComissaoPageState extends State<ComissaoPage> {
  TextEditingController valorController = TextEditingController();
  TextEditingController comissaoController = TextEditingController();

  final NumberFormat moeda =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$ ');

  double valorComissao = 0;
  double valorVenda = 0;
  double porcentagem = 0;

  void calcularComissao() {
    String valorTexto = valorController.text
        .replaceAll('R\$ ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    double valor = double.tryParse(valorTexto) ?? 0;
    porcentagem = double.tryParse(comissaoController.text) ?? 0;

    setState(() {
      valorVenda = valor;
      valorComissao = valor * porcentagem / 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoPadrao(
      titulo: 'Comissão',
      child: Column(
        children: [
          TextField(
            controller: valorController,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: InputDecoration(
              labelText: 'Valor da venda',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            controller: comissaoController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: '% Comissão',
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
            onPressed: calcularComissao,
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
                Text('Valor da venda', style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(valorVenda),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text('Comissão (${porcentagem.toStringAsFixed(1)}%)',
                    style: TextStyle(fontSize: 16)),
                Text(
                  moeda.format(valorComissao),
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