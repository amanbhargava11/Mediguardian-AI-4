  import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/ai_chat_controller.dart';
import '../widgets/voice_wave_widget.dart';

class VoiceChatScreen extends StatelessWidget {
  const VoiceChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AIChatController>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                      ),
                    ),

                    Text(
                      'Voice Assistant',
                      style:
                          AppTextStyles.titleLarge,
                    ),
                  ],
                ),

                const Spacer(),

                AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 400),
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient:
                        AppGradients.primaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary
                            .withOpacity(0.4),
                        blurRadius: 40,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.mic_rounded,
                    size: 90,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 50),

                const VoiceWaveWidget(),

                const SizedBox(height: 24),

                Obx(
                  () => Text(
                    controller.isListening.value
                        ? 'Listening...'
                        : 'Tap microphone to speak',
                    style:
                        AppTextStyles.bodyLarge,
                  ),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: controller.toggleVoice,
                  child: Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white
                          .withOpacity(0.55),
                    ),
                    child: const Icon(
                      Icons.mic_rounded,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}