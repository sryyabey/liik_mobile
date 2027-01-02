import 'package:flutter/services.dart';

/// Native, hardware-backed signing primitive. Device registration and approval
/// are intentionally not enabled until their server authorization flow exists.
class MobileApprovalKey {
  const MobileApprovalKey();

  static const _channel = MethodChannel('liik/mobile_approval_key');

  Future<({String alias, String publicKey})> create() async {
    final response = await _channel.invokeMapMethod<String, dynamic>('create');
    final alias = response?['alias'];
    final publicKey = response?['publicKey'];
    if (alias is! String || publicKey is! String) {
      throw const FormatException('Invalid device key response');
    }
    return (alias: alias, publicKey: publicKey);
  }

  /// Android only. The certificate chain still requires server verification.
  Future<({String alias, String publicKey, List<String> certificateChain})>
      createAttested(String challenge) async {
    final response = await _channel.invokeMapMethod<String, dynamic>(
        'createAttested', {'challenge': challenge});
    final alias = response?['alias'];
    final publicKey = response?['publicKey'];
    final chain = response?['certificateChain'];
    if (alias is! String ||
        publicKey is! String ||
        chain is! List ||
        chain.isEmpty ||
        chain.any((item) => item is! String)) {
      throw const FormatException('Invalid attestation response');
    }
    return (
      alias: alias,
      publicKey: publicKey,
      certificateChain: chain.cast<String>()
    );
  }

  Future<String> sign({required String alias, required String message}) async {
    final signature = await _channel.invokeMethod<String>(
      'sign',
      {'alias': alias, 'message': message},
    );
    if (signature == null || signature.isEmpty) {
      throw const FormatException('Invalid signature response');
    }
    return signature;
  }

  /// App Attest proves an app-instance key, not the biometric policy of [publicKey].
  Future<String> createAppAttestKey() async {
    final keyId = await _channel.invokeMethod<String>('createAppAttestKey');
    if (keyId == null || keyId.isEmpty) {
      throw const FormatException('Invalid App Attest key identifier');
    }
    return keyId;
  }

  Future<String> attestAppKey(
      {required String keyId,
      required String challenge,
      required String publicKey}) async {
    final attestation = await _channel.invokeMethod<String>('attestAppKey', {
      'keyId': keyId,
      'challenge': challenge,
      'publicKey': publicKey,
    });
    if (attestation == null || attestation.isEmpty) {
      throw const FormatException('Invalid App Attest response');
    }
    return attestation;
  }

  Future<void> delete(String alias) =>
      _channel.invokeMethod<void>('delete', {'alias': alias});
}
