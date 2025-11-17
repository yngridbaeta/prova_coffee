import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    // Pega o tamanho da tela
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // para a coluna ocupar só o espaço necessário
          children: [
            Image.asset(
              'assets/images/inicial.png',
              height: screenHeight * 0.70,
              width: screenWidth * 0.70,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20), // espaçamento entre imagem e texto
            Text(
              "Baeta´s Coffee",
              style: TextStyle(
                color: Colors.white, // texto branco
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),            
            Text("Bem-vindo ao nosso aconchegante cantinho do café, onde cada xícara é uma delícia para você.", style: TextStyle(color: Colors.white, fontSize: 20),)
          ],
        ),
      ),
    );
  }
}
