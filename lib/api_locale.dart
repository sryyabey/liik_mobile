import 'package:flutter/widgets.dart';

import 'app_locale.dart';

Locale _apiLocale = defaultLiikLocale;
Locale get apiLocale => _apiLocale;
String get apiLanguageTag => _apiLocale.toLanguageTag();

void setApiLocale(Locale locale) {
  _apiLocale = resolveLiikLocale(locale);
}

Map<String, String> withApiLanguage([Map<String, String>? headers]) => {
      if (headers != null) ...headers,
      if (headers == null ||
          !headers.keys.any((key) => key.toLowerCase() == 'accept-language'))
        'Accept-Language': apiLanguageTag,
    };
