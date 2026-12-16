import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/chat_message.dart';
import '../services/ai_services.dart';

final aiServiceProvider = Provider((ref) => AiService());

final chatProvider = NotifierProvider<ChatNotifier, ChatState>(
  ChatNotifier.new,
);

class ChatState {
  const ChatState({this.messages = const [], this.isLoading = false});

  final List<ChatMessage> messages;
  final bool isLoading;
}

class ChatNotifier extends Notifier<ChatState> {
  @override
  ChatState build() => ChatState();

  Future<void> send(String text) async {
    if (state.isLoading) return;

    state = ChatState(
      messages: [
        ...state.messages,
        ChatMessage(text: text, isUser: true),
      ],
      isLoading: true,
    );

    try {
      final answer = await ref.read(aiServiceProvider).ask(text);
      state = ChatState(
        messages: [
          ...state.messages,
          ChatMessage(text: answer, isUser: false),
        ],
      );
    } catch (e) {
      state = ChatState(
        messages: [
          ...state.messages,
          ChatMessage(text: '$e - try again', isUser: false),
        ],
      );
    }
  }
}
