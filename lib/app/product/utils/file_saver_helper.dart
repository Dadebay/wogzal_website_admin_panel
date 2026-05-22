import 'dart:typed_data';
import 'file_saver_stub.dart' if (dart.library.html) 'file_saver_web.dart';

export 'file_saver_stub.dart' if (dart.library.html) 'file_saver_web.dart';

class FileSaverHelper {
  static void saveFile({
    required String name,
    required Uint8List bytes,
    required String ext,
  }) {
    FileSaverWeb.saveFile(name: name, bytes: bytes, ext: ext);
  }
}
