import Flutter
import UIKit
import Security
import LocalAuthentication
import DeviceCheck
import CryptoKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "LiikMobileApprovalKey") else { return }
    let channel = FlutterMethodChannel(name: "liik/mobile_approval_key", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      if call.method == "createAppAttestKey" || call.method == "attestAppKey" {
        self.handleAppAttest(call, result: result)
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        let response = self.handleApprovalKey(call)
        DispatchQueue.main.async { result(response) }
      }
    }
  }

  private func handleAppAttest(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let service = DCAppAttestService.shared
    guard service.isSupported else {
      result(FlutterError(code: "unsupported", message: "App Attest is unavailable on this device.", details: nil))
      return
    }
    if call.method == "createAppAttestKey" {
      service.generateKey { keyId, error in
        DispatchQueue.main.async {
          guard let keyId = keyId, error == nil else {
            result(FlutterError(code: "attestation_failed", message: "Could not create App Attest key.", details: nil))
            return
          }
          result(keyId)
        }
      }
      return
    }
    let args = call.arguments as? [String: Any] ?? [:]
    guard let keyId = args["keyId"] as? String, !keyId.isEmpty, keyId.utf8.count <= 200,
      let encodedChallenge = args["challenge"] as? String,
      let challenge = Data(base64Encoded: encodedChallenge), challenge.count == 32,
      let publicKey = args["publicKey"] as? String, !publicKey.isEmpty, publicKey.utf8.count <= 1024 else {
      result(FlutterError(code: "invalid_request", message: "Invalid attestation request.", details: nil))
      return
    }
    // Bind this app-instance attestation to the server nonce and proposed approval key.
    // App Attest does not attest the approval key's own biometric access controls.
    var clientData = Data("liik.mobile.app-attest.v1\0".utf8)
    clientData.append(challenge)
    clientData.append(Data(publicKey.utf8))
    let hash = Data(SHA256.hash(data: clientData))
    service.attestKey(keyId, clientDataHash: hash) { attestation, error in
      DispatchQueue.main.async {
        guard let attestation = attestation, error == nil else {
          result(FlutterError(code: "attestation_failed", message: "App Attest verification request failed.", details: nil))
          return
        }
        result(attestation.base64EncodedString())
      }
    }
  }

  private func handleApprovalKey(_ call: FlutterMethodCall) -> Any? {
    let prefix = "liik.approval."
    let args = call.arguments as? [String: Any] ?? [:]
    if call.method == "create" {
      let alias = prefix + UUID().uuidString.lowercased()
      var error: Unmanaged<CFError>?
      guard let access = SecAccessControlCreateWithFlags(nil, kSecAttrAccessibleWhenUnlockedThisDeviceOnly,
        [.privateKeyUsage, .biometryCurrentSet], &error) else {
        return FlutterError(code: "unsupported", message: "Biometric key protection unavailable.", details: nil)
      }
      let attributes: [String: Any] = [
        kSecAttrKeyType as String: kSecAttrKeyTypeECSECPrimeRandom,
        kSecAttrKeySizeInBits as String: 256,
        kSecAttrTokenID as String: kSecAttrTokenIDSecureEnclave,
        kSecPrivateKeyAttrs as String: [kSecAttrIsPermanent as String: true,
          kSecAttrApplicationTag as String: Data(alias.utf8), kSecAttrAccessControl as String: access]
      ]
      guard let key = SecKeyCreateRandomKey(attributes as CFDictionary, &error),
        let publicKey = SecKeyCopyPublicKey(key),
        let raw = SecKeyCopyExternalRepresentation(publicKey, &error) as Data?, raw.count == 65 else {
        return FlutterError(code: "key_error", message: "Secure Enclave key unavailable.", details: nil)
      }
      // SubjectPublicKeyInfo header for an uncompressed P-256 public key.
      let header: [UInt8] = [0x30,0x59,0x30,0x13,0x06,0x07,0x2a,0x86,0x48,0xce,0x3d,0x02,0x01,0x06,0x08,0x2a,0x86,0x48,0xce,0x3d,0x03,0x01,0x07,0x03,0x42,0x00]
      let pem = "-----BEGIN PUBLIC KEY-----\n" + (Data(header) + raw).base64EncodedString() + "\n-----END PUBLIC KEY-----\n"
      return ["alias": alias, "publicKey": pem]
    }
    guard let alias = args["alias"] as? String, alias.hasPrefix(prefix),
      UUID(uuidString: String(alias.dropFirst(prefix.count))) != nil else {
      return FlutterError(code: "invalid_request", message: "Invalid key.", details: nil)
    }
    let query: [String: Any] = [kSecClass as String: kSecClassKey,
      kSecAttrKeyType as String: kSecAttrKeyTypeECSECPrimeRandom,
      kSecAttrApplicationTag as String: Data(alias.utf8)]
    if call.method == "delete" {
      let status = SecItemDelete(query as CFDictionary)
      return status == errSecSuccess || status == errSecItemNotFound ? nil : FlutterError(code: "key_error", message: "Could not delete key.", details: nil)
    }
    guard call.method == "sign", let message = args["message"] as? String,
      !message.isEmpty, message.utf8.count <= 8192 else {
      return FlutterError(code: "invalid_request", message: "Invalid signing request.", details: nil)
    }
    let context = LAContext()
    context.localizedReason = "Confirm Liik change"
    var request = query
    request[kSecReturnRef as String] = true
    request[kSecUseAuthenticationContext as String] = context
    var item: CFTypeRef?
    guard SecItemCopyMatching(request as CFDictionary, &item) == errSecSuccess, let item = item else {
      return FlutterError(code: "authentication_failed", message: "Biometric authentication failed or key unavailable.", details: nil)
    }
    let key = item as! SecKey
    var error: Unmanaged<CFError>?
    guard let signature = SecKeyCreateSignature(key, .ecdsaSignatureMessageX962SHA256, Data(message.utf8) as CFData, &error) as Data? else {
      return FlutterError(code: "authentication_failed", message: "Biometric authentication failed or key unavailable.", details: nil)
    }
    return signature.base64EncodedString()
  }
}
