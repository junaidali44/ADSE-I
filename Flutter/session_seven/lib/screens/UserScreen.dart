import 'package:flutter/material.dart';
import 'package:session_seven/data/UserData.dart';

class UserScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Users Lists"),
        centerTitle: true,
        backgroundColor: Color.fromRGBO(70, 2, 148, 1),
      ),
      body: ListView.builder(
        itemCount: userlis,
        itemBuilder: (context ,index){
          
        }
        ),
    );
  }
}