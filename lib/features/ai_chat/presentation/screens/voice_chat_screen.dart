// lib/features/ai_chat/presentation/screens/voice_chat_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/ai_chat_controller.dart';
import '../widgets/voice_wave_widget.dart';

class VoiceChatScreen extends StatefulWidget {
  const VoiceChatScreen({super.key});

  @override
  State<VoiceChatScreen> createState() => _VoiceChatScreenState();
}

class _VoiceChatScreenState extends State<VoiceChatScreen>
    with TickerProviderStateMixin {
  // ── Animation Controllers ──────────────────────────────────────────────
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late AnimationController _orbitController;
  late AnimationController _breathController;
  late AnimationController _rippleController;
  late AnimationController _floatController;

  // ── Animations ─────────────────────────────────────────────────────────
  late Animation<double> _pulseAnimation;
  late Animation<double> _breathAnimation;
  late Animation<double> _rippleAnimation;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    // 3D Slow Rotation
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Pulse ring
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Orbiting particles
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    // Breathing glow
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _breathAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );

    // Ripple effect
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );

    // Float animation
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -12.0, end: 12.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _orbitController.dispose();
    _breathController.dispose();
    _rippleController.dispose();
    _floatController.dispose();
    super.dispose();
  }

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
                // ── App Bar ──────────────────────────────────────────────
                _buildAppBar(),

                const Spacer(),

                // ── 3D Orb Section ───────────────────────────────────────
                _build3DOrbSection(controller),

                const SizedBox(height: 50),

                // ── Voice Wave ───────────────────────────────────────────
                const VoiceWaveWidget(),

                const SizedBox(height: 24),

                // ── Status Text ──────────────────────────────────────────
                Obx(
                  () => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      controller.isListening.value
                          ? 'Listening...'
                          : 'Tap microphone to speak',
                      key: ValueKey(controller.isListening.value),
                      style: AppTextStyles.bodyLarge,
                    ),
                  ),
                ),

                const Spacer(),

                // ── Mic Button ───────────────────────────────────────────
                _buildMicButton(controller),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── App Bar ─────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: Get.back,
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'Voice Assistant',
          style: AppTextStyles.titleLarge,
        ),
      ],
    );
  }

  // ── 3D Orb Section ───────────────────────────────────────────────────────
  Widget _build3DOrbSection(AIChatController controller) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _rotationController,
        _pulseController,
        _orbitController,
        _breathController,
        _rippleController,
        _floatController,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: SizedBox(
            width: 300,
            height: 300,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // ── Ripple Rings ────────────────────────────────────────
                ..._buildRippleRings(),

                // ── Outer Glow ──────────────────────────────────────────
                _buildOuterGlow(),

                // ── Orbiting Particles ──────────────────────────────────
                ..._buildOrbitingParticles(),

                // ── 3D Main Orb ─────────────────────────────────────────
                _build3DOrb(controller),

                // ── Inner Shine ─────────────────────────────────────────
                _buildInnerShine(),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Ripple Rings ─────────────────────────────────────────────────────────
  List<Widget> _buildRippleRings() {
    return List.generate(3, (index) {
      final delay = index / 3;
      final progress = (_rippleAnimation.value + delay) % 1.0;
      final size = 240.0 + (progress * 120);
      final opacity = (1.0 - progress) * 0.4;

      return Positioned(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: opacity),
              width: 2,
            ),
          ),
        ),
      );
    });
  }

  // ── Outer Glow ───────────────────────────────────────────────────────────
  Widget _buildOuterGlow() {
    return Container(
      width: 270,
      height: 270,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: _breathAnimation.value),
            blurRadius: 60,
            spreadRadius: 20,
          ),
          BoxShadow(
            color: Colors.purpleAccent
                .withValues(alpha: _breathAnimation.value * 0.5),
            blurRadius: 80,
            spreadRadius: 10,
          ),
        ],
      ),
    );
  }

  // ── Orbiting Particles ───────────────────────────────────────────────────
  List<Widget> _buildOrbitingParticles() {
    const particleCount = 6;
    final particles = <Widget>[];

    for (int i = 0; i < particleCount; i++) {
      final angle = (_orbitController.value * 2 * math.pi) +
          (i * 2 * math.pi / particleCount);

      // Two orbit rings
      _addOrbitParticle(particles, angle, 128, 6, AppColors.primary, 0.9);
      _addOrbitParticle(
          particles, -angle + 0.5, 105, 4, Colors.purpleAccent, 0.6);
    }

    return particles;
  }

  void _addOrbitParticle(
    List<Widget> list,
    double angle,
    double radius,
    double size,
    Color color,
    double opacity,
  ) {
    final x = math.cos(angle) * radius;
    final y = math.sin(angle) * radius * 0.4; // flatten for 3D look
    final depth = math.sin(angle); // simulate depth
    final particleOpacity = opacity * ((depth + 1) / 2);
    final particleSize = size * (0.6 + (depth + 1) / 2 * 0.4);

    list.add(
      Positioned(
        left: 150 + x - particleSize / 2,
        top: 150 + y - particleSize / 2,
        child: Container(
          width: particleSize,
          height: particleSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: particleOpacity),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: particleOpacity * 0.8),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── 3D Main Orb ──────────────────────────────────────────────────────────
  Widget _build3DOrb(AIChatController controller) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001) // perspective
        ..rotateY(_rotationController.value * 2 * math.pi * 0.3)
        ..rotateX(math.sin(_rotationController.value * 2 * math.pi) * 0.15),
      child: ScaleTransition(
        scale: _pulseAnimation,
        child: Obx(
          () => AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: controller.isListening.value
                  ? const RadialGradient(
                      center: Alignment(-0.3, -0.4),
                      radius: 0.85,
                      colors: [
                        Color(0xFF00E5FF),
                        Color(0xFF1565C0),
                        Color(0xFF0D47A1),
                      ],
                    )
                  : const RadialGradient(
                      center: Alignment(-0.3, -0.4),
                      radius: 0.85,
                      colors: [
                        Color(0xFF7C4DFF),
                        Color(0xFF3D5AFE),
                        Color(0xFF1A237E),
                      ],
                    ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.6),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(8, 12),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // ── 3D highlight top-left ─────────────────────────────
                Positioned(
                  top: 30,
                  left: 35,
                  child: Container(
                    width: 60,
                    height: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0.45),
                          Colors.white.withValues(alpha: 0.0),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),

                // ── Mic Icon ─────────────────────────────────────────
                const Icon(
                  Icons.mic_rounded,
                  size: 80,
                  color: Colors.white,
                ),

                // ── Bottom shadow for 3D depth ────────────────────────
                Positioned(
                  bottom: 20,
                  child: Container(
                    width: 100,
                    height: 20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.transparent,
                        ],
                        begin: Alignment.center,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Inner Shine ──────────────────────────────────────────────────────────
  Widget _buildInnerShine() {
    return Positioned(
      top: 70,
      left: 85,
      child: Container(
        width: 30,
        height: 15,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  // ── Mic Button ───────────────────────────────────────────────────────────
  Widget _buildMicButton(AIChatController controller) {
    return Obx(
      () => GestureDetector(
        onTap: controller.toggleVoice,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: controller.isListening.value
                ? const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF1565C0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0.6),
                      Colors.white.withValues(alpha: 0.3),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary
                    .withValues(alpha: controller.isListening.value ? 0.6 : 0.3),
                blurRadius: controller.isListening.value ? 25 : 10,
                spreadRadius: controller.isListening.value ? 5 : 0,
              ),
              const BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(3, 5),
              ),
            ],
          ),
          child: Icon(
            controller.isListening.value ? Icons.stop_rounded : Icons.mic_rounded,
            size: 40,
            color: controller.isListening.value ? Colors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }
}