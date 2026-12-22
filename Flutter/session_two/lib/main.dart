import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeWidget(),
  ));
}

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(20, 20, 20, 0.85),
        foregroundColor: Colors.white, // Makes title and icon white
        title: const Text("Session Three"),
        centerTitle: true,
        leading: const Icon(Icons.menu),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // 1. Full-screen Doctor Doom Network Image
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYODtjeIIzOZlLSxvgyE-u1PFNJ9iQ-6_17nGf-dOiwQ&s=10',
            ),
            fit: BoxFit.cover, // Forces the image to cover the entire screen
          ),
        ),
        // 2. Aligns the rounded link bar to the bottom center
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(20, 20, 20, 0.9),
                borderRadius: BorderRadius.circular(30), // Rounded pill shape
                border: Border.all(color: Colors.greenAccent.withOpacity(0.4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: const Icon(Icons.home, color: Colors.white),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.link, color: Colors.greenAccent),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
