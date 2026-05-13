import 'package:flutter/material.dart';
import 'dart:math' as math;

class DoctorHomeScreen extends StatefulWidget {
  const DoctorHomeScreen({super.key});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen>
    with TickerProviderStateMixin {

  // ── Controllers ──
  late AnimationController _fadeController;
  late AnimationController _headerController;
  late AnimationController _card1Controller;
  late AnimationController _card2Controller;
  late AnimationController _card3Controller;
  late AnimationController _actionController;
  late AnimationController _pulseController;
  late AnimationController _shimmerController;
  late AnimationController _floatController;
  late AnimationController _rotateController;
  late AnimationController _waveController;
  late AnimationController _glowController;

  // ── Header ──
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;

  // ── Cards ──
  late Animation<double> _card1Fade;
  late Animation<Offset> _card1Slide;
  late Animation<double> _card2Fade;
  late Animation<Offset> _card2Slide;
  late Animation<double> _card3Fade;
  late Animation<Offset> _card3Slide;

  // ── Actions ──
  late Animation<double> _actionFade;
  late Animation<Offset> _actionSlide;

  // ── Pulse ──
  late Animation<double> _pulseAnim;

  // ── Shimmer ──
  late Animation<double> _shimmerAnim;

  // ── Float (up-down) ──
  late Animation<double> _floatAnim;

  // ── Rotate (icon spin) ──
  late Animation<double> _rotateAnim;

  // ── Wave ──
  late Animation<double> _waveAnim;

  // ── Glow ──
  late Animation<double> _glowAnim;

  // ── Counters ──
  late Animation<int> _counter1;
  late Animation<int> _counter2;
  late Animation<int> _counter3;

  @override
  void initState() {
    super.initState();

    // ── Global fade ──
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();

    // ── Header ──
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _headerFade = CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOut,
    );
    _headerSlide = Tween<Offset>(
      begin: const Offset(0, -0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOutCubic,
    ));

    // ── Card 1 ──
    _card1Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _card1Fade = CurvedAnimation(
      parent: _card1Controller,
      curve: Curves.easeOut,
    );
    _card1Slide = Tween<Offset>(
      begin: const Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _card1Controller,
      curve: Curves.easeOutCubic,
    ));

    // ── Card 2 ──
    _card2Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _card2Fade = CurvedAnimation(
      parent: _card2Controller,
      curve: Curves.easeOut,
    );
    _card2Slide = Tween<Offset>(
      begin: const Offset(0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _card2Controller,
      curve: Curves.easeOutCubic,
    ));

