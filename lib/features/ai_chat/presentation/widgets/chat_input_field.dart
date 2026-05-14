import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';

class ChatInputField extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onVoice;

  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onVoice,
  });

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField>
    with TickerProviderStateMixin {
  late AnimationController _containerController;
  late AnimationController _sendController;
  late AnimationController _voiceController;
  late AnimationController _floatController;
  late AnimationController _shimmerController;

  late Animation<double> _containerTilt;
  late Animation<double> _containerScale;
  late Animation<double> _sendRotation;
  late Animation<double> _sendScale;
  late Animation<double> _voicePulse;
  late Animation<double> _floatAnimation;
  late Animation<double> _shimmer;

  bool _isVoicePressed = false;
  bool _isSendPressed = false;

  @override
  void initState() {
    super.initState();

    // Container 3D animation controller
    _containerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    // Send button animation
    _sendController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Voice button pulse animation
    _voiceController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat(reverse: true);

    // Floating animation
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);

    // Shimmer effect
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _containerTilt = Tween<double>(begin: -0.02, end: 0.02).animate(
      CurvedAnimation(parent: _containerController, curve: Curves.easeInOut),
    );

    _containerScale = Tween<double>(begin: 0.98, end: 1.0).animate(
      CurvedAnimation(parent: _containerController, curve: Curves.easeInOut),
    );

    _sendRotation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _sendController, curve: Curves.elasticOut),
    );

    _sendScale = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _sendController, curve: Curves.easeInOut),
    );

    _voicePulse = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _voiceController, curve: Curves.easeInOut),
    );

    _floatAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _shimmer = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _containerController.dispose();
    _sendController.dispose();
    _voiceController.dispose();
    _floatController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  void _handleSend() {
    if (widget.controller.text.trim().isEmpty) return;
    _sendController.forward(from: 0).then((_) {
      _sendController.reverse();
    });
    widget.onSend();
  }

  void _handleVoice() {
    setState(() => _isVoicePressed = true);
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() => _isVoicePressed = false);
    });
    widget.onVoice();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _containerController,
        _floatController,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateX(_containerTilt.value)
              ..rotateY(_containerTilt.value * 0.5)
              ..scale(_containerScale.value),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.55),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withOpacity(0.7),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.8),
                    blurRadius: 15,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Shimmer effect
                  _buildShimmerEffect(),
                  // Main content
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: widget.controller,
                          style: AppTextStyles.bodyLarge,
                          decoration: InputDecoration(
                            hintText: 'Ask your healthcare question...',
                            hintStyle: AppTextStyles.bodyMedium,
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      _buildVoiceButton(),
                      const SizedBox(width: 10),
                      _buildSendButton(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerEffect() {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [
                  _shimmer.value - 0.3,
                  _shimmer.value,
                  _shimmer.value + 0.3,
                ],
                colors: [
                  Colors.transparent,
                  Colors.white.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVoiceButton() {
    return AnimatedBuilder(
      animation: _voiceController,
      builder: (context, child) {
        return GestureDetector(
          onTapDown: (_) => setState(() => _isVoicePressed = true),
          onTapUp: (_) {
            setState(() => _isVoicePressed = false);
            _handleVoice();
          },
          onTapCancel: () => setState(() => _isVoicePressed = false),
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.003)
              ..rotateY(math.sin(_voiceController.value * 2 * math.pi) * 0.1)
              ..scale(_isVoicePressed ? 0.9 : _voicePulse.value),
            alignment: Alignment.center,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.12),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary
                        .withOpacity(0.3 * _voicePulse.value),
                    blurRadius: 15 * _voicePulse.value,
                    spreadRadius: 2 * (_voicePulse.value - 1),
                  ),
                  BoxShadow(
                    color: AppColors.primary
                        .withOpacity(0.1 * _voicePulse.value),
                    blurRadius: 25 * _voicePulse.value,
                    spreadRadius: 5 * (_voicePulse.value - 1),
                  ),
                ],
              ),
              child: Icon(
                Icons.mic_rounded,
                color: AppColors.primary,
                size: 24 + (4 * (_voicePulse.value - 1)),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSendButton() {
    return AnimatedBuilder(
      animation: _sendController,
      builder: (context, child) {
        return GestureDetector(
          onTapDown: (_) => setState(() => _isSendPressed = true),
          onTapUp: (_) {
            setState(() => _isSendPressed = false);
            _handleSend();
          },
          onTapCancel: () => setState(() => _isSendPressed = false),
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.003)
              ..rotateZ(_sendRotation.value)
              ..rotateY(
                  math.sin(_sendController.value * math.pi) * 0.3)
              ..scale(_isSendPressed ? _sendScale.value : 1.0),
            alignment: Alignment.center,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppGradients.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.5),
                    blurRadius: _isSendPressed ? 25 : 15,
                    spreadRadius: _isSendPressed ? 3 : 0,
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: _isSendPressed ? 40 : 30,
                    spreadRadius: _isSendPressed ? 5 : 2,
                  ),
                ],
              ),
              child: Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: _isSendPressed ? 22 : 24,
              ),
            ),
          ),
        );
      },
    );
  }
}