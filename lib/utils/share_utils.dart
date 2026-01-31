import 'package:share_plus/share_plus.dart';

/// Comparte una imagen usando aplicaciones instaladas en el dispositivo.
Future<void> shareImage(String path) async {
  await Share.shareXFiles([XFile(path)], text: 'Mira esta imagen!');
}
