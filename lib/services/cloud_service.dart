/*import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// Servicio para manejar operaciones en Firebase Storage:
/// subir imágenes, obtener URLs y listar imágenes existentes.
class CloudService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Sube una imagen a Firebase Storage
  /// [imageFile] → archivo local
  /// [fileName] → nombre único para el archivo en la nube
  /// Retorna la URL de descarga de la imagen
  Future<String?> uploadImage(File imageFile, String fileName) async {
    try {
      final ref = _storage.ref().child('images/$fileName');
      await ref.putFile(imageFile);
      final downloadURL = await ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      print('Error al subir imagen: $e');
      return null;
    }
  }

  /// Obtiene la URL de descarga de una imagen ya existente
  Future<String?> getImageURL(String fileName) async {
    try {
      final ref = _storage.ref().child('images/$fileName');
      final downloadURL = await ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      print('Error al obtener URL de imagen: $e');
      return null;
    }
  }

  /// Lista todas las imágenes en la carpeta 'images/' y devuelve sus URLs
  Future<List<String>> listAllImages() async {
    try {
      final ref = _storage.ref().child('images');
      final result = await ref.listAll();
      List<String> urls = [];
      for (var item in result.items) {
        final url = await item.getDownloadURL();
        urls.add(url);
      }
      return urls;
    } catch (e) {
      print('Error al listar imágenes: $e');
      return [];
    }
  }
}*/
