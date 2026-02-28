// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
//
// class ChatRepository {
//   final Dio _dio = DioClient().dio;
//
//   /// Get accepted contacts
//   Future<List<dynamic>> getContacts() async {
//     final response = await _dio.get("/requests/contacts");
//     return response.data["data"]["contacts"];
//   }
//
//   /// Create or get conversation
//   Future<Map<String, dynamic>> createConversation(
//       String participantId) async {
//     final response = await _dio.post(
//       "/conversations",
//       data: {"participantId": participantId},
//     );
//
//     return response.data["data"]["conversation"];
//   }
//
//   /// Get messages
//   Future<List<dynamic>> getMessages(String conversationId) async {
//     final response =
//     await _dio.get("/messages/$conversationId?page=1&limit=50");
//
//     return response.data["data"]["messages"];
//   }
//
//   /// Send message
//   Future<Map<String, dynamic>> sendMessage({
//     required String conversationId,
//     required String content,
//   }) async {
//     final response = await _dio.post(
//       "/messages",
//       data: {
//         "conversationId": conversationId,
//         "content": content,
//         "type": "text",
//       },
//     );
//
//     return response.data["data"]["message"];
//   }
// }

import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';

class ChatRepository {
  final Dio _dio = DioClient().dio;

  /// ✅ Get accepted contacts
  Future<List<dynamic>> getContacts() async {
    final response = await _dio.get("/requests/contacts");

    return response.data["data"]["contacts"];
  }

  /// ✅ Create or get conversation
  Future<Map<String, dynamic>> createConversation(
      String participantId) async {
    final response = await _dio.post(
      "/conversations",
      data: {"participantId": participantId},
    );

    return response.data["data"]["conversation"];
  }

  /// ✅ Get messages (pagination supported)
  Future<List<dynamic>> getMessages(String conversationId) async {
    final response =
    await _dio.get("/messages/$conversationId?page=1&limit=50");

    return response.data["data"]["messages"];
  }

  /// ✅ Send message
  Future<Map<String, dynamic>> sendMessage({
    required String conversationId,
    required String content,
  }) async {
    final response = await _dio.post(
      "/messages",
      data: {
        "conversationId": conversationId,
        "content": content,
        "type": "text",
      },
    );

    return response.data["data"]["message"];
  }
}