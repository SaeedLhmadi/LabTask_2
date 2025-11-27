import 'package:flutter/material.dart';
import 'package:labtask2/SecondScreen.dart';

class Firstscreen extends StatefulWidget{

@override
  State<StatefulWidget> createState() {
   
   return _Firstscreen();
  }

}

class _Firstscreen extends State<Firstscreen> {
 

TextEditingController TextField1 = TextEditingController();
TextEditingController TextField2 = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      
      appBar: AppBar(

      backgroundColor: Colors.blue,
      title: Text("Task2",style: TextStyle(fontWeight:FontWeight.bold),),
      centerTitle: true,
      ),
      
      body: Center(
        child: Column(
          children: 
          [
            SizedBox(height: 20,),
            TextField(
             
             controller: TextField1,

              decoration: InputDecoration(
               labelText: "Type here",
               labelStyle: TextStyle(color: const Color.fromARGB(255, 9, 17, 24),),
               border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
               
               focusedBorder: OutlineInputBorder(
                borderSide:BorderSide(color:Colors.blueAccent),
                borderRadius: BorderRadius.circular(30)
                ),
               
              ),
            ),

             SizedBox(height: 60,),

             ElevatedButton(

              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.blue
              ),
              onPressed: (){
              setState(() 
              {
                 TextField2.text = TextField1.text;
              });
     
              }, 

              child:Text("Print",style: TextStyle(color:Colors.white),)

              ),

             SizedBox(height: 60,),

            TextField(
              readOnly: true,
              controller: TextField2,
              decoration: InputDecoration(
               hintText: "Only for show",
               labelStyle: TextStyle(color: const Color.fromARGB(255, 9, 17, 24),),
               border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
               
              ),
            ),
            
            SizedBox(height: 60,),

              ElevatedButton(

               style: ElevatedButton.styleFrom(

                 backgroundColor: Colors.blue
               ),
               
               onPressed: (){
               setState(() 
               {
                  Navigator.push(context, MaterialPageRoute(builder: (context){

                    return Secondscreen(TextFieldData: TextField1.text,);

                  }));
               });
      
               }, 

               child:Text("Go To Second Page",style: TextStyle(color:Colors.white),)

               ),
          ],
        ),
      ),
    );
  }
}

