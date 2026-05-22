import 'dart:typed_data';

class FileSaverWeb {
  static void saveFile({
    required String name,
    required Uint8List bytes,
    required String ext,
  }) {
    throw UnsupportedError('File saving is not supported on this platform. Use web platform.');
  }
}
