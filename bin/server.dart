import 'dart:io';

import 'package:ratel/ratel.dart';

Future<void> main() async {
  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = RatelServer(port: port);
  await server.startServer();
  stdout.writeln('Listening on http://localhost:${server.boundPort}');
}
