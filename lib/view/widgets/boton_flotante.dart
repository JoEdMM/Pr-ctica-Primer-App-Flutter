import 'package:aplicacion_1ercurso/view/components/add_transaction_dialog.dart';
import 'package:flutter/material.dart';

class FloatingAction extends StatelessWidget {
  const FloatingAction({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
            backgroundColor: Colors.teal,
            onPressed: (){
            //debe mostrar algo o card
            showModalBottomSheet(
              context: context, 
              isScrollControlled: true,
              builder: (context){
              return AddTransactionDialog();
              }
            );
          }, child: Icon(Icons.add, color: Colors.white,));
  }
}
