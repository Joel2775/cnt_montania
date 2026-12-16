import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/chat_repository_impl.dart';
import '../domain/chat_message.dart';

class ChatState {
  const ChatState({
    this.messages = const [],
    this.loading = true,
    this.sending = false,
    this.errorMessage,
  });

  final List<ChatMessage> messages;
  final bool loading;
  final bool sending;
  final String? errorMessage;

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? loading,
    bool? sending,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      loading: loading ?? this.loading,
      sending: sending ?? this.sending,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this._repository) : super(const ChatState());

  final ChatRepositoryImpl _repository;
  StreamSubscription<List<ChatMessage>>? _subscription;

  void start() {
    if (!_repository.isConfigured) {
      emit(const ChatState(loading: false));
      return;
    }
    _subscription = _repository.watchMessages().listen(
      (messages) => emit(
        state.copyWith(messages: messages, loading: false, clearError: true),
      ),
      onError: (Object error) => emit(
        state.copyWith(
          loading: false,
          errorMessage: 'Error al recibir mensajes: $error',
        ),
      ),
    );
  }

  Future<bool> send({required String sender, required String text}) async {
    if (state.sending || text.trim().isEmpty) return false;
    emit(state.copyWith(sending: true, clearError: true));
    try {
      await _repository.sendMessage(sender: sender, text: text.trim());
      try {
        final messages = await _repository.loadHistory();
        if (!isClosed) {
          emit(state.copyWith(messages: messages, clearError: true));
        }
      } catch (error) {
        if (!isClosed) {
          emit(
            state.copyWith(
              errorMessage:
                  'El mensaje se envió, pero no se pudo actualizar el chat: $error',
            ),
          );
        }
      }
      return true;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(errorMessage: 'No se pudo enviar el mensaje: $error'),
        );
      }
      return false;
    } finally {
      if (!isClosed) emit(state.copyWith(sending: false));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
