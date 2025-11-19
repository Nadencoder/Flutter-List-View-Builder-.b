import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ScreenLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ScreenLayout extends StatelessWidget {
  const ScreenLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListViewBuilder",style: TextStyle(fontSize: 21),),
        backgroundColor: Colors.blue,
      ),
    body: _buildBody(),
    );
  }
}
List<String> fruits = ["Coconut","apple","pear"];
Widget _buildBody(){
  return Container(
    padding: EdgeInsets.all(10),
    child: ListView.builder(
      itemCount: fruits.length,
      itemBuilder: (context,index){
      return Container(
        padding: EdgeInsets.all(10),
        child: Text(
          fruits[index],
          style: TextStyle(fontSize: 21),
        ),
      );
    }),
  );
}