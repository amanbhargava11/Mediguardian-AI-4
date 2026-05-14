// lib/features/ai_chat/presentation/widgets/ai_message_bubble.dart

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class AIMessageBubble extends StatefulWidget {
  final String message;
  final String time;

  const AIMessageBubble({
    super.key,
    required this.message,
    required this.time,
  });

  @override
  State<AIMessageBubble> createState() => _AIMessageBubbleState();
}

class _AIMessageBubbleState extends State<AIMessageBubble>
    with TickerProviderStateMixin {  
  // ── Animation Controllers ──────────────────────────────────────────────
  late AnimationController _entranceController;
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late AnimationController _glowController;

  // ── Animations ─────────────────────────────────────────────────────────
  late Animation<double> _entranceAnimation;
  late Animation<double> _floatAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    // Entrance slide + fade
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _entranceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Floating effect
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -3.0, end: 3.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Subtle pulse
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Glow effect
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Start entrance animation
    _entranceController.forward();
  }

@override
void dispose() {
  _glowController.dispose();
  _pulseController.dispose();
  _floatController.dispose();
  _entranceController.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _entranceController,
        _floatController,
        _pulseController,
        _glowController,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            _floatAnimation.value * _entranceAnimation.value,
          ),
          child: Opacity(
            opacity: _entranceAnimation.value,
            child: ScaleTransition(
              scale: _pulseAnimation,
              child: child,
            ),
          ),
        );
      },
      child: _buildBubble(),
    );
  }

  // ── Main Bubble ──────────────────────────────────────────────────────────
  Widget _buildBubble() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18, left: 4),
        padding: const EdgeInsets.all(18),
        constraints: const BoxConstraints(
          maxWidth: 320,
        ),
        decoration: BoxDecoration(
          // 3D Gradient
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.65),
              Colors.white.withValues(alpha: 0.45),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.8),
            width: 1.5,
          ),
          // 3D Shadows
          boxShadow: [
            // Outer glow
            BoxShadow(
              color: AppColors.primary.withValues(alpha: _glowAnimation.value),
              blurRadius: 20,
              spreadRadius: 2,
            ),
            // Depth shadow
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 12,
              offset: const Offset(4, 8),
            ),
            // Inner highlight
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(-2, -2),
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header with Avatar ────────────────────────────────────────
            _buildHeader(),

            const SizedBox(height: 14),

            // ── Message Text ──────────────────────────────────────────────
            _buildMessageText(),

            const SizedBox(height: 10),

            // ── Time Stamp ────────────────────────────────────────────────
            _buildTimeStamp(),
          ],
        ),
      ),
    );
  }

  // ── Header with 3D Avatar ────────────────────────────────────────────────
  Widget _buildHeader() {
    return Row(
      children: [
        // 3D Avatar with glow
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [
                Color(0xFF7C4DFF),
                Color(0xFF3D5AFE),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 10,
                spreadRadius: 2,
              ),
              // 3D highlight
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.4),
                blurRadius: 4,
                offset: const Offset(-2, -2),
              ),
              // 3D shadow
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 6,
                offset: const Offset(2, 3),
              ),
            ],
          ),
          child: const Icon(
            Icons.smart_toy_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),

        const SizedBox(width: 10),

        // AI Name with gradient text effect
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Color(0xFF7C4DFF),
              Color(0xFF3D5AFE),
            ],
          ).createShader(bounds),
          child: Text(
            'MediGuardian AI',
            style: AppTextStyles.titleMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Animated status dot
        Container(
          margin: const EdgeInsets.only(left: 6),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withValues(alpha: _glowAnimation.value + 0.3),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: _glowAnimation.value),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Message Text with Typewriter Effect ─────────────────────────────────
  Widget _buildMessageText() {
    return AnimatedBuilder(
      animation: _entranceAnimation,
      builder: (context, child) {
        return Text(
          widget.message,
          style: AppTextStyles.bodyLarge.copyWith(
            height: 1.5,
            color: Colors.black87.withValues(alpha: 0.8 + (_entranceAnimation.value * 0.2)),
          ),
        );
      },
    );
  }

  // ── Time Stamp ───────────────────────────────────────────────────────────
  Widget _buildTimeStamp() {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          widget.time,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}