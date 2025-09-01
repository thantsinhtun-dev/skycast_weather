import 'dart:convert';
import 'dart:io';

Map<String, dynamic> readJson(String name) {
  var dir = Directory.current.path;
  if (dir.endsWith('/test')) {
    dir = dir.replaceAll('/test', '');
  }

  final fileContent = File('$dir/test/$name').readAsStringSync();
  return jsonDecode(fileContent) as Map<String, dynamic>;
}
