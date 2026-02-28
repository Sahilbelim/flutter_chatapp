import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/conversation_model.dart';

class ChatListRepository {
  final Dio _dio = DioClient().dio;

  Future<List<ConversationModel>> getConversations() async {
    final response = await _dio.get("/conversations");

    final List data =
    response.data["data"]["conversations"];

    return data
        .map((e) => ConversationModel.fromJson(e))
        .toList();
  }

  Future<void> markSeen(String conversationId) async {
    await _dio.put("/conversations/$conversationId/seen");
  }
}