    // ── Card 3 ──
    _card3Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _card3Fade = CurvedAnimation(
      parent: _card3Controller,
      curve: Curves.easeOut,
    );
    _card3Slide = Tween<Offset>(
      begin: const Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _card3Controller,
      curve: Curves.easeOutCubic,
    ));

    // ── Actions ──
    _actionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _actionFade = CurvedAnimation(
      parent: _actionController,
      curve: Curves.easeOut,
    );
    _actionSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _actionController,
      curve: Curves.easeOutCubic,
    ));

    // ── Pulse ──
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // ── Shimmer ──
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
    _shimmerAnim = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );

    // ── Float ──
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    _floatAnim = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // ── Rotate ──
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
    _rotateAnim = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(_rotateController);

    // ── Wave ──
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _waveAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _waveController, curve: Curves.easeInOut),
    );

    // ── Glow ──
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _glowAnim = Tween<double>(begin: 4, end: 18).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // ── Counters ──
    _counter1 = IntTween(begin: 0, end: 24).animate(
      CurvedAnimation(parent: _card1Controller, curve: Curves.easeOut),
    );
    _counter2 = IntTween(begin: 0, end: 12).animate(
      CurvedAnimation(parent: _card2Controller, curve: Curves.easeOut),
    );
    _counter3 = IntTween(begin: 0, end: 8).animate(
      CurvedAnimation(parent: _card3Controller, curve: Curves.easeOut),
    );

    // ── Staggered start ──
    _startAnimations();
  }

  Future<void> _startAnimations() async {
    _headerController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _card1Controller.forward();
    await Future.delayed(const Duration(milliseconds: 180));
    _card2Controller.forward();
    await Future.delayed(const Duration(milliseconds: 180));
    _card3Controller.forward();
    await Future.delayed(const Duration(milliseconds: 180));
    _actionController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _headerController.dispose();
    _card1Controller.dispose();
    _card2Controller.dispose();
    _card3Controller.dispose();
    _actionController.dispose();
    _pulseController.dispose();
    _shimmerController.dispose();
    _floatController.dispose();
    _rotateController.dispose();
    _waveController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF8F5),
      body: Stack(
        children: [
          // ── Animated background circles ──
          _buildBackgroundOrbs(),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeController,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ── Header ──
                    _buildHeader(),

                    const SizedBox(height: 30),

                    // ── Stats Cards ──
                    _animatedCard(
                      fadeAnim: _card1Fade,
                      slideAnim: _card1Slide,
                      counter: _counter1,
                      title: 'Today Patients',
                      icon: Icons.people_alt_rounded,
                      gradientColors: [
                        const Color(0xFF00897B),
                        const Color(0xFF4DB6AC),
                      ],
                    ),

                    const SizedBox(height: 16),

                    _animatedCard(
                      fadeAnim: _card2Fade,
                      slideAnim: _card2Slide,
                      counter: _counter2,
                      title: 'Appointments',
                      icon: Icons.calendar_month_rounded,
                      gradientColors: [
                        const Color(0xFF00796B),
                        const Color(0xFF26A69A),
                      ],
                    ),

                    const SizedBox(height: 16),

                    _animatedCard(
                      fadeAnim: _card3Fade,
                      slideAnim: _card3Slide,
                      counter: _counter3,
                      title: 'Reports Pending',
                      icon: Icons.description_rounded,
                      gradientColors: [
                        const Color(0xFF00695C),
                        const Color(0xFF00BFA5),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ── Quick Actions ──
                    FadeTransition(
                      opacity: _actionFade,
                      child: SlideTransition(
                        position: _actionSlide,
                        child: const Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00695C),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    FadeTransition(
                      opacity: _actionFade,
                      child: SlideTransition(
                        position: _actionSlide,
                        child: Row(
                          children: [
                            Expanded(
                              child: _actionButton(
                                icon: Icons.people_rounded,
                                title: 'Patients',
                                color: const Color(0xFF00897B),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _actionButton(
                                icon: Icons.video_call_rounded,
                                title: 'Consult',
                                color: const Color(0xFF26A69A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // BACKGROUND ORBS
  // ─────────────────────────────────────────────
  Widget _buildBackgroundOrbs() {
    return AnimatedBuilder(
      animation: Listenable.merge([_floatAnim, _rotateAnim]),
      builder: (context, _) {
        return Stack(
          children: [
            // Top right orb
            Positioned(
              top: -60 + _floatAnim.value,
              right: -40,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.teal.withOpacity(0.07),
                ),
              ),
            ),
            // Bottom left orb
            Positioned(
              bottom: 100 - _floatAnim.value,
              left: -60,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.teal.withOpacity(0.05),
                ),
              ),
            ),
            // Small rotating circle
            Positioned(
              top: 120,
              right: 30,
              child: Transform.rotate(
                angle: _rotateAnim.value,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.teal.withOpacity(0.15),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            // Tiny dot
            Positioned(
              top: 200,
              left: 20,
              child: Transform.translate(
                offset: Offset(0, _floatAnim.value * 0.5),
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.teal.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────────────
  Widget _buildHeader() {
    return FadeTransition(
      opacity: _headerFade,
      child: SlideTransition(
        position: _headerSlide,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.teal.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Pulsing + glowing icon
              AnimatedBuilder(
                animation: Listenable.merge([_pulseAnim, _glowAnim]),
                builder: (context, child) => Transform.scale(
                  scale: _pulseAnim.value,
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.4),
                          blurRadius: _glowAnim.value,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.medical_services_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Doctor Dashboard',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00695C),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Animated wave dots
                    AnimatedBuilder(
                      animation: _waveAnim,
                      builder: (context, _) {
                        return Row(
                          children: [
                            const Text(
                              'Manage your patients',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 6),
                            ...List.generate(3, (i) {
                              final delay = i * 0.33;
                              final offset = math.sin(
                                (_waveAnim.value * 2 * math.pi) +
                                    (delay * 2 * math.pi),
                              );
                              return Transform.translate(
                                offset: Offset(0, -offset * 3),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 3),
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.teal.withOpacity(0.5),
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Notification bell with pulse ring
              AnimatedBuilder(
                animation: _pulseAnim,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      // Pulse ring
                      Transform.scale(
                        scale: _pulseAnim.value,
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.teal.withOpacity(0.08),
                          ),
                        ),
                      ),
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.teal.withOpacity(0.1),
                        ),
                        child: const Icon(
                          Icons.notifications_rounded,
                          color: Color(0xFF00897B),
                          size: 20,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // ANIMATED CARD
  // ─────────────────────────────────────────────
  Widget _animatedCard({
    required Animation<double> fadeAnim,
    required Animation<Offset> slideAnim,
    required Animation<int> counter,
    required String title,
    required IconData icon,
    required List<Color> gradientColors,
  }) {
    return FadeTransition(
      opacity: fadeAnim,
      child: SlideTransition(
        position: slideAnim,
        child: AnimatedBuilder(
          animation: Listenable.merge([_shimmerAnim, _glowAnim]),
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: gradientColors[0].withOpacity(0.12),
                    blurRadius: _glowAnim.value + 5,
                    offset: const Offset(0, 6),
                  ),
                ],
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: [
                    (_shimmerAnim.value - 0.4).clamp(0.0, 1.0),
                    _shimmerAnim.value.clamp(0.0, 1.0),
                    (_shimmerAnim.value + 0.4).clamp(0.0, 1.0),
                  ],
                  colors: [
                    Colors.white,
                    Colors.teal.withOpacity(0.03),
                    Colors.white,
                  ],
                ),
              ),
              child: child,
            );
          },
          child: Row(
            children: [
              // Bouncing icon with gradient
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 900),
                curve: Curves.elasticOut,
                builder: (context, val, child) => Transform.scale(
                  scale: val,
                  child: child,
                ),
                child: AnimatedBuilder(
                  animation: _floatAnim,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, _floatAnim.value * 0.3),
                    child: child,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientColors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: gradientColors[0].withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 28),
                  ),
                ),
              ),

              const SizedBox(width: 18),

              // Counter + label
              Expanded(
                child: AnimatedBuilder(
                  animation: counter,
                  builder: (context, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${counter.value}',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: gradientColors[0],
                              ),
                            ),
                            const SizedBox(width: 4),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                'total',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Progress bar on right
              _buildMiniProgressBar(gradientColors),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // MINI PROGRESS BAR
  // ─────────────────────────────────────────────
  Widget _buildMiniProgressBar(List<Color> colors) {
    return AnimatedBuilder(
      animation: _waveAnim,
      builder: (context, _) {
        return SizedBox(
          width: 6,
          height: 70,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: List.generate(5, (i) {
              final isActive = i >= (5 - ((_waveAnim.value * 3).round() + 2));
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(bottom: 3),
                width: 6,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: isActive
                      ? colors[0].withOpacity(0.7)
                      : Colors.grey.withOpacity(0.15),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // ACTION BUTTON
  // ─────────────────────────────────────────────
  Widget _actionButton({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return _PressableButton(
      child: AnimatedBuilder(
        animation: _glowAnim,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 26),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.15),
                  blurRadius: _glowAnim.value,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: child,
          );
        },
        child: Column(
          children: [
            // Rotating icon on hover (always float)
            AnimatedBuilder(
              animation: _floatAnim,
              builder: (context, child) => Transform.translate(
                offset: Offset(0, _floatAnim.value * 0.4),
                child: child,
              ),
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 26),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PRESSABLE BUTTON
// ─────────────────────────────────────────────
class _PressableButton extends StatefulWidget {
  final Widget child;
  const _PressableButton({required this.child});

  @override
  State<_PressableButton> createState() => _PressableButtonState();
}

class _PressableButtonState extends State<_PressableButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) => _ctrl.reverse(),
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (context, child) => Transform.scale(
          scale: _scale.value,
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}