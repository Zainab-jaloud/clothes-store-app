
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  WebSocketChannel? _channel;

  // Connect to WebSocket server
  void connect({
    required Function(double price, DateTime timestamp) onPriceUpdate,
    required Function(String error) onError,
  }) {
    try {
      _channel = WebSocketChannel.connect(
        Uri.parse('ws://10.0.2.2:8080'),
      );

      _channel!.stream.listen(
        (message) {
          try {
            final data = jsonDecode(message);

            final double price = (data['price'] as num).toDouble();

            final DateTime timestamp =
                DateTime.parse(data['timestamp']);

            onPriceUpdate(price, timestamp);
          } catch (e) {
            onError('Invalid message: $e');
          }
        },
        onError: (error) {
          onError('WebSocket error: $error');
        },
        onDone: () {
          print('WebSocket connection closed');
        },
      );
    } catch (e) {
      onError('Connection failed: $e');
    }
  }

  // Close connection
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }
}
