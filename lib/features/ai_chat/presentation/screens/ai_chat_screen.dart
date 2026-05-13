import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/ai_chat_controller.dart';
import '../widgets/ai_message_bubble.dart';
import '../widgets/chat_input_field.dart';
import '../widgets/user_message_bubble.dart';
import 'voice_chat_screen.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AIChatController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient:
                            AppGradients
                                .primaryGradient,
                      ),
                      child: const Icon(
                        Icons.smart_toy_rounded,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                            'MediGuardian AI',
                            style:
                                AppTextStyles
                                    .titleLarge,
                          ),
                          Text(
                            'Healthcare Assistant',
                            style:
                                AppTextStyles
                                    .bodyMedium,
                          ),
                        ],
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.to(
                          () =>
                              const VoiceChatScreen(),
                        );
                      },
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white
                              .withOpacity(0.55),
                        ),
                        child: const Icon(
                          Icons.mic_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Obx(
                  () => ListView.builder(
                    controller:
                        controller.scrollController,
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    itemCount:
                        controller.messages.length +
                            (controller.isTyping.value
                                ? 1
                                : 0),
                    itemBuilder: (context, index) {
                      if (controller
                              .isTyping.value &&
                          index ==
                              controller
                                  .messages.length) {
                        return Align(
                          alignment:
                              Alignment.centerLeft,
                          child: Container(
                            margin:
                                const EdgeInsets.only(
                              bottom: 18,
                            ),
                            padding:
                                const EdgeInsets.all(
                              18,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white
                                  .withOpacity(0.55),
                              borderRadius:
                                  BorderRadius
                                      .circular(24),
                            ),
                            child: const SizedBox(
                              width: 60,
                              child:
                                  LinearProgressIndicator(
                                color:
                                    AppColors.primary,
                                backgroundColor:
                                    AppColors
                                        .border,
                              ),
                            ),
                          ),
                        );
                      }

                      final message =
                          controller.messages[index];

                      return AnimatedSwitcher(
                        duration: const Duration(
                          milliseconds: 300,
                        ),
                        child: message['isUser']
                            ? UserMessageBubble(
                                message:
                                    message['message'],
                                time:
                                    message['time'],
                              )
                            : AIMessageBubble(
                                message:
                                    message['message'],
                                time:
                                    message['time'],
                              ),
                      );
                    },
                  ),
                ),
              ),

              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection:
                      Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  itemCount: controller
                      .suggestedPrompts.length,
                  itemBuilder: (context, index) {
                    final prompt = controller
                        .suggestedPrompts[index];

                    return GestureDetector(
                      onTap: () {
                        controller.sendMessage(
                          prompt,
                        );
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.only(
                          right: 12,
                        ),
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white
                              .withOpacity(0.55),
                          borderRadius:
                              BorderRadius.circular(
                            22,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            prompt,
                            style:
                                AppTextStyles
                                    .bodyMedium,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: ChatInputField(
                  controller:
                      controller.messageController,
                  onVoice: () {
                    Get.to(
                      () =>
                          const VoiceChatScreen(),
                    );
                  },
                  onSend: () {
                    controller.sendMessage(
                      controller
                          .messageController.text,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}