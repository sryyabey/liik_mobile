import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../auth.dart';
import '../config.dart';

class CustomerCsvException implements Exception {
  final String message;
  final Map<String, dynamic> errors;
  final int status;
  const CustomerCsvException(this.message, this.errors, this.status);

  bool get needsPreview => errors.containsKey('preview_token');

  @override
  String toString() => errors.isEmpty
      ? message
      : errors.values
          .expand((value) => value is List ? value : [value])
          .join('\n');
}

class CustomerCsvApi {
  Uri _url(String action, [Map<String, String>? filters]) =>
      Uri.parse('$apiBaseUrl/api/customers/csv/$action')
          .replace(queryParameters: filters);

  Future<Map<String, dynamic>> _upload(String action, Uint8List bytes,
      String filename, Map<String, String> fields) async {
    final response = await authMultipart((token) async {
      final request = http.MultipartRequest('POST', _url(action));
      request.headers.addAll(
          {'Authorization': 'Bearer $token', 'Accept': 'application/json'});
      request.fields.addAll(fields);
      request.files
          .add(http.MultipartFile.fromBytes('file', bytes, filename: filename));
      return request;
    });
    _check(response);
    return Map<String, dynamic>.from(jsonDecode(response.body)['data'] as Map);
  }

  Future<Map<String, dynamic>> preview(Uint8List bytes, String filename) =>
      _upload('preview', bytes, filename, {});

  Future<Map<String, dynamic>> import(Uint8List bytes, String filename,
          String previewToken, Map<String, int?> mapping) =>
      _upload('import', bytes, filename, {
        'preview_token': previewToken,
        for (final entry in mapping.entries)
          if (entry.value != null) 'mapping[${entry.key}]': '${entry.value}',
      });

  Future<Uint8List> download(
      {bool template = false, String search = '', String? startsWith}) async {
    final response = await authGet(
        _url(
            template ? 'template' : 'export',
            template
                ? null
                : {
                    if (search.trim().isNotEmpty) 'search': search.trim(),
                    if (startsWith != null && startsWith != '#')
                      'starts_with': startsWith,
                  }),
        headers: {'Accept': 'text/csv, application/json'});
    _check(response);
    if (!(response.headers['content-type'] ?? '')
        .toLowerCase()
        .startsWith('text/csv')) {
      throw const FormatException('Expected CSV response');
    }
    return response.bodyBytes;
  }

  void _check(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;
    Map<String, dynamic> data = {};
    try {
      data = Map<String, dynamic>.from(jsonDecode(response.body) as Map);
    } catch (_) {}
    throw CustomerCsvException(
        data['message']?.toString() ?? '',
        data['errors'] is Map ? Map<String, dynamic>.from(data['errors']) : {},
        response.statusCode);
  }
}
