import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/supabase/supabase_client.dart';
import '../../../core/widgets/clay_surface.dart';
import '../data/chat_repository_impl.dart';
import 'chat_cubit.dart';

class ChatPanel extends StatelessWidget {
  const ChatPanel({required this.sender, super.key});

  final String sender;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ChatCubit(context.read<ChatRepositoryImpl>())..start(),
      child: _ChatView(sender: sender),
    );
  }
}

class _ChatView extends StatefulWidget {
  const _ChatView({required this.sender});

  final String sender;

  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await context.read<ChatCubit>().send(sender: widget.sender, text: text);
    if (mounted && context.read<ChatCubit>().state.errorMessage == null) {
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final configured = context.read<AppSupabaseClient>().isConfigured;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              const Icon(Icons.forum_outlined, color: AppColors.secondaryText),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Chat con Refugio · En tiempo real',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Icon(
                Icons.circle,
                size: 12,
                color: configured ? const Color(0xFF53B978) : AppColors.danger,
              ),
            ],
          ),
        ),
        Expanded(
          child: !configured
              ? const Center(
                  child: Text(
                    'Chat disponible al configurar Supabase.',
                    textAlign: TextAlign.center,
                  ),
                )
              : BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    if (state.errorMessage != null && state.messages.isEmpty) {
                      return Center(child: Text(state.errorMessage!));
                    }
                    return ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(12),
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        final message = state.messages[index];
                        if (message.isSystem) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Center(
                              child: ClaySurface(
                                color:
                                    message.text.toLowerCase().contains(
                                      'alerta',
                                    )
                                    ? AppColors.pink
                                    : AppColors.teal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                radius: 22,
                                child: Text(
                                  'SISTEMA · ${message.text}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        final isClimber =
                            message.sender == AppConstants.climberRole ||
                            message.sender == AppConstants.climberName;
                        final senderLabel = isClimber
                            ? 'ANDINISTA'
                            : message.sender == AppConstants.rescuerRole ||
                                  message.sender == AppConstants.rescuerName
                            ? 'RESCATISTA'
                            : message.sender.toUpperCase();
                        return Align(
                          alignment: isClimber
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 280),
                            child: ClaySurface(
                              color: isClimber
                                  ? AppColors.blue
                                  : AppColors.teal,
                              radius: 20,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    senderLabel,
                                    style: const TextStyle(
                                      color: AppColors.secondaryText,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(message.text),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
        BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) => Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                if (state.errorMessage != null && state.messages.isNotEmpty)
                  Text(
                    state.errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Escribe un mensaje…',
                          filled: true,
                          fillColor: AppColors.background,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ClayPressable(
                      onPressed: state.sending ? () {} : _send,
                      color: const Color(0xFF4D83E8),
                      radius: 18,
                      padding: const EdgeInsets.all(11),
                      child: const Icon(Icons.send, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
