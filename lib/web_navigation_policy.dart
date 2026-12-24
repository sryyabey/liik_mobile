import 'package:webview_flutter/webview_flutter.dart';

/// Only the public Liik HTTPS origin may be displayed inside the app.
/// Do not derive this allowlist from API configuration or user-supplied links.
bool isAllowedLiikWebUrl(String url) {
  final uri = Uri.tryParse(url);
  return uri != null &&
      uri.scheme == 'https' &&
      uri.host == 'liik.net' &&
      uri.port == 443 &&
      uri.userInfo.isEmpty;
}

NavigationDecision liikNavigationDecision(NavigationRequest request) =>
    isAllowedLiikWebUrl(request.url)
        ? NavigationDecision.navigate
        : NavigationDecision.prevent;

/// Locally supplied announcement HTML uses a blank document on some platforms.
/// This exception is not used by remote page viewers.
NavigationDecision announcementNavigationDecision(NavigationRequest request) =>
    request.url == 'about:blank'
        ? NavigationDecision.navigate
        : liikNavigationDecision(request);
