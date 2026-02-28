import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/message_model.dart';

class ChatRepository {
  final Dio _dio = DioClient().dio;

  Future<List<MessageModel>> getMessages(
      String conversationId) async {
    final response =
    await _dio.get("/messages/$conversationId");

    final List data =
    response.data["data"]["messages"];

    return data
        .map((e) => MessageModel.fromJson(e))
        .toList();
  }
}