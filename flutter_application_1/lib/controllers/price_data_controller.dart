
import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class PriceDataController extends GetxController {
  WebSocketChannel? channel;
  StreamSubscription? subscription;

  // Current product price
  final RxDouble oldPrice = 50.0.obs;

  // Last update timestamp
  final Rxn<DateTime> timestamp = Rxn<DateTime>();

  // Connection status
  final RxBool isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    connectToSocket();
  }

  Future<void> connectToSocket() async {
    try {
      channel = WebSocketChannel.connect(
        Uri.parse('ws://10.0.2.2:8080'),
      );

      // Wait until connection is established
      await channel!.ready;

      isConnected.value = true;

      subscription = channel!.stream.listen(
        (message) {
          final data = jsonDecode(message);

          oldPrice.value = (data['price'] as num).toDouble();

          timestamp.value = DateTime.parse(data['timestamp']);

          print('New Price: ${oldPrice.value}');
          print('Timestamp: ${timestamp.value}');
        },
        onDone: () {
          isConnected.value = false;
          print('WebSocket connection closed');
        },
        onError: (error) {
          isConnected.value = false;
          print('WebSocket Error: $error');
        },
      );
    } catch (e) {
      isConnected.value = false;
      print('Connection Error: $e');
    }
  }

  void disconnectFromSocket() {
    subscription?.cancel();
    channel?.sink.close();

    isConnected.value = false;
  }

  @override
  void onClose() {
    disconnectFromSocket();
    super.onClose();
  }
}
