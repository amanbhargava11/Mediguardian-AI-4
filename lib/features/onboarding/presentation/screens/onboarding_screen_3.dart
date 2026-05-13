// lib/features/onboarding/presentation/screens/onboarding_screen_3.dart
import 'package:get/get.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../app/app_routes.dart'; // <-- AppRoutes इम्पोर्ट किया गया है

class OnboardingScreen3 extends StatefulWidget {
  const OnboardingScreen3({super.key});

  @override
  State<OnboardingScreen3> createState() => _OnboardingScreen3State();
}

class _OnboardingScreen3State extends State<OnboardingScreen3>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late AnimationController _staggerController;
  late AnimationController _btnController;
  late AnimationController _glowController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _btnScale;
  late Animation<double> _glowAnim;

  final List<Animation<double>> _cardAnims = [];

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_orbitController);

    _pulseAnim = Tween<double>(begin: 0.94, end: 1.06).animate(
        CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    _floatAnim = Tween<double>(begin: -8, end: 8).animate(
        CurvedAnimation(parent: _floatController, curve: Curves.easeInOut));

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: _btnController, curve: Curves.easeInOut));

    _glowAnim = Tween<double>(begin: 0.3, end: 0.7).animate(
        CurvedAnimation(parent: _glowController, curve: Curves.easeInOut));

    // Staggered card animations — 4 cards
    final intervals = [
      const Interval(0.0, 0.45, curve: Curves.easeOut),
      const Interval(0.15, 0.60, curve: Curves.easeOut),
      const Interval(0.30, 0.75, curve: Curves.easeOut),
      const Interval(0.45, 0.90, curve: Curves.easeOut),
    ];
    for (final interval in intervals) {
      _cardAnims.add(CurvedAnimation(
        parent: _staggerController,
        curve: interval,
      ));
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    _staggerController.dispose();
    _btnController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.06,
            left: -size.width * 0.25,
            child: _Orb(
                size: size.width * 0.70, color: const Color(0xFF00C9A7)),
          ),
          Positioned(
            bottom: size.height * 0.10,
            right: -size.width * 0.22,
            child: _Orb(
                size: size.width * 0.60, color: const Color(0xFF006B58)),
          ),
          Positioned(
            top: size.height * 0.38,
            right: -size.width * 0.30,
            child: _Orb(
                size: size.width * 0.50,
                color: const Color(0xFF38DEBB)),
          ),

          // ── Content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildTopBar(context),
                    const SizedBox(height: 36),
                    _buildHeroSection(size),
                    const SizedBox(height: 36),
                    _buildHeading(),
                    const SizedBox(height: 24),
                    _buildHealthCards(),
                    const SizedBox(height: 36),
                    _buildStatsRow(),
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
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF00C9A7),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Step 3 of 3',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF006B58),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HERO — Lifestyle Orbit Visual
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.68;

    return AnimatedBuilder(
      animation: Listenable.merge([_orbitAnim, _pulseAnim, _floatAnim, _glowAnim]),
      builder: (context, _) {
        return SizedBox(
          width: heroSize,
          height: heroSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Animated glow background
              Container(
                width: heroSize * 0.80,
                height: heroSize * 0.80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00C9A7).withOpacity(_glowAnim.value * 0.35),
                      Colors.transparent,
                    ],
                    radius: 0.85,
                  ),
                ),
              ),

              // Outer slow orbit ring
              Transform.rotate(
                angle: _orbitAnim.value,
                child: CustomPaint(
                  size: Size(heroSize, heroSize),
                  painter: _RingPainter(
                    color: const Color(0xFF00C9A7).withOpacity(0.20),
                    strokeWidth: 1.5,
                    dashed: false,
                  ),
                ),
              ),

              // Inner dashed counter-orbit
              Transform.rotate(
                angle: -_orbitAnim.value * 0.6,
                child: CustomPaint(
                  size: Size(heroSize * 0.72, heroSize * 0.72),
                  painter: _RingPainter(
                    color: const Color(0xFF006B58).withOpacity(0.15),
                    strokeWidth: 1.2,
                    dashed: true,
                  ),
                ),
              ),

              // Central pulsing wellness card
              Transform.scale(
                scale: _pulseAnim.value,
                child: _glassContainer(
                  width: heroSize * 0.44,
                  height: heroSize * 0.44,
                  borderRadius: heroSize * 0.22,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006B58), Color(0xFF38DEBB)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00C9A7).withOpacity(0.5),
                              blurRadius: 18,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.favorite_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '100%',
                        style: GoogleFonts.epilogue(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                      Text(
                        'Wellness',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF006B58).withOpacity(0.65),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Orbiting lifestyle icons
              ..._buildOrbitIcons(heroSize),

              // Outer orbit dots
              ..._buildOrbitDots(heroSize),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildOrbitIcons(double heroSize) {
    final items = [
      (Icons.water_drop_rounded, const Color(0xFF0EA5E9), 0.0),
      (Icons.restaurant_rounded, const Color(0xFFFF9F43), math.pi * 0.5),
      (Icons.self_improvement_rounded, const Color(0xFF8B5CF6), math.pi * 1.0),
      (Icons.medication_rounded, const Color(0xFFEF4444), math.pi * 1.5),
    ];

    return items.map((item) {
      final angle = _orbitAnim.value * 0.5 + item.$3;
      final radius = heroSize * 0.38;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;

      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: item.$2.withOpacity(0.15),
            border: Border.all(color: item.$2.withOpacity(0.4), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: item.$2.withOpacity(0.25),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(item.$1, color: item.$2, size: 20),
        ),
      );
    }).toList();
  }

  List<Widget> _buildOrbitDots(double heroSize) {
    return List.generate(8, (i) {
      final angle = -_orbitAnim.value * 0.3 + (i * math.pi / 4);
      final radius = heroSize * 0.50;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: i % 2 == 0 ? 5 : 3,
          height: i % 2 == 0 ? 5 : 3,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF00C9A7).withOpacity(i % 2 == 0 ? 0.5 : 0.25),
          ),
        ),
      );
    });
  }

  // ─────────────────────────────────────────────
  // HEADING
  // ─────────────────────────────────────────────
  Widget _buildHeading() {
    return Column(
      children: [
        Text(
          'Track Healthy\nLifestyle',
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
          'Monitor hydration, diet plans, yoga sessions,\nmedications & wellness activities — daily.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.60),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HEALTH CARDS — 2x2 Grid
  // ─────────────────────────────────────────────
  Widget _buildHealthCards() {
    final cards = [
      (Icons.water_drop_rounded, 'Hydration', '2.5L Today',
          const Color(0xFF0EA5E9), const Color(0xFF38BDF8)),
      (Icons.restaurant_rounded, 'Diet', '1,840 kcal',
          const Color(0xFFFF9F43), const Color(0xFFFFBE76)),
      (Icons.self_improvement_rounded, 'Yoga', '30 min',
          const Color(0xFF8B5CF6), const Color(0xFFB794F4)),
      (Icons.medication_rounded, 'Medicine', '3/3 Done',
          const Color(0xFF006B58), const Color(0xFF00C9A7)),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 1.1,
      children: cards.asMap().entries.map((entry) {
        final i = entry.key;
        final card = entry.value;
        final anim = _cardAnims[i];

        return AnimatedBuilder(
          animation: anim,
          builder: (context, _) {
            return Opacity(
              opacity: anim.value.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - anim.value)),
                child: _buildHealthCard(card),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildHealthCard(
      (IconData, String, String, Color, Color) card) {
    return _glassContainer(
      padding: const EdgeInsets.all(16),
      borderRadius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [card.$4, card.$5],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: card.$4.withOpacity(0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(card.$1, color: Colors.white, size: 22),
          ),
          const Spacer(),
          Text(
            card.$2,
            style: GoogleFonts.epilogue(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF006B58),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            card.$3,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: card.$4,
            ),
          ),
          const SizedBox(height: 6),
          // Mini progress bar
          Container(
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: card.$4.withOpacity(0.12),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: _getProgress(card.$2),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: LinearGradient(
                    colors: [card.$4, card.$5],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _getProgress(String label) {
    switch (label) {
      case 'Hydration':
        return 0.83;
      case 'Diet':
        return 0.72;
      case 'Yoga':
        return 0.60;
      case 'Medicine':
        return 1.0;
      default:
        return 0.5;
    }
  }

  // ─────────────────────────────────────────────
  // STATS ROW
  // ─────────────────────────────────────────────
  Widget _buildStatsRow() {
    final stats = [
      ('8,420', 'Steps Today'),
      ('7h 30m', 'Sleep'),
      ('72 bpm', 'Heart Rate'),
    ];

    return _glassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      borderRadius: 20,
      child: Row(
        children: stats.asMap().entries.map((entry) {
          final i = entry.key;
          final stat = entry.value;
          return Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        stat.$1,
                        style: GoogleFonts.epilogue(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stat.$2,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: const Color(0xFF006B58).withOpacity(0.55),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                if (i < stats.length - 1)
                  Container(
                    width: 1,
                    height: 36,
                    color: const Color(0xFF006B58).withOpacity(0.12),
                  ),
              ],
            ),
          );
        }).toList(),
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
        final isActive = i == 2;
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
                : const Color(0xFF00C9A7).withOpacity(0.3),
          ),
        );
      }),
    );
  }

  // ─────────────────────────────────────────────
  // CTA — Get Started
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
              // <-- सिर्फ यहाँ बदलाव किया गया है: एकदम सटीक AppRoutes.permissions का उपयोग
              Get.offAllNamed(AppRoutes.permissions);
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
                  'Get Started',
                  style: GoogleFonts.epilogue(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 10),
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
        border: Border.all(
            color: Colors.white.withOpacity(0.70), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.90),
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
// SHARED WIDGETS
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
      const dashCount = 24;
      const dashAngle = 2 * math.pi / dashCount;
      for (int i = 0; i < dashCount; i++) {
        if (i % 2 == 0) {
          canvas.drawArc(
            Rect.fromCircle(center: center, radius: radius),
            i * dashAngle,
            dashAngle * 0.55,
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