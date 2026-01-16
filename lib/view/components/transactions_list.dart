import 'package:flutter/material.dart';

class TransactionsList extends StatelessWidget {
  const TransactionsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.teal),
              title: Text("Compra en Supermercado"),
              subtitle: Text("12 de Junio, 2024"),
              trailing: Text("- \$ 150.00", style: TextStyle(fontSize: 14, color: Colors.red))  ,
            ),
            ListTile(
              leading: Icon(Icons.attach_money, color: Colors.teal),
              title: Text("Ingreso"),
              subtitle: Text("12 de Junio, 2024"),
              trailing: Text("\$ 1000.00", style: TextStyle(fontSize: 14, color: Colors.teal))  ,
            ),
            ListTile(
              leading: Icon(Icons.money_off, color: Colors.red),
              title: Text("Egreso"),
              subtitle: Text("12 de Junio, 2024"),
              trailing: Text("\$ 500.00", style: TextStyle(fontSize: 14, color: Colors.red))  ,
            ),
          ],
        ),
      ),
    );
  }
}