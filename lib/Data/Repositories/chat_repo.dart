import 'package:ai_psychologist/Data/Model/Chat/chat_message.dart';

import '../../core/Providers/FB Firestore/fbfirestore_repo.dart';

class ChatRepo extends FirestoreRepo<ChatMessage> {
  ChatRepo(String sessionId) : super('chats/$sessionId/messages');

  @override
  ChatMessage? toModel(Map<String, dynamic>? item) =>
      ChatMessage.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(ChatMessage? item) => item?.toMap() ?? {};
}
