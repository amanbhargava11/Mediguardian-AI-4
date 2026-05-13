import 'package:flutter/material.dart';
import 'package:get/get.dart';
class AiChatController
    extends GetxController {}

class AIChatController extends GetxController {
  final TextEditingController messageController =
      TextEditingController();

  final ScrollController scrollController =
      ScrollController();

  final RxBool isTyping = false.obs;
  final RxBool isListening = false.obs;
  final RxBool isSpeaking = false.obs;

  final RxList<Map<String, dynamic>> messages = [
    {
      'isUser': false,
      'message':
          'Hello Khushi Chouhan 👋 I’m your AI healthcare assistant. How can I help you today?',
      'time': '09:40 AM',
    },
  ].obs;

  final List<String> suggestedPrompts = [
    'Analyze my symptoms',
    'Suggest healthy diet',
    'Medication reminder help',
    'Water intake recommendation',
    'Yoga for stress relief',
    'Explain my medical report',
  ];

  void sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    messages.add({
      'isUser': true,
      'message': text,
      'time': _time(),
    });

    messageController.clear();

    isTyping.value = true;

    _scrollToBottom();

    await Future.delayed(
      const Duration(seconds: 2),
    );

    isTyping.value = false;

    messages.add({
      'isUser': false,
      'message':
          'AI analysis complete. Based on your input, I recommend staying hydrated and maintaining healthy sleep patterns.',
      'time': _time(),
    });

    _scrollToBottom();
  }

  void toggleVoice() {
    isListening.value = !isListening.value;
  }

  String _time() {
    final now = DateTime.now();

    final hour =
        now.hour > 12 ? now.hour - 12 : now.hour;

    final minute =
        now.minute.toString().padLeft(2, '0');

    final period = now.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  void _scrollToBottom() {
    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration:
                const Duration(milliseconds: 350),
            curve: Curves.easeOut,
          );
        }
      },
    );
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}