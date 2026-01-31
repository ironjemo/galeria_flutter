import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/home_page.dart';
import 'pages/image_picker_page.dart';
import 'pages/cloud_page.dart';
import 'pages/image_editor_page.dart';
import 'pages/fullscreen_page.dart';
import 'controllers/image_controller.dart';

/// Punto de entrada principal de la aplicación.
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ImageController(),
      child: MyApp(),
    ),
  );
}

/// Widget principal que configura temas, rutas y navegación general.
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galería Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
      routes: {
        '/picker': (context) => ImagePickerPage(),
        '/cloud': (context) => CloudPage(),
        '/editor': (context) => ImageEditorPage(imagePath: ''), // ruta se pasará dinámicamente
        '/fullscreen': (context) => FullScreenPage(),
      },
    );
  }
}
