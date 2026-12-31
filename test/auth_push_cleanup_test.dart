import 'package:flutter_test/flutter_test.dart';
import 'package:liik_mobile/auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({'bearer_token': 'old-token'});
    authSessionReady = true;
  });
  tearDown(() {
    beforeAuthSessionEnds = null;
    authSessionReady = true;
  });

  test('logout invalidates the session before cleaning the old push token',
      () async {
    String? observed;
    beforeAuthSessionEnds = (previous) async {
      expect(authSessionReady, false);
      observed = previous;
    };
    await clearTokens();
    expect(observed, 'old-token');
    expect(await getAccessToken(), isNull);
  });

  test('account replacement cleans the old token before saving the new token',
      () async {
    String? observed;
    beforeAuthSessionEnds = (previous) async {
      expect(authSessionReady, false);
      observed = previous;
    };
    await saveTokens(accessToken: 'new-token');
    expect(observed, 'old-token');
    expect(authSessionReady, true);
    expect(await getAccessToken(), 'new-token');
  });
}
