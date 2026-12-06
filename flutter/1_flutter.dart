import 'package:flutter/material.dart';

void main() {
  runApp(portfolio());
}

class portfolio extends StatelessWidget {
  const portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.cyan,
        leading: Icon(Icons.accessibility ,color: Colors.white , size: 30,),
        title: Text("portfolio" , style: TextStyle(color: Colors.white , fontSize: 32),),
        shadowColor: const Color.fromARGB(255, 82, 183, 183),
        elevation: 5,
        ),

        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                width: 5,
                color: Colors.blueGrey
              )
            ),
            width: 400,
            height: 400,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: CircleAvatar(
                    backgroundImage: AssetImage("assets/me.jpg"),
                    radius: 80,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("phone"),
                    SizedBox(width: 20,),
                    Text("010836946")
                  ],
                ),
                  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("phone"),
                    SizedBox(width: 20,),
                    Text("010836946")
                  ],
                )
              ],
            ),
          ),
        ),
      ),
      );
  }
}
//material app
//text
//safearea
//scaffold
//appbar
//icon
//center
//container
//column
//row
//padding
//sizedBox
//images
