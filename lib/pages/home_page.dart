import 'dart:io';
import 'package:flutter/material.dart';
import 'package:galeria_flutter/utils/share_utils.dart';
import 'package:provider/provider.dart';
import '../controllers/image_controller.dart';
import '../models/image_model.dart';
import '../pages/image_editor_page.dart';

/// HomePage funciona como menú principal con diseño visual tipo tarjetas.
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final imageController = Provider.of<ImageController>(context);
    final images = imageController.images; // Lista global de imágenes

    return Scaffold(
      appBar: AppBar(
        title: Text("Galería Flutter"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "¿Qué deseas hacer hoy?",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            //–––––––––––––––––––––––––––––––––––––
            //     SECCIÓN: MINI GALERÍA
            //–––––––––––––––––––––––––––––––––––––
            Text(
              "Tus imágenes recientes:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 10),

            images.isEmpty
                ? Text(
                    "Aún no has seleccionado imágenes.",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  )
                : Container(
                    height: 120,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1,
                      ),
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        final img = images[index];

                        return GestureDetector(
                          onTap: () {
                            _showImageOptions(context, img);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(img.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

            SizedBox(height: 20),

            //–––––––––––––––––––––––––––––––––––––
            //       GRID DE TARJETAS DEL MENÚ
            //–––––––––––––––––––––––––––––––––––––
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1,
                children: [
                  _menuCard(
                    context,
                    icon: Icons.photo_library,
                    title: "Seleccionar imágenes",
                    route: '/picker',
                  ),
                  /*_menuCard(
                    context,
                    icon: Icons.edit,
                    title: "Editor de imágenes",
                    route: '/editor',
                  ),*/
                  _menuCard(
                    context,
                    icon: Icons.cloud_upload,
                    title: "Subir / Descargar",
                    route: '/cloud',
                  ),
                  /*_menuCard(
                    context,
                    icon: Icons.zoom_out_map,
                    title: "Pantalla completa",
                    route: '/fullscreen',
                  ),*/
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// TARJETAS estilo moderno para el menú
  Widget _menuCard(BuildContext context,
      {required IconData icon, required String title, required String route}) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.blue),
            SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // MENÚ DE OPCIONES AL TOCAR UNA IMAGEN
  // -------------------------------------------------------------
  void _showImageOptions(BuildContext context, ImageModel img) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.fullscreen),
                  title: Text("Ver en pantalla completa"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, "/fullscreen", arguments: img);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.edit),
                  title: Text("Editar imagen"),
                  onTap: () {
                    Navigator.pop(context);
                    _openEditor(context, img);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text("Eliminar imagen"),
                  onTap: () {
                    Navigator.pop(context);
                    Provider.of<ImageController>(context, listen: false)
                        .removeImage(img);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.share),
                  title: Text("Compartir imagen"),
                  onTap: () {
                    Navigator.pop(context);
                    shareImage(img.path); // Usamos tu función utilitaria
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // -------------------------------------------------------------
  // ABRIR EDITOR DE IMÁGENES (image_editor_plus)
  // -------------------------------------------------------------
  Future<void> _openEditor(BuildContext context, ImageModel img) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ImageEditorPage(
          imagePath: img.path, // ✨ Le pasamos la ruta al editor
        ),
      ),
    );

    // Si el editor devuelve una imagen editada, reemplazamos
    if (result != null && result is File) {
      final controller = Provider.of<ImageController>(context, listen: false);

      // Eliminamos la imagen original y agregamos la editada
      controller.removeImage(img);
      controller.addImage(ImageModel(path: result.path));
    }
  }
}
