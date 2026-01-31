import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/image_controller.dart';
import '../models/image_model.dart';
import '../utils/share_utils.dart'; // ← utilitario para compartir imágenes

/// Página para visualizar imágenes en pantalla completa.
/// Soporta:
/// ✔ Zoom
/// ✔ Swipe izquierda/derecha (carrusel)
/// ✔ Indicador de página (1 / N)
class FullScreenPage extends StatefulWidget {
  @override
  State<FullScreenPage> createState() => _FullScreenPageState();
}

class _FullScreenPageState extends State<FullScreenPage> {
  late PageController _pageController;
  int currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    /// Recibimos la imagen que el usuario tocó
    final ImageModel clickedImage =
        ModalRoute.of(context)!.settings.arguments as ImageModel;

    /// Obtenemos la lista global de imágenes
    final images = context.read<ImageController>().images;

    /// Calculamos el índice inicial donde está la imagen tocada
    currentIndex = images.indexWhere((img) => img.path == clickedImage.path);

    /// Inicializamos el PageController en esa posición
    _pageController = PageController(initialPage: currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final images = context.watch<ImageController>().images;

    return Scaffold(
      backgroundColor: Colors.black,

      /// AppBar con botón de cerrar y menú de opciones
      appBar: AppBar(
        backgroundColor: Colors.black54,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              final ImageModel currentImage = images[currentIndex];
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (_) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Icon(Icons.edit),
                      title: Text('Editar imagen'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.pushNamed(
                          context,
                          '/editor',
                          arguments: currentImage.path,
                        );
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.delete),
                      title: Text('Eliminar imagen'),
                      onTap: () {
                        Navigator.pop(context);
                        Provider.of<ImageController>(context, listen: false)
                            .removeImage(currentImage);
                        Navigator.pop(context); // cerrar la pantalla
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.share),
                      title: Text('Compartir imagen'),
                      onTap: () {
                        Navigator.pop(context);
                        shareImage(currentImage.path);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),

      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // -------------------------
          // 🔥 CARRUSEL DE IMÁGENES
          // -------------------------
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final img = images[index];

              return Center(
                child: InteractiveViewer(
                  maxScale: 4.0,
                  minScale: 1.0,
                  child: Image.file(
                    File(img.path),
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),

          // -------------------------------------
          // 🔵 INDICADOR ABAJO: "1 / 10"
          // -------------------------------------
          Positioned(
            bottom: 20,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${currentIndex + 1} / ${images.length}",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
