import 'package:flutter/material.dart';
import 'desconto.dart';
import 'acrescimo.dart';
import 'comissao.dart';
import 'lucro.dart';
import 'preco.dart';

void main() {
  runApp(CalculadoraVendedor());
}

class CalculadoraVendedor extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'C.D.A Max',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF1565C0),
      ),
      home: MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  Widget botao(BuildContext context, String texto, IconData icone, Widget pagina) {
    return Card(
      color: Colors.white,
      elevation: 6,
      margin: EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icone, size: 30, color: Color(0xFF1565C0)),
        title: Text(
          texto,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => pagina),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('C.D.A Max'),
        centerTitle: true,
        backgroundColor: Color(0xFF1565C0),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1565C0),
              Color(0xFF42A5F5),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 20),
              Icon(Icons.calculate, size: 80, color: Colors.white),
              SizedBox(height: 10),
              Text(
                'Calculadora do Vendedor',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),

              botao(context, 'Desconto', Icons.percent, DescontoPage()),
              botao(context, 'Acréscimo', Icons.add, AcrescimoPage()),
              botao(context, 'Comissão', Icons.attach_money, ComissaoPage()),
              botao(context, 'Lucro e Margem', Icons.trending_up, LucroPage()),
              botao(context, 'Preço Ideal', Icons.price_check, PrecoPage()),
            ],
          ),
        ),
      ),
    );
  }
}