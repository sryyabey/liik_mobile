import 'dart:ui' as ui;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../widgets/studio_page.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key, this.initialEmail = '', this.client});

  final String initialEmail;
  final http.Client? client;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email;
  late final http.Client _client;
  bool _sending = false;
  bool _sent = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.initialEmail);
    _client = widget.client ?? http.Client();
  }

  @override
  void dispose() {
    _email.dispose();
    if (widget.client == null) _client.close();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending || !_formKey.currentState!.validate()) return;
    final loc = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final apiLocale = switch (locale.languageCode) {
      'pt' => 'pt-BR',
      'id' => 'id',
      _ => 'en',
    };
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final response = await _client
          .post(Uri.parse('$apiBaseUrl/api/forgot-password'),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'Accept-Language': locale.toLanguageTag()
              },
              body: jsonEncode(
                  {'email': _email.text.trim(), 'locale': apiLocale}))
          .timeout(const Duration(seconds: 20));
      if (!mounted) return;
      setState(() {
        if (response.statusCode == 200) {
          _sent = true;
        } else {
          _error = response.statusCode == 429
              ? loc.forgotPasswordThrottled
              : loc.forgotPasswordError;
        }
      });
    } catch (_) {
      if (mounted) setState(() => _error = loc.forgotPasswordError);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: StudioPageStyle.background,
      appBar: AppBar(
        title: Text(loc.forgotPasswordTitle),
        backgroundColor: StudioPageStyle.background,
        foregroundColor: StudioPageStyle.ink,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                        _sent
                            ? loc.forgotPasswordSent
                            : loc.forgotPasswordIntro,
                        style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: StudioPageStyle.ink)),
                    const SizedBox(height: 24),
                    if (!_sent) ...[
                      TextFormField(
                        textDirection: ui.TextDirection.ltr,
                        controller: _email,
                        enabled: !_sending,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        textInputAction: TextInputAction.send,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                            labelText: loc.emailLabel,
                            border: const OutlineInputBorder()),
                        validator: (value) =>
                            RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                                    .hasMatch(value?.trim() ?? '')
                                ? null
                                : loc.loginEmailValidation,
                        onFieldSubmitted: (_) => _send(),
                      ),
                      if (_error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Semantics(
                              liveRegion: true,
                              child: Text(_error!,
                                  style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .error))),
                        ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _sending ? null : _send,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(_sending
                              ? loc.forgotPasswordSending
                              : loc.forgotPasswordSend),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(loc.forgotPasswordBack)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
