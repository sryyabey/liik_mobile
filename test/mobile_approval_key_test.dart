import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liik_mobile/services/mobile_approval_key.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('liik/mobile_approval_key');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('passes the selected key and exact challenge to the native signer',
      () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'sign');
      expect(call.arguments,
          {'alias': 'device-key', 'message': 'exact challenge'});
      return 'encoded-signature';
    });
    final value = await const MobileApprovalKey()
        .sign(alias: 'device-key', message: 'exact challenge');
    expect(value, 'encoded-signature');
  });

  test('rejects incomplete native key responses', () async {
    messenger.setMockMethodCallHandler(
        channel, (_) async => {'alias': 'only-alias'});
    expect(() => const MobileApprovalKey().create(), throwsFormatException);
  });

  test('passes the server challenge to Android key attestation', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'createAttested');
      expect(call.arguments, {'challenge': 'server-challenge'});
      return {
        'alias': 'device-key',
        'publicKey': 'public-key',
        'certificateChain': ['leaf', 'root']
      };
    });
    final key =
        await const MobileApprovalKey().createAttested('server-challenge');
    expect(key.certificateChain, ['leaf', 'root']);
  });

  test('binds App Attest request to the server challenge and approval key',
      () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'attestAppKey');
      expect(call.arguments, {
        'keyId': 'app-key',
        'challenge': 'nonce',
        'publicKey': 'approval-key'
      });
      return 'attestation-object';
    });
    final result = await const MobileApprovalKey().attestAppKey(
        keyId: 'app-key', challenge: 'nonce', publicKey: 'approval-key');
    expect(result, 'attestation-object');
  });
}
