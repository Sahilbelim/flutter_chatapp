// // // import 'package:socket_io_client/socket_io_client.dart' as IO;
// // // import '../network/token_storage.dart';
// // //
// // // class SocketService {
// // //   static final SocketService _instance =
// // //   SocketService._internal();
// // //
// // //   factory SocketService() {
// // //     return _instance;
// // //   }
// // //
// // //   SocketService._internal();
// // //
// // //   IO.Socket? _socket;
// // //
// // //   Future<void> connect() async {
// // //     if (_socket != null && _socket!.connected) {
// // //       return;
// // //     }
// // //
// // //     final token = await TokenStorage.getToken();
// // //
// // //     _socket = IO.io(
// // //       "http://YOUR_BACKEND_URL", // 🔥 change this
// // //       IO.OptionBuilder()
// // //           .setTransports(['websocket'])
// // //           .enableAutoConnect()
// // //           .setExtraHeaders({
// // //         "Authorization": "Bearer $token"
// // //       })
// // //           .build(),
// // //     );
// // //
// // //     _socket!.connect();
// // //
// // //     _socket!.onConnect((_) {
// // //       print("Socket Connected ✅");
// // //     });
// // //
// // //     _socket!.onDisconnect((_) {
// // //       print("Socket Disconnected ❌");
// // //     });
// // //   }
// // //
// // //   void emit(String event, dynamic data) {
// // //     _socket?.emit(event, data);
// // //   }
// // //
// // //   void on(String event, Function(dynamic) handler) {
// // //     _socket?.on(event, handler);
// // //   }
// // //
// // //   void off(String event) {
// // //     _socket?.off(event);
// // //   }
// // //
// // //   void disconnect() {
// // //     _socket?.disconnect();
// // //   }
// // // }
// //
// // import 'package:socket_io_client/socket_io_client.dart' as IO;
// // import '../network/token_storage.dart';
// //
// // class SocketService {
// //   static final SocketService _instance =
// //   SocketService._internal();
// //
// //   factory SocketService() => _instance;
// //
// //   late IO.Socket socket;
// //   bool _initialized = false;
// //
// //   SocketService._internal();
// //
// //   Future<void> init() async {
// //     if (_initialized) return;
// //
// //     final token = await TokenStorage.getToken();
// //
// //     socket = IO.io(
// //       "http://YOUR_BACKEND_URL", // 🔥 change this
// //       IO.OptionBuilder()
// //           .setTransports(['websocket'])
// //           .enableAutoConnect()
// //           .setAuth({"token": token})
// //           .build(),
// //     );
// //
// //     socket.connect();
// //
// //     socket.onConnect((_) {
// //       print("✅ Socket connected");
// //     });
// //
// //     socket.onDisconnect((_) {
// //       print("❌ Socket disconnected");
// //     });
// //
// //     _initialized = true;
// //   }
// //
// //   void on(String event, Function(dynamic) callback) {
// //     socket.on(event, callback);
// //   }
// //
// //   void emit(String event, dynamic data) {
// //     socket.emit(event, data);
// //   }
// //
// //   void dispose() {
// //     socket.dispose();
// //   }
// // }
//
// import 'package:socket_io_client/socket_io_client.dart' as IO;
// import '../network/token_storage.dart';
//
// class SocketService {
//   static final SocketService _instance =
//   SocketService._internal();
//
//   factory SocketService() => _instance;
//
//   IO.Socket? socket;
//   bool _initialized = false;
//
//   SocketService._internal();
//
//   Future<void> init() async {
//     if (_initialized) return;
//
//     final token = await TokenStorage.getToken();
//     if (token == null) return;
//
//     socket = IO.io(
//       "http://10.0.2.2:5001/",
//       IO.OptionBuilder()
//           .setTransports(['websocket'])
//           .disableAutoConnect()
//           .setAuth({"token": token})
//           .build(),
//     );
//
//     socket!.connect();
//
//     socket!.onConnect((_) {
//       print("✅ Socket connected");
//     });
//
//     socket!.onDisconnect((_) {
//       print("❌ Socket disconnected");
//     });
//
//     _initialized = true;
//   }
//
//   void on(String event, Function(dynamic) callback) {
//     socket?.on(event, callback);
//   }
//
//   void emit(String event, dynamic data) {
//     socket?.emit(event, data);
//   }
//
//   void dispose() {
//     if (socket != null) {
//       socket!.disconnect();
//       socket!.dispose();
//       socket = null;
//     }
//     _initialized = false; // 🔥 VERY IMPORTANT
//   }
// }

import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../network/token_storage.dart';

class SocketService {
  static final SocketService _instance =
  SocketService._internal();

  factory SocketService() => _instance;

  IO.Socket? socket;
  bool _initialized = false;

  SocketService._internal();

  Future<void> init() async {
    if (_initialized) return;

    final token = await TokenStorage.getToken();

    if (token == null) {
      print("❌ No token found for socket");
      return;
    }

    socket = IO.io(
      // "http://10.0.2.2:5001", // ✅ NO /api
      "https://chat-app-backend-l59r.onrender.com",
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setAuth({"token": token})
          .build(),
    );

    socket!.connect();

    socket!.onConnect((_) {
      print("✅ Socket connected");
    });

    socket!.onConnectError((err) {
      print("❌ Connect Error: $err");
    });

    socket!.onError((err) {
      print("❌ Socket Error: $err");
    });

    socket!.onDisconnect((_) {
      print("❌ Socket disconnected");
    });

    socket!.onAny((event, data) {
      print("📡 EVENT => $event : $data");
    });

    _initialized = true;
  }

  void on(String event, Function(dynamic) callback) {
    socket?.on(event, callback);
  }

  void emit(String event, dynamic data) {
    print("📤 EMIT => $event : $data");
    socket?.emit(event, data);
  }

  void dispose() {
    socket?.disconnect();
    socket?.dispose();
    socket = null;
    _initialized = false;
  }
}