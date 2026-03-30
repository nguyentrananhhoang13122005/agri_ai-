// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

import '../models/chat_message.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/ai_chat_viewmodel.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final quickQuestions = [
      '🌾 ${l10n.askCrops1}',
      '💧 ${l10n.askCrops2}',
      '🧪 ${l10n.askCrops3}',
      '🌿 ${l10n.askCrops4}',
      '🍃 ${l10n.askCrops5}',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF00C853),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.smart_toy_outlined,
                  color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AgriBot',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(l10n.aiAssistantTitle,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          Consumer<AiChatViewModel>(
            builder: (_, vm, __) => IconButton(
              icon: const Icon(Icons.refresh_outlined),
              tooltip: l10n.newChat,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(l10n.newChat),
                    content:
                        Text(l10n.clearChatHistory),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(l10n.cancel)),
                      TextButton(
                        onPressed: () {
                          vm.clearChat();
                          Navigator.pop(context);
                        },
                        child: Text(l10n.delete,
                            style: const TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<AiChatViewModel>(
              builder: (context, vm, _) {
                if (vm.messages.isEmpty) {
                  return const SizedBox.shrink();
                }
                return ListView.builder(
                  controller: vm.scrollController,
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                  itemCount: vm.messages.length,
                  itemBuilder: (context, i) {
                    return _MessageBubble(message: vm.messages[i]);
                  },
                );
              },
            ),
          ),

          // Quick question chips (show only when 1 message = welcome)
          Consumer<AiChatViewModel>(
            builder: (_, vm, __) {
              if (vm.messages.length > 1) return const SizedBox.shrink();
              return _QuickQuestions(
                questions: quickQuestions,
                onTap: (q) => vm.sendQuickQuestion(q, Localizations.localeOf(context).languageCode),
              );
            },
          ),

          // Input bar
          _InputBar(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Message Bubble
// ─────────────────────────────────────────────
class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == MessageRole.user;

    if (message.isLoading) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12, right: 60),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2))
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDot(0),
              const SizedBox(width: 4),
              _buildDot(150),
              const SizedBox(width: 4),
              _buildDot(300),
            ],
          ),
        ),
      );
    }

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: 12,
          left: isUser ? 60 : 0,
          right: isUser ? 0 : 60,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFF00C853) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: isUser
            ? Text(
                message.content,
                style:
                    const TextStyle(color: Colors.white, fontSize: 14.5),
              )
            : MarkdownBody(
                data: message.content == 'WELCOME_MSG' ? AppLocalizations.of(context)!.aiWelcome : message.content,
                styleSheet: MarkdownStyleSheet(
                  p: const TextStyle(fontSize: 14.5, color: Color(0xFF1A1A1A)),
                  strong: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A)),
                  listBullet: const TextStyle(
                      fontSize: 14.5, color: Color(0xFF1A1A1A)),
                  code: TextStyle(
                    backgroundColor: Colors.grey.shade100,
                    fontSize: 13,
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildDot(int delayMs) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.4, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      builder: (_, val, child) => Opacity(opacity: val, child: child),
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: Color(0xFF00C853),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Quick Questions
// ─────────────────────────────────────────────
class _QuickQuestions extends StatelessWidget {
  final List<String> questions;
  final void Function(String) onTap;
  const _QuickQuestions({required this.questions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: questions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => ActionChip(
          label: Text(questions[i],
              style: const TextStyle(fontSize: 12.5)),
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFD0E8D0)),
          onPressed: () => onTap(questions[i]),
          padding: const EdgeInsets.symmetric(horizontal: 4),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Input Bar
// ─────────────────────────────────────────────
class _InputBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<AiChatViewModel>(
      builder: (context, vm, _) {
        return Container(
          color: Colors.white,
          padding: EdgeInsets.only(
            left: 12,
            right: 8,
            top: 10,
            bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 10 : 16,
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: vm.messageController,
                    keyboardType: TextInputType.multiline,
                    maxLines: 4,
                    minLines: 1,
                    textInputAction: TextInputAction.newline,
                    decoration: InputDecoration(
                      hintText: l10n.askAboutCrops,
                      hintStyle: TextStyle(
                          color: Colors.grey.shade400, fontSize: 14),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            BorderSide(color: Colors.grey.shade200),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            BorderSide(color: Colors.grey.shade200),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(
                            color: Color(0xFF00C853), width: 1.5),
                      ),
                    ),
                    onSubmitted: (_) => vm.sendMessage(Localizations.localeOf(context).languageCode),
                  ),
                ),
                const SizedBox(width: 6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 46,
                  height: 46,
                  child: FloatingActionButton(
                    elevation: 0,
                    backgroundColor: vm.isLoading
                        ? Colors.grey.shade300
                        : const Color(0xFF00C853),
                    onPressed: vm.isLoading ? null : () => vm.sendMessage(Localizations.localeOf(context).languageCode),
                    child: vm.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.send_rounded,
                            color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
