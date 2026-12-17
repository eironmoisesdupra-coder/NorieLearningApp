import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A learner's own profile photo.
///
/// The photo is cropped to a small square and kept on this device only: it is
/// never part of backups or cloud sync. It belongs to the learner who chose
/// it, so another account on the same device does not see it.
class NorieProfilePhotoStore extends ChangeNotifier {
  NorieProfilePhotoStore._();
  static final instance = NorieProfilePhotoStore._();
  static const storageKey = 'norie.profile.photo.v1';

  /// Photos larger than this are refused before decoding.
  static const maxInputBytes = 15 * 1024 * 1024;

  /// Side of the saved square, in pixels.
  static const side = 256;

  String? _owner;
  Uint8List? _bytes;
  bool _loaded = false;

  /// The photo for [owner], or null.
  Uint8List? photoFor(String owner) => _owner == owner ? _bytes : null;

  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(storageKey);
    _owner = null;
    _bytes = null;
    if (raw != null) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        _owner = map['owner'] as String;
        _bytes = base64Decode(map['png'] as String);
      } catch (_) {
        _owner = null;
        _bytes = null;
      }
    }
    _loaded = true;
    notifyListeners();
  }

  /// Crops [input] to a centred square, shrinks it and saves it for [owner].
  /// Throws [FormatException] for a file that is too big or not an image.
  Future<void> save(String owner, Uint8List input) async {
    final png = await squarePng(input);
    final prefs = await SharedPreferences.getInstance();
    final ok = await prefs.setString(
        storageKey, jsonEncode({'owner': owner, 'png': base64Encode(png)}));
    if (!ok) throw StateError('The photo could not be saved on this device.');
    _owner = owner;
    _bytes = png;
    _loaded = true;
    notifyListeners();
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(storageKey);
    _owner = null;
    _bytes = null;
    notifyListeners();
  }

  /// A [side]-pixel square PNG cut from the middle of [input].
  static Future<Uint8List> squarePng(Uint8List input) async {
    if (input.isEmpty || input.length > maxInputBytes) {
      throw const FormatException('Choose an image smaller than 15 MB.');
    }
    final ui.Codec codec;
    try {
      codec = await ui.instantiateImageCodecWithSize(
        await ui.ImmutableBuffer.fromUint8List(input),
        getTargetSize: (w, h) {
          // Shrink so the shorter side is [side]; keep the aspect ratio.
          final scale = side / (w < h ? w : h);
          return scale >= 1
              ? ui.TargetImageSize(width: w, height: h)
              : ui.TargetImageSize(
                  width: (w * scale).ceil(), height: (h * scale).ceil());
        },
      );
    } catch (_) {
      throw const FormatException('That file is not a picture we can read.');
    }
    final frame = await codec.getNextFrame();
    final image = frame.image;
    final crop = image.width < image.height ? image.width : image.height;
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    canvas.drawImageRect(
      image,
      ui.Rect.fromLTWH((image.width - crop) / 2, (image.height - crop) / 2,
          crop.toDouble(), crop.toDouble()),
      ui.Rect.fromLTWH(0, 0, side.toDouble(), side.toDouble()),
      ui.Paint()..filterQuality = ui.FilterQuality.medium,
    );
    final square = await recorder.endRecording().toImage(side, side);
    final data = await square.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    square.dispose();
    if (data == null) {
      throw const FormatException('That picture could not be prepared.');
    }
    return data.buffer.asUint8List();
  }

  @visibleForTesting
  void resetForTesting() {
    _owner = null;
    _bytes = null;
    _loaded = false;
  }
}
