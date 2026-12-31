import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../auth.dart';
import '../config.dart';
import '../pages/ai_activity_page.dart';

/// Push remains inactive until a real Firebase project is supplied at build time.
class MobilePushService with WidgetsBindingObserver {
  MobilePushService._();
  static final instance = MobilePushService._();
  static const _enabled = bool.fromEnvironment('LIIK_PUSH_ENABLED');
  static const _project = String.fromEnvironment('LIIK_FIREBASE_PROJECT_ID');
  static const _sender = String.fromEnvironment('LIIK_FIREBASE_SENDER_ID');
  static const _iosApp = String.fromEnvironment('LIIK_FIREBASE_IOS_APP_ID');
  static const _iosKey = String.fromEnvironment('LIIK_FIREBASE_IOS_API_KEY');
  static const _androidApp =
      String.fromEnvironment('LIIK_FIREBASE_ANDROID_APP_ID');
  static const _androidKey =
      String.fromEnvironment('LIIK_FIREBASE_ANDROID_API_KEY');
  static final _uuid = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');

  final navigatorKey = GlobalKey<NavigatorState>();
  final messengerKey = GlobalKey<ScaffoldMessengerState>();
  final aiChanges = ValueNotifier<int>(0);
  bool _started = false;
  bool _ready = false;
  bool _registering = false;
  bool _registerAgain = false;
  bool _closingSession = false;
  String? _registeredToken;
  String? _pendingChange;
  bool _pendingIsBatch = false;
  Timer? _retry;
  int _retryCount = 0;

