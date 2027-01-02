package dev.sryya.liik

import android.os.Bundle
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.security.keystore.KeyInfo
import android.hardware.biometrics.BiometricPrompt
import android.os.CancellationSignal
import android.util.Base64
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyFactory
import java.security.KeyPairGenerator
import java.security.KeyStore
import java.security.Signature
import java.security.spec.ECGenParameterSpec
import java.util.UUID
import java.util.concurrent.atomic.AtomicBoolean

class MainActivity : FlutterActivity() {
    private val channelName = "liik/mobile_approval_key"
    private val aliasPrefix = "liik_approval_"
    private var authenticating = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName).setMethodCallHandler { call, result ->
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) {
                result.error("unsupported", "Biometric signing requires Android 9 or newer.", null)
                return@setMethodCallHandler
            }
            try {
                val store = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
                when (call.method) {
                    "create", "createAttested" -> {
                        val alias = aliasPrefix + UUID.randomUUID().toString()
                        val builder = KeyGenParameterSpec.Builder(alias, KeyProperties.PURPOSE_SIGN)
                            .setAlgorithmParameterSpec(ECGenParameterSpec("secp256r1"))
                            .setDigests(KeyProperties.DIGEST_SHA256)
                            .setUserAuthenticationRequired(true)
                            .setInvalidatedByBiometricEnrollment(true)
                        if (call.method == "createAttested") {
                            val raw = call.argument<String>("challenge") ?: ""
                            val challenge = try { Base64.decode(raw, Base64.DEFAULT) } catch (_: IllegalArgumentException) { ByteArray(0) }
                            if (challenge.size != 32) {
                                result.error("invalid_request", "Invalid attestation challenge.", null)
                                return@setMethodCallHandler
                            }
                            builder.setAttestationChallenge(challenge)
                        }
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                            builder.setUserAuthenticationParameters(0, KeyProperties.AUTH_BIOMETRIC_STRONG)
                        } else {
                            @Suppress("DEPRECATION")
                            builder.setUserAuthenticationValidityDurationSeconds(-1)
                        }
                        val generator = KeyPairGenerator.getInstance(KeyProperties.KEY_ALGORITHM_EC, "AndroidKeyStore")
                        generator.initialize(builder.build())
                        val pair = generator.generateKeyPair()
                        val info = KeyFactory.getInstance(pair.private.algorithm, "AndroidKeyStore")
                            .getKeySpec(pair.private, KeyInfo::class.java)
                        @Suppress("DEPRECATION")
                        if (!info.isInsideSecureHardware) {
                            store.deleteEntry(alias)
                            result.error("unsupported", "Hardware-backed biometric keys are unavailable.", null)
                            return@setMethodCallHandler
                        }
                        val encoded = Base64.encodeToString(pair.public.encoded, Base64.NO_WRAP)
                        val response = mutableMapOf<String, Any>("alias" to alias, "publicKey" to "-----BEGIN PUBLIC KEY-----\n$encoded\n-----END PUBLIC KEY-----\n")
                        if (call.method == "createAttested") {
                            val chain = store.getCertificateChain(alias)
                            if (chain.isNullOrEmpty()) {
                                store.deleteEntry(alias)
                                result.error("unsupported", "Key attestation unavailable.", null)
                                return@setMethodCallHandler
                            }
                            response["certificateChain"] = chain.map { Base64.encodeToString(it.encoded, Base64.NO_WRAP) }
                        }
                        result.success(response)
                    }
                    "sign" -> {
                        val alias = call.argument<String>("alias") ?: ""
                        val message = call.argument<String>("message") ?: ""
                        if (!validAlias(alias) || message.isEmpty() || message.toByteArray(Charsets.UTF_8).size > 8192 || authenticating) {
                            result.error("invalid_request", "Invalid signing request.", null)
                            return@setMethodCallHandler
                        }
                        val privateKey = store.getKey(alias, null) as? java.security.PrivateKey
                            ?: throw IllegalStateException("Key unavailable")
                        val signature = Signature.getInstance("SHA256withECDSA").apply { initSign(privateKey) }
                        authenticating = true
                        val completed = AtomicBoolean(false)
                        val prompt = BiometricPrompt.Builder(this)
                            .setTitle("Confirm Liik change")
                            .setNegativeButton("Cancel", mainExecutor) { _, _ ->
                                if (completed.compareAndSet(false, true)) {
                                    authenticating = false
                                    result.error("authentication_failed", "Cancelled.", null)
                                }
                            }
                            .build()
                        prompt.authenticate(BiometricPrompt.CryptoObject(signature), CancellationSignal(), mainExecutor,
                            object : BiometricPrompt.AuthenticationCallback() {
                                override fun onAuthenticationError(errorCode: Int, errString: CharSequence) {
                                    if (completed.compareAndSet(false, true)) {
                                        authenticating = false
                                        result.error("authentication_failed", errString.toString(), null)
                                    }
                                }
                                override fun onAuthenticationSucceeded(authResult: BiometricPrompt.AuthenticationResult) {
                                    if (!completed.compareAndSet(false, true)) return
                                    authenticating = false
                                    try {
                                        val signer = authResult.cryptoObject?.signature ?: throw IllegalStateException("Signature unavailable")
                                        signer.update(message.toByteArray(Charsets.UTF_8))
                                        result.success(Base64.encodeToString(signer.sign(), Base64.NO_WRAP))
                                    } catch (e: Exception) { result.error("sign_failed", "Signing failed.", null) }
                                }
                            })
                    }
                    "delete" -> {
                        val alias = call.argument<String>("alias") ?: ""
                        if (!validAlias(alias)) { result.error("invalid_request", "Invalid key.", null); return@setMethodCallHandler }
                        store.deleteEntry(alias)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) { authenticating = false; result.error("key_error", "Biometric key unavailable.", null) }
        }
    }

    private fun validAlias(alias: String): Boolean =
        alias.startsWith(aliasPrefix) && try { UUID.fromString(alias.removePrefix(aliasPrefix)); true } catch (_: Exception) { false }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        WindowCompat.enableEdgeToEdge(window)
    }
}
