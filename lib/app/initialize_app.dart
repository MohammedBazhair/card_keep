import 'dart:async';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';


Future<void> initializeApp() async {
  initializeDesktopDatabase();
  await storagePermission();
}

void initializeDesktopDatabase() {
  if (!Platform.isWindows) return;
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
}




Future<void> storagePermission() async {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    return;
  }
  await Permission.storage.request();
}
