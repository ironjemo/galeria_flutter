import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../models/image_model.dart';
import '../controllers/image_controller.dart';

/// ---------------------------------------------------------------------------
/// PÁGINA DE SELECCIÓN DE IMÁGENES
///
/// Esta pantalla permite escoger imágenes desde:
///   ✔ Galería (múltiples)
///   ✔ Cámara (una foto)
///
/// Nota importante:
/// YA NO usamos una lista local de imágenes.
/// Ahora todo se guarda en el estado global (ImageController)
/// para que las imágenes NO se pierdan al cambiar de pantallas.
/// ---------------------------------------------------------------------------
class ImagePickerPage extends StatefulWidget {
  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {
  /// Instancia del selector nativo de imágenes
  final ImagePicker _picker = ImagePicker();

  // ---------------------------------------------------------------------------
  // 📌 FUNCIÓN: Seleccionar imágenes desde la galería (múltiples)
  // ---------------------------------------------------------------------------
  Future<void> pickFromGallery() async {
    final List<XFile>? images = await _picker.pickMultiImage();

    if (images == null) return;

    /// Guardamos en el estado global
    final controller = Provider.of<ImageController>(context, listen: false);

    for (var img in images) {
      controller.addImage(ImageModel(path: img.path));
    }
  }

  // ---------------------------------------------------------------------------
  // 📌 FUNCIÓN: Tomar una foto con la cámara
  // ---------------------------------------------------------------------------
  Future<void> pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

    if (photo == null) return;
    

    /// Guardamos en el estado global
    final controller = Provider.of<ImageController>(context, listen: false);
    controller.addImage(ImageModel(path: photo.path));
  }

  // ---------------------------------------------------------------------------
  // 📌 FUNCIÓN: Abrir la imagen en pantalla completa
  // ---------------------------------------------------------------------------
  void openFullScreen(ImageModel img) {
    Navigator.pushNamed(
      context,
      '/fullscreen',
      arguments: img,
    );
  }

  // ----------------------------- UI PRINCIPAL -------------------------------
  @override
  Widget build(BuildContext context) {
    /// Obtenemos lista global de imágenes
    final imageController = Provider.of<ImageController>(context);
    final selectedImages = imageController.images;

    return Scaffold(
      appBar: AppBar(title: Text("Seleccionar imágenes")),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ------------------- Botones de selección -------------------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: pickFromGallery,
                icon: Icon(Icons.photo),
                label: Text("Galería"),
              ),
              ElevatedButton.icon(
                onPressed: pickFromCamera,
                icon: Icon(Icons.camera_alt),
                label: Text("Cámara"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ------------------- GRID DE MINIATURAS -------------------
          Expanded(
            child: selectedImages.isEmpty
                ? Center(
                    child: Text(
                      "No has seleccionado imágenes aún.",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.all(10),
                    itemCount: selectedImages.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      final img = selectedImages[index];

                      return GestureDetector(
                        onTap: () => openFullScreen(img),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            File(img.path),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
