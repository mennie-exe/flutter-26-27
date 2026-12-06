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
          leading: Icon(Icons.adb_sharp , color: Colors.red, size: 10,),
          title: Text('portfolio'),
          elevation: 12,
          backgroundColor: Colors.amberAccent,
          centerTitle: true,
        ),
        body: Container(
          child: Text("data"),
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
//single child scroll view 
//wrap
//expanded
//padding
//sizedBox
//images
//app icon




