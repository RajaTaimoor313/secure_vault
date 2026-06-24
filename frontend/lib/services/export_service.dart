import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ExportService {

  Future<String> exportPasswords(
      List passwords) async {

    List<List<dynamic>> rows = [];

    rows.add([
      'Site Name',
      'Username',
      'Email',
      'Password',
      'Category',
    ]);

    for (var item in passwords) {

      rows.add([
        item['site_name'],
        item['username'],
        item['email'],
        item['password'],
        item['category'],
      ]);
    }

    String csvData = rows
    .map(
      (row) => row.join(','),
    )
    .join('\n');

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/secure_vault_export.csv',
    );

    await file.writeAsString(
      csvData,
    );

    return file.path;
  }
}