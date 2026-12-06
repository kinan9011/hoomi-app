import 'package:web_socket_channel/web_socket_channel.dart';

// ponytail: browsers cannot set headers on a WebSocket upgrade; headers dropped.
WebSocketChannel connectWebSocket(Uri uri, Map<String, String> headers) =>
    WebSocketChannel.connect(uri);
