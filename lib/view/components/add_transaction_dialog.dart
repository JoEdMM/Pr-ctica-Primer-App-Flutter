import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddTransactionDialog extends StatefulWidget {
  const AddTransactionDialog({super.key});

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  
  int? typeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: 700,
      width: double.infinity,
      child: Column(
        children: [
          Container(
            height: 6,
            width: 48,
            margin: EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30),
            child: Text("Nueva Transacción", style: TextStyle(fontSize: 20, color: Colors.teal, fontWeight: FontWeight.bold)),
          ),
          CupertinoSlidingSegmentedControl(
            groupValue: typeIndex,
            children: const {
            0: Text("Ingreso"),
            1: Text("Egreso"),  
          }, onValueChanged: (valor){
            setState(() {
            typeIndex = valor;
            });
            },
          ),
          SizedBox(height: 20),
          Text("MONTO", style: textTheme.bodySmall!.copyWith(color: Colors.teal)),
          SizedBox(height: 10),
          TextField(
            inputFormatters: [CurrencyTextInputFormatter.currency(symbol: "\$")],
            textAlign: TextAlign.center,
            decoration: InputDecoration.collapsed(hintText: "\$ 0.00"),
            keyboardType: TextInputType.number,
            autofocus: true,
          ),
          SizedBox(height: 20),
          Text("DESCRIPCIÓN", style: textTheme.bodySmall!.copyWith(color: Colors.teal)),
          SizedBox(height: 10),
          TextField(
            textAlign: TextAlign.center,
            decoration: InputDecoration.collapsed(hintText: "Añade una descripción", hintStyle: TextStyle(color: Colors.grey)),
            keyboardType: TextInputType.text,
          ),
          SizedBox(height: 20),
          SizedBox(
            width: 150,
            child: ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: Text("Añadir", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}