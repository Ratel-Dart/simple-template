import 'dart:convert';
import 'dart:io';

import 'package:ratel/ratel.dart';
import 'package:test/test.dart';

void main() {
  late RatelServer server;
  late HttpClient client;

  setUp(() async {
    Injector.ambient = Injector.scoped();
    client = HttpClient();
    server = RatelServer(port: 0);
    await server.startServer();
  });

  tearDown(() async {
    client.close(force: true);
    await server.stop(force: true);
  });

  Future<(int, Object?)> send(String method, String path,
      [Object? body]) async {
    final request =
        await client.open(method, 'localhost', server.boundPort!, path);
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
    }
    final response = await request.close();
    final text = await response.transform(utf8.decoder).join();
    return (response.statusCode, jsonDecode(text));
  }

  test('creates a task and reads it back', () async {
    final task = {'id': 1, 'title': 'Write the docs'};

    final (created, body) =
        await send('POST', '/tasks', {'title': 'Write the docs'});
    expect(created, 201);
    expect(body, task);

    final (_, found) = await send('GET', '/tasks/1');
    expect(found, task);

    final (_, all) = await send('GET', '/tasks');
    expect(all, [task]);
  });

  test('refuses a task without a title', () async {
    final (status, body) = await send('POST', '/tasks', {'title': ' '});

    expect(status, 400);
    expect((body as Map)['errors'], [
      {'field': 'title', 'rule': 'notBlank', 'message': 'must not be blank'},
    ]);
  });

  test('answers 404 for a task that does not exist', () async {
    final (status, body) = await send('GET', '/tasks/7');

    expect(status, 404);
    expect((body as Map)['detail'], 'No such task');
  });
}
