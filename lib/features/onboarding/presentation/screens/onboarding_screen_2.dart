// lib/features/onboarding/presentation/screens/onboarding_screen_2.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboarding_screen_3.dart';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late AnimationController _staggerController;
  late AnimationController _btnController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _btnScale;

  final List<Animation<double>> _cardAnims = [];

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_orbitController);

    _pulseAnim = Tween<double>(begin: 0.92, end: 1.08)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    _floatAnim = Tween<double>(begin: -8, end: 8)
        .animate(CurvedAnimation(parent: _floatController, curve: Curves.easeInOut));

    _btnScale = Tween<double>(begin: 1.0, end: 0.95)
        .animate(CurvedAnimation(parent: _btnController, curve: Curves.easeInOut));

    // Staggered card animations
    final intervals = [
      const Interval(0.0, 0.5),
      const Interval(0.2, 0.7),
      const Interval(0.4, 0.9),
    ];
    for (final interval in intervals) {
      _cardAnims.add(
        CurvedAnimation(
          parent: _staggerController,
          curve: interval,
        ),
      );
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    _staggerController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.08,
            right: -size.width * 0.2,
            child: _Orb(size: size.width * 0.72, color: const Color(0xFF00C9A7)),
          ),
          Positioned(
            bottom: size.height * 0.12,
            left: -size.width * 0.25,
            child: _Orb(size: size.width * 0.65, color: const Color(0xFF006B58)),
          ),

          // ── Main content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildTopBar(context),
                    const SizedBox(height: 32),
                    _buildHeroSection(size),
                    const SizedBox(height: 36),
                    _buildFeatureCards(),
                    const SizedBox(height: 36),
                    _buildProgressDots(),
                    const SizedBox(height: 28),
                    _buildCTAButton(context),
                    const SizedBox(height: 32),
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
  // TOP BAR
  // ─────────────────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: _glassContainer(
            padding: const EdgeInsets.all(10),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Color(0xFF006B58), size: 18),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen3()),
          ),
          child: Text(
            'Skip',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF006B58),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HERO SECTION — Doctor Network Visualization
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.72;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _orbitAnim,
        _pulseAnim,
        _floatAnim,
      ]),
      builder: (context, _) {
        return SizedBox(
          width: heroSize,
          height: heroSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring (slow orbit)
              Transform.rotate(
                angle: _orbitAnim.value,
                child: CustomPaint(
                  size: Size(heroSize, heroSize),
                  painter: _RingPainter(
                    color: const Color(0xFF00C9A7).withOpacity(0.25),
                    strokeWidth: 1.5,
                    dashed: false,
                  ),
                ),
              ),

              // Middle dashed ring (counter-orbit)
              Transform.rotate(
                angle: -_orbitAnim.value * 0.7,
                child: CustomPaint(
                  size: Size(heroSize * 0.76, heroSize * 0.76),
                  painter: _RingPainter(
                    color: const Color(0xFF006B58).withOpacity(0.18),
                    strokeWidth: 1.2,
                    dashed: true,
                  ),
                ),
              ),

              // Central pulsing glass card
              Transform.scale(
                scale: _pulseAnim.value,
                child: _glassContainer(
                  width: heroSize * 0.46,
                  height: heroSize * 0.46,
                  borderRadius: heroSize * 0.23,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00C9A7).withOpacity(0.45),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.people_alt_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '500+',
                        style: GoogleFonts.epilogue(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                      Text(
                        'Doctors',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF006B58).withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Orbiting specialty badges
              ..._buildOrbitingBadges(heroSize),

              // Floating connection lines (decorative dots on orbit)
              ..._buildOrbitDots(heroSize),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildOrbitingBadges(double heroSize) {
    final badges = [
      (Icons.favorite_rounded, 'Cardio', const Color(0xFFFF6B6B), 0.0),
      (Icons.psychology_rounded, 'Neuro', const Color(0xFF8B5CF6), math.pi * 0.67),
      (Icons.child_care_rounded, 'Peds', const Color(0xFFFF9F43), math.pi * 1.33),
    ];

    return badges.map((badge) {
      final angle = _orbitAnim.value * 0.6 + badge.$4;
      final radius = heroSize * 0.38;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;

      return Transform.translate(
        offset: Offset(dx, dy),
        child: _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(badge.$1, color: badge.$3, size: 13),
              const SizedBox(width: 4),
              Text(
                badge.$2,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF006B58),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildOrbitDots(double heroSize) {
    return List.generate(6, (i) {
      final angle = _orbitAnim.value + (i * math.pi / 3);
      final radius = heroSize * 0.50;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 5,
          height: 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF00C9A7).withOpacity(0.5),
          ),
        ),
      );
    });
  }

  // ─────────────────────────────────────────────
  // FEATURE CARDS
  // ─────────────────────────────────────────────
  Widget _buildFeatureCards() {
    // Title
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Heading
        Text(
          'Connect with\nReal Doctors',
          style: GoogleFonts.epilogue(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Verified specialists available 24/7 via\nchat, audio or video consultation.',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.65),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),

        // Feature cards
        ..._featureItems.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final anim = _cardAnims[i];
          return AnimatedBuilder(
            animation: anim,
            builder: (context, _) {
              return Opacity(
                opacity: anim.value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(30 * (1 - anim.value), 0),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _buildFeatureCard(item),
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }

  static const _featureItems = [
    (Icons.verified_rounded, 'Verified Specialists',
        'Board-certified doctors across 30+ specialities',
        Color(0xFF006B58), Color(0xFF00C9A7)),
    (Icons.video_call_rounded, 'Instant Video Consult',
        'Face-to-face consultation from your home',
        Color(0xFF8B5CF6), Color(0xFFB794F4)),
    (Icons.chat_bubble_rounded, 'Secure Messaging',
        'End-to-end encrypted chats with your doctor',
        Color(0xFF0EA5E9), Color(0xFF38BDF8)),
  ];

  Widget _buildFeatureCard(
      (IconData, String, String, Color, Color) item) {
    return _glassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [item.$4, item.$5],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: item.$4.withOpacity(0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(item.$1, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.$2,
                  style: GoogleFonts.epilogue(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.$3,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: const Color(0xFF00C9A7).withOpacity(0.6),
            size: 20,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // PROGRESS DOTS
  // ─────────────────────────────────────────────
  Widget _buildProgressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final isActive = i == 1;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 28 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: isActive
                ? const LinearGradient(
                    colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                  )
                : null,
            color: isActive ? null : const Color(0xFF00C9A7).withOpacity(0.3),
          ),
        );
      }),
    );
  }

  // ─────────────────────────────────────────────
  // CTA BUTTON
  // ─────────────────────────────────────────────
  Widget _buildCTAButton(BuildContext context) {
    return AnimatedBuilder(
      animation: _btnScale,
      builder: (context, _) => Transform.scale(
        scale: _btnScale.value,
        child: GestureDetector(
          onTapDown: (_) => _btnController.forward(),
          onTapUp: (_) async {
            await _btnController.reverse();
            if (context.mounted) {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, anim, __) => FadeTransition(
                    opacity: anim,
                    child: const OnboardingScreen3(),
                  ),
                  transitionDuration: const Duration(milliseconds: 400),
                ),
              );
            }
          },
          onTapCancel: () => _btnController.reverse(),
          child: Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C9A7).withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Next',
                  style: GoogleFonts.epilogue(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // GLASS HELPER
  // ─────────────────────────────────────────────
  Widget _glassContainer({
    Widget? child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(0),
    double? width,
    double? height,
    double borderRadius = 20,
  }) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.55),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            offset: const Offset(-4, -4),
            blurRadius: 10,
          ),
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.08),
            offset: const Offset(4, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE PAINTERS
// ─────────────────────────────────────────────
class _Orb extends StatelessWidget {
  final double size;
  final Color color;
  const _Orb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.08),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final bool dashed;

  const _RingPainter({
    required this.color,
    required this.strokeWidth,
    this.dashed = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    if (dashed) {
      const dashCount = 20;
      const dashAngle = 2 * math.pi / dashCount;
      for (int i = 0; i < dashCount; i++) {
        if (i % 2 == 0) {
          canvas.drawArc(
            Rect.fromCircle(center: center, radius: radius),
            i * dashAngle,
            dashAngle * 0.6,
            false,
            paint,
          );
        }
      }
    } else {
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.color != color || old.dashed != dashed;
}