  Future<void> start() async {
    if (_started || !_enabled || (!Platform.isIOS && !Platform.isAndroid)) {
      return;
    }
    _started = true;
    final appId = Platform.isIOS ? _iosApp : _androidApp;
    final apiKey = Platform.isIOS ? _iosKey : _androidKey;
    if ([_project, _sender, appId, apiKey].any((value) => value.isEmpty)) {
      return;
    }
    try {
      await Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: apiKey,
              appId: appId,
              messagingSenderId: _sender,
              projectId: _project));
      _ready = true;
      WidgetsBinding.instance.addObserver(this);
      authSession.addListener(_sessionChanged);
      beforeAuthSessionEnds = unregister;
      FirebaseMessaging.instance.onTokenRefresh.listen((_) => _register());
      FirebaseMessaging.onMessage.listen(_foregroundMessage);
      FirebaseMessaging.onMessageOpenedApp.listen(_notificationOpened);
      final initial = await FirebaseMessaging.instance.getInitialMessage();
      if (initial != null) _notificationOpened(initial);
      await _register();
      await _openPending();
    } catch (_) {
      // Missing or invalid platform configuration never blocks app startup.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _retryCount = 0;
      _register();
      _openPending();
    }
  }

  void _sessionChanged() {
    if (!authSessionReady) {
      _closingSession = true;
      _retry?.cancel();
      return;
    }
    _closingSession = false;
    _retryCount = 0;
    _register();
    _openPending();
  }

  Future<void> _register() async {
    if (!_ready || _closingSession || !authSessionReady) return;
    if (_registering) {
      _registerAgain = true;
      return;
    }
    _registering = true;
    final session = authSession.value;
    try {
      if (await getAccessToken() == null ||
          session != authSession.value ||
          _closingSession ||
          !authSessionReady) {
        return;
      }
      final messaging = FirebaseMessaging.instance;
      final permission = await messaging.requestPermission(
          alert: true, badge: true, sound: true);
      if (permission.authorizationStatus == AuthorizationStatus.denied ||
          permission.authorizationStatus == AuthorizationStatus.notDetermined) {
        return;
      }
      if (_closingSession ||
          session != authSession.value ||
          !authSessionReady) {
        return;
      }
      if (Platform.isIOS && await messaging.getAPNSToken() == null) {
        if (_retryCount++ < 6) {
          _retry?.cancel();
          _retry = Timer(const Duration(seconds: 5), _register);
        }
        return;
      }
      final token = await messaging.getToken();
      if (token == null ||
          token.isEmpty ||
          session != authSession.value ||
          _closingSession ||
          !authSessionReady) {
        return;
      }
      if (_registeredToken != null && _registeredToken != token) {
        await _removeToken(_registeredToken!);
      }
      final response = await authPost(
          Uri.parse('$apiBaseUrl/api/mobile-push-device'),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json'
          },
          body: jsonEncode({
            'token': token,
            'platform': Platform.isIOS ? 'ios' : 'android',
            'locale': apiLocale.languageCode
          }));
      if (response.statusCode == 200 &&
          session == authSession.value &&
          authSessionReady) {
        _registeredToken = token;
      }
    } catch (_) {
      // Retry on resume; do not block use of the application.
    } finally {
      _registering = false;
      final retry = _registerAgain || session != authSession.value;
      _registerAgain = false;
      if (retry && authSessionReady) _register();
    }
  }

  Future<void> _removeToken(String token, {String? previousAccessToken}) async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    };
    final uri = Uri.parse('$apiBaseUrl/api/mobile-push-device');
    if (previousAccessToken != null) {
      await http.delete(uri,
          headers: withApiLanguage(
              {...headers, 'Authorization': 'Bearer $previousAccessToken'}),
          body: jsonEncode({'token': token}));
    } else {
      await authDelete(uri,
          headers: headers, body: jsonEncode({'token': token}));
    }
  }

  Future<void> unregister(String? previousAccessToken) async {
    _closingSession = true;
    _retry?.cancel();
    _pendingChange = null;
    if (!_ready) return;
    final token = _registeredToken;
    _registeredToken = null;
    try {
      if (token != null && previousAccessToken != null) {
        await _removeToken(token, previousAccessToken: previousAccessToken)
            .timeout(const Duration(seconds: 3));
      }
    } catch (_) {
      // Invalidating the FCM token also prevents delivery to this installation.
    } finally {
      try {
        await FirebaseMessaging.instance.deleteToken();
      } catch (_) {}
    }
  }

  void refreshRegistration() => _register();

  ({String id, bool isBatch})? _target(RemoteMessage message) {
    final type = message.data['type'];
    final isBatch = type == 'ai_batch';
    if (!isBatch && type != 'ai_change') return null;
    final id = message.data[isBatch ? 'batch_id' : 'change_id'];
    return id is String && _uuid.hasMatch(id)
        ? (id: id, isBatch: isBatch)
        : null;
  }

  void _notificationOpened(RemoteMessage message) {
    final target = _target(message);
    if (target == null) return;
    _pendingChange = target.id;
    _pendingIsBatch = target.isBatch;
    aiChanges.value++;
    _openPending();
  }

  void _foregroundMessage(RemoteMessage message) {
    final target = _target(message);
    if (target == null) return;
    aiChanges.value++;
    final context = navigatorKey.currentContext;
    final language =
        context == null ? 'en' : Localizations.localeOf(context).languageCode;
    final body = target.isBatch
        ? switch (language) {
            'pt' => 'Alterações de IA aguardam sua revisão.',
            'id' => 'Beberapa perubahan AI menunggu peninjauan Anda.',
            'ar' => 'تغييرات من الذكاء الاصطناعي بانتظار مراجعتك.',
            _ => 'AI changes are waiting for your review.',
          }
        : switch (language) {
            'pt' => 'Uma alteração de IA aguarda sua revisão.',
            'id' => 'Perubahan AI menunggu peninjauan Anda.',
            'ar' => 'هناك تغيير من الذكاء الاصطناعي بانتظار مراجعتك.',
            _ => 'An AI change is waiting for your review.',
          };
    final action = switch (language) {
      'pt' => 'Revisar',
      'id' => 'Tinjau',
      'ar' => 'مراجعة',
      _ => 'Review'
    };
    messengerKey.currentState?.showSnackBar(SnackBar(
      content: Text(body),
      action: SnackBarAction(
          label: action,
          onPressed: () {
            _pendingChange = target.id;
            _pendingIsBatch = target.isBatch;
            _openPending();
          }),
    ));
  }

  Future<void> _openPending() async {
    final id = _pendingChange;
    final isBatch = _pendingIsBatch;
    final session = authSession.value;
    if (id == null ||
        !authSessionReady ||
        await getAccessToken() == null ||
        session != authSession.value) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navigator = navigatorKey.currentState;
      if (navigator == null ||
          _pendingChange != id ||
          _pendingIsBatch != isBatch ||
          session != authSession.value ||
          !authSessionReady) {
        return;
      }
      _pendingChange = null;
      navigator.push(MaterialPageRoute<void>(
          builder: (_) => AiActivityPage(
              initialChangeId: isBatch ? null : id,
              initialBatchId: isBatch ? id : null)));
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }
}
