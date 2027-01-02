import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../auth.dart';
import '../config.dart';
import 'mobile_approval_key.dart';

class MobileApprovalService {
  static const _storage = FlutterSecureStorage();
  static const _storageKey = 'mobile_approval_enrollment_v1';
  static const _keys = MobileApprovalKey();

  Future<Map<String, dynamic>> _post(
      String path, Map<String, dynamic> data) async {
    final response = await authPost(
        Uri.parse('$apiBaseUrl/api/mobile-approval/$path'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json'
        },
        body: jsonEncode(data));
    if (response.statusCode < 200 || response.statusCode >= 300)
      throw StateError('Request failed (${response.statusCode})');
    return (jsonDecode(response.body) as Map<String, dynamic>)['data']
        as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>?> saved() async {
    final value = await _storage.read(key: _storageKey);
    return value == null ? null : jsonDecode(value) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> enroll() async {
    final existing = await saved();
    if (existing != null) {
      final response = await authGet(Uri.parse(
          '$apiBaseUrl/api/mobile-approval/enrollments/${existing['id']}'));
      if (response.statusCode == 200) {
        final state = (jsonDecode(response.body)
            as Map<String, dynamic>)['data'] as Map<String, dynamic>;
        if (state['revoked'] != true &&
            (state['confirmed'] == true || state['expired'] != true))
          return existing;
      } else if (response.statusCode != 404) {
        throw StateError('Could not check device enrollment');
      }
      await _keys.delete(existing['alias'] as String);
      await _storage.delete(key: _storageKey);
    }
    final key = await _keys.create();
    try {
      final enrollment = await _post(
          'enrollments', {'name': 'Liik mobile', 'public_key': key.publicKey});
      final signature = await _keys.sign(
          alias: key.alias, message: enrollment['message'] as String);
      await _post(
          'enrollments/${enrollment['id']}/prove', {'signature': signature});
      final record = {
        'alias': key.alias,
        'id': enrollment['id'],
        'comparison_code': enrollment['comparison_code'],
        'review_url': enrollment['review_url']
      };
      await _storage.write(key: _storageKey, value: jsonEncode(record));
      return record;
    } catch (_) {
      await _keys.delete(key.alias);
      rethrow;
    }
  }

  Future<void> approve(String changeId) async {
    final record = await saved();
    if (record == null) throw StateError('Device enrollment required');
    final status = await authGet(Uri.parse(
        '$apiBaseUrl/api/mobile-approval/enrollments/${record['id']}'));
    if (status.statusCode != 200) throw StateError('Could not check device');
    final data = (jsonDecode(status.body) as Map<String, dynamic>)['data']
        as Map<String, dynamic>;
    if (data['confirmed'] != true ||
        data['revoked'] == true ||
        data['device_id'] == null) throw StateError('Device is not approved');
    final challenge = await _post(
        'changes/$changeId/challenge', {'device_id': data['device_id']});
    final signature = await _keys.sign(
        alias: record['alias'] as String,
        message: challenge['message'] as String);
    final result = await _post('changes/$changeId/approve',
        {'challenge_id': challenge['id'], 'signature': signature});
    if (result['status'] != 'applied')
      throw StateError('Change was not applied');
  }
}
