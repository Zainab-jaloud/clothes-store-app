
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

void main() async {
  final server = await HttpServer.bind(
    InternetAddress.anyIPv4,
    8080,
  );

  print('WebSocket Server running on port 8080');

  double price = 50.0;

  final clients = <WebSocket>{};

  // Listen for incoming WebSocket connections
  server.transform(WebSocketTransformer()).listen((client) {
    clients.add(client);

    print('Client connected. Total clients: ${clients.length}');

    // Send initial price immediately
    client.add(jsonEncode({
      'price': price,
      'timestamp': DateTime.now().toIso8601String(),
    }));

    client.listen(
      (message) {
        print('Received from client: $message');
      },
      onDone: () {
        clients.remove(client);
        print('Client disconnected');
      },
      onError: (error) {
        clients.remove(client);
        print('Client error: $error');
      },
    );
  });

  // Update price every 4 seconds
  Timer.periodic(const Duration(seconds: 4), (timer) {
    price = 50 + Random().nextDouble() * 70;

    final timestamp = DateTime.now().toIso8601String();

    final data = jsonEncode({
      'price': double.parse(price.toStringAsFixed(2)),
      'timestamp': timestamp,
    });

    print('New price: \$${price.toStringAsFixed(2)}');
    print('Timestamp: $timestamp');

    // Send update to all connected clients
    for (final client in clients.toList()) {
      if (client.readyState == WebSocket.open) {
        client.add(data);
      } else {
        clients.remove(client);
      }
    }
  });
}
