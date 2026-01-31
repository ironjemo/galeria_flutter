import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_editor_plus/image_editor_plus.dart';

/// Página para editar imágenes usando `image_editor_plus`
class ImageEditorPage extends StatefulWidget {
  final String imagePath;

  ImageEditorPage({required this.imagePath});

  @override
  State<ImageEditorPage> createState() => _ImageEditorPageState();
}

class _ImageEditorPageState extends State<ImageEditorPage> {
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _openEditor());
  }

  Future<void> _openEditor() async {
    if (_opening) return;
    _opening = true;

    try {
      final Uint8List originalBytes = File(widget.imagePath).readAsBytesSync();

      final editedBytes = await Navigator.push<Uint8List?>(
        context,
        MaterialPageRoute(
          builder: (context) => ImageEditor(
            image: originalBytes,
          ),
        ),
      );

      if (editedBytes == null) {
        Navigator.pop(context, null);
        return;
      }

      final directory = File(widget.imagePath).parent;
      final newFile = File(
        "${directory.path}/edited_${DateTime.now().millisecondsSinceEpoch}.jpg",
      );

      await newFile.writeAsBytes(editedBytes);
      Navigator.pop(context, newFile);
    } catch (e, st) {
      debugPrint('Error al editar la imagen: $e\n$st');
      Navigator.pop(context, null);
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editor de imágenes')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Abriendo editor...'),
          ],
        ),
      ),
    );
  }
}
