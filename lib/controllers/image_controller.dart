import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/image_model.dart';

/// Controlador global para manejar las imágenes seleccionadas.
/// Permite mantener las imágenes aunque el usuario cambie de pantalla.
class ImageController extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  /// Lista global de imágenes disponibles en toda la app.
  List<ImageModel> images = [];

  // Añadir una sola imagen
  void addImage(ImageModel img) {
    images.add(img);
    notifyListeners();
  }

  // Añadir varias imágenes
  void addImages(List<ImageModel> imgs) {
    images.addAll(imgs);
    notifyListeners();
  }

  // Seleccionar múltiples imágenes desde la galería
  Future<void> pickFromGallery() async {
    final List<XFile>? picked = await _picker.pickMultiImage();
    if (picked == null || picked.isEmpty) return;
    images.addAll(picked.map((img) => ImageModel(path: img.path)));
    notifyListeners();
  }

  // Tomar una foto con la cámara del dispositivo
  Future<void> pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo == null) return;
    images.add(ImageModel(path: photo.path));
    notifyListeners();
  }

  // Eliminar una imagen de la lista
  void removeImage(ImageModel img) {
    images.remove(img);
    notifyListeners();
  }

  // Limpiar TODAS las imágenes
  void clearAll() {
    images.clear();
    notifyListeners();
  }
}
