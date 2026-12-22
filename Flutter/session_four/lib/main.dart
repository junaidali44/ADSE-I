import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ContainerWidget(),
  ));
}
class ContainerWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(0, 0, 0, 0.5),
      title: Text("Container Widget"),
      centerTitle: true,
      leading: Icon(Icons.menu,size: 20,),
      ),
      body: Container(
        child: Text("Container"),
        color:Color.fromRGBO(255, 10, 10, 0.5),
        height: 150,
        width: 150,
        padding: EdgeInsets.all(40),
      ),
    );
  }
}