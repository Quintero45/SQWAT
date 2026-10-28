import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../domain/body_math.dart';

/// No queda sitio en el disco (ENOSPC) — la UI muestra F10-04.
class NoSpaceException implements Exception {
  const NoSpaceException();
}

/// Fotos de progreso (F07-03). Aprenderás: los archivos van al directorio
/// PRIVADO de la app (getApplicationSupportDirectory): no aparecen en la
/// galería, otras apps no pueden leerlos y se borran al desinstalar. En la BD
/// solo guardamos el nombre del archivo, nunca la imagen.
class PhotosRepository {
  PhotosRepository(this._db, this._dir);
  final AppDatabase _db;
  final Future<Directory> Function() _dir;
  static const _uuid = Uuid();

  Future<Directory> photosDir() async {
    final d = Directory('${(await _dir()).path}/photos');
    if (!d.existsSync()) await d.create(recursive: true);
    return d;
  }

  Stream<List<ProgressPhoto>> watch() => (_db.select(
    _db.progressPhotos,
  )..orderBy([(p) => OrderingTerm.desc(p.date), (p) => OrderingTerm.desc(p.createdAt)])).watch();

  Future<File> fileOf(ProgressPhoto p) async => File('${(await photosDir()).path}/${p.fileName}');

  /// Guarda los bytes (ya comprimidos por el selector) y registra la foto.
  Future<void> add(Uint8List bytes, DateTime day) async {
    final id = _uuid.v4();
    final name = '$id.jpg';
    final f = File('${(await photosDir()).path}/$name');
    try {
      await f.writeAsBytes(bytes, flush: true);
    } on FileSystemException catch (e) {
      if (f.existsSync()) await f.delete();
      // 28 = ENOSPC (Linux/Android), 112 = ERROR_DISK_FULL (Windows).
      if (e.osError?.errorCode == 28 || e.osError?.errorCode == 112) {
        throw const NoSpaceException();
      }
      rethrow;
    }
    await _db
        .into(_db.progressPhotos)
        .insert(ProgressPhotosCompanion.insert(id: id, date: ymd(day), fileName: name));
  }

  Future<void> delete(ProgressPhoto p) async {
    await (_db.delete(_db.progressPhotos)..where((x) => x.id.equals(p.id))).go();
    final f = await fileOf(p);
    if (f.existsSync()) await f.delete();
  }
}

/// Raíz privada de la app; en tests se sustituye por un directorio temporal.
final appFilesDirProvider = Provider<Future<Directory> Function()>(
  (_) => getApplicationSupportDirectory,
);

final photosRepositoryProvider = Provider<PhotosRepository>(
  (ref) => PhotosRepository(ref.watch(databaseProvider), ref.watch(appFilesDirProvider)),
);

final photosProvider = StreamProvider<List<ProgressPhoto>>(
  (ref) => ref.watch(photosRepositoryProvider).watch(),
);

/// Cámara o galería → JPEG reducido (1440 px, calidad 85). Sustituible en tests.
typedef PhotoPicker = Future<Uint8List?> Function({required bool camera});

final photoPickerProvider = Provider<PhotoPicker>(
  (_) => ({required bool camera}) async {
    final x = await ImagePicker().pickImage(
      source: camera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: 1440,
      maxHeight: 1440,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.front,
    );
    return x?.readAsBytes();
  },
);
