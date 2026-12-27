import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

/// The app's requests go through `http.Client()`. A real socket, not the fake.
void main() {
  test('the client asks for gzip and reads a gzipped answer', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final plain = jsonEncode({
      'items': [for (var i = 0; i < 200; i++) 'Product number $i'],
    });
    final sent = gzip.encode(utf8.encode(plain));
    String? asked;
    server.listen((request) async {
      asked = request.headers.value(HttpHeaders.acceptEncodingHeader);
      request.response.headers
        ..contentType = ContentType.json
        ..set(HttpHeaders.contentEncodingHeader, 'gzip');
      request.response.add(sent);
      await request.response.close();
    });
    final client = http.Client();
    addTearDown(() async {
      client.close();
      await server.close(force: true);
    });

    final response = await client.get(
      Uri.parse('http://127.0.0.1:${server.port}/'),
    );

    expect(asked, 'gzip');
    expect(sent.length, lessThan(plain.length ~/ 2));
    expect(response.body, plain);
  });
}
