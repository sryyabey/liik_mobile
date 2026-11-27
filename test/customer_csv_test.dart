import 'dart:convert';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/customer_csv_page.dart';
import 'package:liik_mobile/services/customer_csv_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

final preview = {
  'headers': ['Full name', 'Telephone', 'Country'],
  'samples': [
    ['Jamie', '2025550123', 'US']
  ],
  'mapping': {
    'name': '0',
    'phone': '1',
    'country': '2',
    'email': '',
    'address': '',
    'notes': ''
  },
  'preview_token': 'preview-token',
};
final bytes = Uint8List.fromList(
    utf8.encode('Full name,Telephone,Country\nJamie,2025550123,US\n'));

Widget app(Widget page,
        {Locale locale = const Locale('en'), double scale = 1}) =>
    MaterialApp(
      locale: locale,
      supportedLocales: liikLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate
      ],
      builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: child!),
      home: page,
    );

void main() {
  setUp(() =>
      SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'}));

  test(
      'Multipart API sends token, language, same file and selected column indexes',
      () async {
    final requests = <http.Request>[];
    await http.runWithClient(() async {
      final api = CustomerCsvApi();
      await api.preview(bytes, 'clients.csv');
      await api.import(bytes, 'clients.csv', 'preview-token',
          {'name': 0, 'phone': 1, 'country': 2, 'email': null});
    },
        () => MockClient((request) async {
              requests.add(request);
              return http.Response(
                  jsonEncode({
                    'data': request.url.path.endsWith('preview')
                        ? preview
                        : {'created': 1, 'skipped': 0}
                  }),
                  200);
            }));
    expect(requests, hasLength(2));
    expect(requests.first.headers['authorization'], 'Bearer test-token');
    expect(requests.first.headers['accept-language'], isNotEmpty);
    expect(requests.first.body, contains('filename="clients.csv"'));
    expect(requests.last.body, contains('name="mapping[name]"\r\n\r\n0'));
    expect(requests.last.body, contains('preview-token'));
    expect(requests.last.body, isNot(contains('mapping[email]')));
    expect(requests.last.body, contains('Jamie,2025550123,US'));
  });

  testWidgets('Missing mappings prevent import and oversized files stay local',
      (tester) async {
    var oversized = false;
    final actions = <String>[];
    await http.runWithClient(() async {
      await tester.pumpWidget(app(CustomerCsvPage(
          selectFile: () async => XFile.fromData(
              oversized ? Uint8List(2048 * 1024 + 1) : bytes,
              path: '/tmp/clients.csv'))));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('csv-select-file')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('csv-import')));
      await tester.tap(find.byKey(const ValueKey('csv-import')));
      await tester.pumpAndSettle();
      expect(actions, ['/api/customers/csv/preview']);
      final loc =
          AppLocalizations.of(tester.element(find.byType(CustomerCsvPage)));
      expect(find.text(loc.customerCsvRequired), findsOneWidget);
      oversized = true;
      await tester.ensureVisible(find.byKey(const ValueKey('csv-select-file')));
      await tester.tap(find.byKey(const ValueKey('csv-select-file')));
      await tester.pumpAndSettle();
      expect(actions, hasLength(1));
      expect(find.text(loc.customerCsvFileLimit), findsNWidgets(2));
    },
        () => MockClient((request) async {
              actions.add(request.url.path);
              return http.Response(
                  jsonEncode({
                    'data': {...preview, 'mapping': <String, dynamic>{}}
                  }),
                  200);
            }));
  });

  testWidgets(
      'Successful import closes the page and returns counts to refresh contacts',
      (tester) async {
    Map<String, dynamic>? result;
    await http.runWithClient(() async {
      await tester.pumpWidget(app(Builder(
          builder: (context) => Scaffold(
              body: TextButton(
                  onPressed: () async {
                    result = await Navigator.of(context)
                        .push<Map<String, dynamic>>(MaterialPageRoute(
                            builder: (_) => CustomerCsvPage(
                                selectFile: () async => XFile.fromData(bytes,
                                    path: '/tmp/clients.csv'))));
                  },
                  child: const Text('Open CSV'))))));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open CSV'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('csv-select-file')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('csv-import')));
      await tester.tap(find.byKey(const ValueKey('csv-import')));
      await tester.pumpAndSettle();
      expect(find.byType(CustomerCsvPage), findsNothing);
      expect(result, {'created': 1, 'skipped': 2});
    },
        () => MockClient((request) async => http.Response(
            jsonEncode({
              'data': request.url.path.endsWith('preview')
                  ? preview
                  : {'created': 1, 'skipped': 2}
            }),
            200)));
  });

  for (final locale in liikLocales) {
    testWidgets('CSV mapping renders on small screen with large text: $locale',
        (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var imports = 0;
      await http.runWithClient(() async {
        await tester.pumpWidget(app(
            CustomerCsvPage(
                selectFile: () async =>
                    XFile.fromData(bytes, path: '/tmp/clients.csv')),
            locale: locale,
            scale: 1.8));
        await tester.pumpAndSettle();
        await tester
            .ensureVisible(find.byKey(const ValueKey('csv-select-file')));
        await tester.tap(find.byKey(const ValueKey('csv-select-file')));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('csv-mapping-name')), findsOneWidget);
        expect(imports, 0);
        final submit = find.byKey(const ValueKey('csv-import'));
        await tester.ensureVisible(submit);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(submit);
        await tester.pumpAndSettle();
        expect(imports, 1);
        expect(find.text('Row 2: invalid phone'), findsOneWidget);
        expect(find.byKey(const ValueKey('csv-mapping-phone')), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
          () => MockClient((request) async {
                if (request.url.path.endsWith('/import')) {
                  imports++;
                  return http.Response(
                      jsonEncode({
                        'message': 'Validation failed',
                        'errors': {
                          'file': ['Row 2: invalid phone']
                        }
                      }),
                      422);
                }
                return http.Response(jsonEncode({'data': preview}), 200);
              }));
    });
  }

  testWidgets('Export preserves filters and shares downloaded CSV bytes',
      (tester) async {
    Uri? requested;
    Uint8List? shared;
    await http.runWithClient(() async {
      await tester.pumpWidget(app(CustomerCsvPage(
          search: 'Jamie',
          startsWith: 'J',
          shareFile: (data, name, origin) async {
            shared = data;
            expect(name, endsWith('.csv'));
            expect(origin.width, greaterThan(0));
          })));
      await tester.pumpAndSettle();
      final loc =
          AppLocalizations.of(tester.element(find.byType(CustomerCsvPage)));
      await tester.tap(find.text(loc.customerCsvExport));
      await tester.pumpAndSettle();
      expect(
          requested!.queryParameters, {'search': 'Jamie', 'starts_with': 'J'});
      expect(shared, bytes);
    },
        () => MockClient((request) async {
              requested = request.url;
              return http.Response.bytes(bytes, 200,
                  headers: {'content-type': 'text/csv; charset=UTF-8'});
            }));
  });

  testWidgets(
      'An expired preview requires preview again and keeps selected file',
      (tester) async {
    await http.runWithClient(() async {
      await tester.pumpWidget(app(CustomerCsvPage(
          selectFile: () async =>
              XFile.fromData(bytes, path: '/tmp/clients.csv'))));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('csv-select-file')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('csv-import')));
      await tester.tap(find.byKey(const ValueKey('csv-import')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('csv-mapping-name')), findsNothing);
      expect(find.text('clients.csv'), findsOneWidget);
      expect(find.text('Preview expired'), findsOneWidget);
      final loc =
          AppLocalizations.of(tester.element(find.byType(CustomerCsvPage)));
      await tester.ensureVisible(find.text(loc.customerCsvPreview));
      await tester.tap(find.text(loc.customerCsvPreview));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('csv-mapping-name')), findsOneWidget);
    },
        () => MockClient((request) async => request.url.path.endsWith('/import')
            ? http.Response(
                '{"message":"Validation failed","errors":{"preview_token":["Preview expired"]}}',
                422)
            : http.Response(jsonEncode({'data': preview}), 200)));
  });
}
