import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? cafe;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    initFirebase();
  }

  // Inicializa Firebase e depois busca o café
  Future<void> initFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    getCafe();
  }

  void getCafe() {
    FirebaseFirestore.instance.collection('cafe').snapshots().listen(
      (snapshot) {
        if (snapshot.docs.isEmpty) {
          setState(() {
            cafe = "Nenhum documento";
            isLoading = false;
          });
          return;
        }

        var doc = snapshot.docs.first.data();

        setState(() {
          cafe = doc['Nome'] ?? "Campo NOME ausente";
          isLoading = false;
        });

        print("Carregado: ${doc['Nome']}");
      },
      onError: (e) {
        print("Erro Firestore: $e");
        setState(() {
          cafe = "Erro ao carregar";
          isLoading = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tela Get Firebase",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        toolbarHeight: 200,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : Text(
                cafe ?? "Sem dados",
                style: const TextStyle(fontSize: 30),
              ),
      ),
    );
  }
}
