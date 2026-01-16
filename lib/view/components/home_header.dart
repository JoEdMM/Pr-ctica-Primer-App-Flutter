import 'package:aplicacion_1ercurso/view/widgets/header_cards.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: 12),
          Text("SEGUIMIENTO DE TRANSACCIONES",
            style: textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade900,
            ),
          ),
          const SizedBox(height: 20),
          Text("Balance:",
            style: textTheme.bodySmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
          Text("\$ 1.000.00",
            style: textTheme.headlineLarge!.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 50,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                HeaderCard(
                  titulo: "Ingresos",
                  monto: 1000.00,
                  icono: Icon(Icons.attach_money, color: Colors.teal),
                ),
                SizedBox(width: 12),
                HeaderCard(
                  titulo: "Egresos",
                  monto: -500.00,
                  icono: Icon(Icons.money_off, color: Colors.red),
                ),
              ],
            ),
          )
        ],
      )
    );
  }
}

