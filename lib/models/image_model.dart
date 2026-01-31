class ImageModel {
  final String path; // ← ruta local del archivo en el dispositivo
  final bool fromCloud; // ← útil cuando implementemos Firebase

  ImageModel({
    required this.path,
    this.fromCloud = false,
  });
}
