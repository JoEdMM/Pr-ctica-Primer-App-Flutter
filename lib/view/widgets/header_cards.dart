import 'package:flutter/material.dart';

class HeaderCard extends StatelessWidget {

  final String titulo;
  final double monto;
  final Widget icono;
  
  const HeaderCard({
    super.key, 
    required this.titulo, 
    required this.monto, 
    required this.icono,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icono,
                  SizedBox(width: 10),
                  Text(titulo, style: TextStyle(color: Colors.grey)),
                  SizedBox(width: 12),
                ],
              ),
              SizedBox(height: 8),
              Text("\$ $monto", style: textTheme.titleLarge),
            ],
          )
        ),
      ),
    );
  }
}