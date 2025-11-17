import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void home() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TelaGet(),
    );
  }
}

class TelaGet extends StatefulWidget {
  const TelaGet({super.key});

  @override
  State<TelaGet> createState() => _TelaGetState();
}

class _TelaGetState extends State<TelaGet> {
  String? cafe;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getCafe();
  }

void getCafe() {
  FirebaseFirestore.instance.collection('cafe').snapshots().listen(
    (snapshot) {
      if (snapshot.docs.isEmpty) {
        print("Nenhum documento encontrado!");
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
