import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:isar_community/isar.dart';

Future<void> initializeTestIsar() async {
  await Isar.initializeIsarCore(libraries: {Abi.current(): isarCoreLibraryPath()}, download: false);
}

String isarCoreLibraryPath() {
  final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, dynamic>;
  final packages = config['packages'] as List<dynamic>;
  final libs = packages.cast<Map<String, dynamic>>().firstWhere(
    (item) => item['name'] == 'isar_community_flutter_libs',
  );
  final root = Directory.fromUri(Uri.parse(libs['rootUri'] as String));
  final binary = switch (Abi.current()) {
    Abi.windowsX64 || Abi.windowsArm64 => 'windows/libisar.dll',
    Abi.macosX64 || Abi.macosArm64 => 'macos/libisar.dylib',
    _ => 'linux/libisar.so',
  };
  return '${root.path}/$binary';
}
