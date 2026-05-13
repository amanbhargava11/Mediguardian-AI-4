// lib/features/onboarding/presentation/screens/onboarding_screen_1.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboarding_screen_2.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late AnimationController _staggerController;
  late AnimationController _btnController;

  late Animation<double> _orbitAnim;
  late Animation<double> _innerOrbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _btnScale;

  final List<Animation<double>> _cardAnims = [];

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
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
        .animate(CurvedAnimation(
      parent: _orbitController,
      curve: Curves.linear,
    ));

    _innerOrbitAnim = Tween<double>(begin: 2 * math.pi, end: 0)
        .animate(CurvedAnimation(
      parent: _orbitController,
      curve: Curves.linear,
    ));

    _pulseAnim = Tween<double>(begin: 0.93, end: 1.07).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _floatAnim = Tween<double>(begin: -8.0, end: 8.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    // Staggered feature card animations
    final intervals = [
      const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
      const Interval(0.2, 0.7, curve: Curves.easeOutCubic),
      const Interval(0.4, 0.9, curve: Curves.easeOutCubic),
    ];
    for (final interval in intervals) {
      _cardAnims.add(
        CurvedAnimation(parent: _staggerController, curve: interval),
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

  // ─────────────────────────────────────────────
  static const _features = [
    (
      Icons.monitor_heart_rounded,
      'Smart Vitals Tracking',
      'Real-time health metrics monitored by AI',
      Color(0xFF006B58),
      Color(0xFF00C9A7),
    ),
    (
      Icons.document_scanner_rounded,
      'Report Analysis',
      'Upload & understand medical reports instantly',
      Color(0xFF0EA5E9),
      Color(0xFF38BDF8),
    ),
    (
      Icons.psychology_rounded,
      'Symptom Checker',
      'AI diagnosis support across 200+ conditions',
      Color(0xFF8B5CF6),
      Color(0xFFB794F4),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.07,
            right: -size.width * 0.2,
            child: _Orb(
              size: size.width * 0.72,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.1,
            left: -size.width * 0.25,
            child: _Orb(
              size: size.width * 0.65,
              color: const Color(0xFF006B58),
            ),
          ),

          // ── Main content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildTopBar(),
                  const SizedBox(height: 32),
                  _buildHeroSection(size),
                  const SizedBox(height: 36),
                  _buildTextSection(),
                  const SizedBox(height: 28),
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
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // TOP BAR
  // ─────────────────────────────────────────────
  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Logo pill
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.white,
                  size: 13,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'MediGuardian',
                style: GoogleFonts.epilogue(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF006B58),
                ),
              ),
            ],
          ),
        ),

        // Skip button
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen2()),
          ),
          child: _glassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              'Skip',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF006B58),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HERO SECTION
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.72;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _orbitAnim,
        _innerOrbitAnim,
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
              // Outer solid ring
              Transform.rotate(
                angle: _orbitAnim.value,
                child: CustomPaint(
                  size: Size(heroSize, heroSize),
                  painter: _RingPainter(
                    color: const Color(0xFF00C9A7).withOpacity(0.22),
                    strokeWidth: 1.5,
                    dashed: false,
                  ),
                ),
              ),

              // Middle dashed ring (counter-clockwise)
              Transform.rotate(
                angle: _innerOrbitAnim.value,
                child: CustomPaint(
                  size: Size(heroSize * 0.76, heroSize * 0.76),
                  painter: _RingPainter(
                    color: const Color(0xFF006B58).withOpacity(0.16),
                    strokeWidth: 1.2,
                    dashed: true,
                  ),
                ),
              ),

              // Floating outer badge — SCANNING
              Transform.translate(
                offset: Offset(
                  math.cos(_orbitAnim.value) * heroSize * 0.47,
                  math.sin(_orbitAnim.value) * heroSize * 0.47,
                ),
                child: _glassContainer(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _PulsingDot(color: Color(0xFF00C9A7)),
                      const SizedBox(width: 5),
                      Text(
                        'SCANNING',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Floating outer badge — SECURE
              Transform.translate(
                offset: Offset(
                  math.cos(_orbitAnim.value + math.pi) * heroSize * 0.47,
                  math.sin(_orbitAnim.value + math.pi) * heroSize * 0.47,
                ),
                child: _glassContainer(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_rounded,
                          color: Color(0xFF006B58), size: 11),
                      const SizedBox(width: 4),
                      Text(
                        '100% SECURE',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Floating badge — AI ACTIVE (top-right)
              Transform.translate(
                offset: Offset(
                  math.cos(_orbitAnim.value + math.pi * 0.5) * heroSize * 0.47,
                  math.sin(_orbitAnim.value + math.pi * 0.5) * heroSize * 0.47,
                ),
                child: _glassContainer(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.bolt_rounded,
                          color: Color(0xFF00C9A7), size: 11),
                      const SizedBox(width: 4),
                      Text(
                        'AI ACTIVE',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Central pulsing glass card
              Transform.scale(
                scale: _pulseAnim.value,
                child: Transform.translate(
                  offset: Offset(0, _floatAnim.value * 0.4),
                  child: _glassContainer(
                    width: heroSize * 0.46,
                    height: heroSize * 0.46,
                    borderRadius: heroSize,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF00C9A7).withOpacity(0.5),
                                blurRadius: 22,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.health_and_safety_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'MediAI',
                          style: GoogleFonts.epilogue(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF006B58),
                          ),
                        ),
                        Text(
                          'Guardian',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color:
                                const Color(0xFF006B58).withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // TEXT SECTION
  // ─────────────────────────────────────────────
  Widget _buildTextSection() {
    return Column(
      children: [
        Text(
          'Your AI Health\nAssistant',
          textAlign: TextAlign.center,
          style: GoogleFonts.epilogue(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Smart AI-powered healthcare support for\ntracking wellness, symptoms, reports\nand lifestyle.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.62),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // FEATURE CARDS
  // ─────────────────────────────────────────────
  Widget _buildFeatureCards() {
    return Column(
      children: _features.asMap().entries.map((entry) {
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
      }).toList(),
    );
  }

  Widget _buildFeatureCard(
      (IconData, String, String, Color, Color) item) {
    return _glassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Icon container
          Container(
            width: 50,
            height: 50,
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

          // Text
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
                    color: const Color(0xFF006B58).withOpacity(0.58),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          // Arrow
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
        final isActive = i == 0;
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
            color: isActive
                ? null
                : const Color(0xFF00C9A7).withOpacity(0.28),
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
                    child: const OnboardingScreen2(),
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
                  color: const Color(0xFF00C9A7).withOpacity(0.42),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Get Started',
                  style: GoogleFonts.epilogue(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 20,
                ),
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
    EdgeInsetsGeometry padding = EdgeInsets.zero,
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
        border: Border.all(
          color: Colors.white.withOpacity(0.7),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            offset: const Offset(-4, -4),
            blurRadius: 10,
          ),
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.07),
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
// HELPERS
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
        color: color.withOpacity(0.07),
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  final Color color;
  const _PulsingDot({required this.color});

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(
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
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color.withOpacity(_anim.value),
          boxShadow: [
            BoxShadow(
              color: widget.color.withOpacity(_anim.value * 0.6),
              blurRadius: 6,
              spreadRadius: 1,
            ),
          ],
        ),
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
            dashAngle * 0.58,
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