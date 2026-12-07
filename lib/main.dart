import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const UasUmkmCatalogApp());
}

class UasUmkmCatalogApp extends StatelessWidget {
  const UasUmkmCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog UMKM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const LoginScreen(),
    );
  }
}