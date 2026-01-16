
import 'package:aplicacion_1ercurso/view/components/home_header.dart';
import 'package:aplicacion_1ercurso/view/components/navigationBar.dart';
import 'package:aplicacion_1ercurso/view/components/transactions_list.dart';
import 'package:aplicacion_1ercurso/view/widgets/boton_flotante.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      backgroundColor: Colors.teal,
      body: SafeArea(
        child: Column(
          children: [
            HomeHeader(),
            TransactionsList(),
            FloatingAction(),
            SizedBox(height: 12),
            NavBar(),
          ],
        ),
      ),
    );
  }
}




