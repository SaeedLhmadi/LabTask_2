import 'package:flutter/material.dart';

class Secondscreen extends StatelessWidget{

  String TextFieldData ;

  Secondscreen({super.key,required this.TextFieldData});

  @override
  Widget build(BuildContext context) {
   
   return Scaffold(
    appBar: AppBar(

      backgroundColor: Colors.orange,
      title: Text("Second Screen"),

    ),
     
     body: Center(
      child: Column(
        children: 
        [
          Text(

          "The TextField Data From FirstScreen",
            style: TextStyle(fontSize: 20,color:Colors.red),
            
            ),
            SizedBox(height: 30,),

            Text(

          "$TextFieldData",
            style: TextStyle(fontSize: 20,color:Colors.red),
            
            ),
        ],
      ),
     ),
   );
  }



}