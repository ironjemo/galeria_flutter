import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/image_controller.dart';
import '../models/image_model.dart';
import '../utils/share_utils.dart'; // ← utilitario para compartir

/// Página que muestra la galería de imágenes locales
class CloudPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Galería Local')),
      body: Consumer<ImageController>(
        builder: (context, controller, child) {
          final images = controller.images;

          if (images.isEmpty) {
            return Center(child: Text('No hay imágenes disponibles'));
          }

          return GridView.builder(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              final ImageModel img = images[index];
              return GestureDetector(
                onTap: () {
                  // Abrir menú tipo BottomSheet al tocar la imagen
                  showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    builder: (_) => SafeArea(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: Icon(Icons.fullscreen),
                              title: Text('Ver en pantalla completa'),
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.pushNamed(
                                  context,
                                  '/fullscreen',
                                  arguments: img, // enviamos ImageModel
                                );
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.edit),
                              title: Text('Editar imagen'),
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.pushNamed(
                                  context,
                                  '/editor',
                                  arguments: img.path,
                                );
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.delete),
                              title: Text('Eliminar imagen'),
                              onTap: () {
                                Navigator.pop(context);
                                controller.removeImage(img);
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.share),
                              title: Text('Compartir imagen'),
                              onTap: () {
                                Navigator.pop(context);
                                shareImage(img.path);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(img.path),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
