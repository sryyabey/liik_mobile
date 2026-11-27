import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

// Existing screen tests run as Premium unless a quota-specific test overrides it.
MockClient billingMockClient(
        FutureOr<http.Response> Function(http.Request) handler,
        {bool premium = true,
        int customers = 0,
        int appointments = 0}) =>
    MockClient((request) async {
      if (request.url.path == '/api/billing/status') {
        return billingStatusResponse(
            premium: premium, customers: customers, appointments: appointments);
      }
      if (request.url.path == '/api/billing/products') {
        return http.Response(
            '{"data":{"purchasing_enabled":false,"products":[]}}', 200);
      }
      return handler(request);
    });
http.Response billingStatusResponse(
        {bool premium = false, int customers = 0, int appointments = 0}) =>
    http.Response(
        jsonEncode({
          'data': {
            'plan': premium ? 'premium' : 'free',
            'rights': {
              'customers': premium ? null : 50,
              'daily_appointments': premium ? null : 5,
              'analytics_periods': premium ? [7, 30, 90] : [7],
              'premium_themes': premium
            },
            'usage': {
              'customers': customers,
              'daily_appointments': appointments
            },
            'date': '2026-10-24',
            'timezone': 'Europe/London',
          }
        }),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'});
