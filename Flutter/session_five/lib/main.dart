import 'package:flutter/material.dart';
import 'package:session_five/HomeScreen.dart';

void main() {
  // runApp(const MyApp());
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    // home: MinimalHomeScreen(),
    home : MyApp()
    ));
}

// 1. Added a root widget returning MaterialApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
          ), // Added white color for visibility
        ),
        centerTitle: true,
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0.87),
        leading:Icon(Icons.menu),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(
            20,
          ), // Reduced slightly so it fits smaller screens
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(0, 0, 0, 1),
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(
                  0,
                  0,
                  0,
                  0.3,
                ), // Changed to dark shadow so it's visible on white screen
                blurRadius: 12,
                offset: Offset(5, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Color.fromRGBO(150, 145, 145, 0.91),
                ),
              ),
              const SizedBox(height: 16), // Added spacing
              const Text(
                "Name : Ahmed Ali",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ), // Made text white
              ),
              const SizedBox(height: 8), // Added spacing
              const Text(
                "Email : AhmedAli@gmail.com",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ), // Made text light grey
              ),
              const SizedBox(height: 24), // Added spacing
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("View More"),
                    ),
                  ),
                  const SizedBox(width: 12), // Added space between buttons
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("Go Back"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
