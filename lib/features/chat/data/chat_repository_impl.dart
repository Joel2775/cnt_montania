import '../../../core/supabase/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/chat_message.dart';

class ChatRepositoryImpl {
  const ChatRepositoryImpl(this._supabase);

  final AppSupabaseClient _supabase;

  bool get isConfigured => _supabase.isConfigured;

  Future<List<ChatMessage>> loadHistory() async {
    final rows = await _supabase.requiredClient
        .from('chat_messages')
        .select()
        .eq('expedition_id', AppConstants.demoExpeditionId)
        .order('created_at', ascending: true);
    return rows
        .map((row) => ChatMessage.fromMap(Map<String, dynamic>.from(row)))
        .toList();
  }

  Stream<List<ChatMessage>> watchMessages() {
    return _supabase.requiredClient
        .from('chat_messages')
        .stream(primaryKey: ['id'])
        .eq('expedition_id', AppConstants.demoExpeditionId)
        .order('created_at', ascending: true)
        .map(
          (rows) => rows
              .map((row) => ChatMessage.fromMap(Map<String, dynamic>.from(row)))
              .toList(),
        );
  }

  Future<void> sendMessage({
    required String sender,
    required String text,
    bool isSystem = false,
  }) async {
    await _supabase.requiredClient.from('chat_messages').insert({
      'expedition_id': AppConstants.demoExpeditionId,
      'sender': sender,
      'text': text,
      'is_system': isSystem,
    });
  }
}
