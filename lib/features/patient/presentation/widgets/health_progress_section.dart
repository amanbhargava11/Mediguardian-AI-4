// lib/features/patient/presentation/widgets/health_progress_section.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/patient_controller.dart';

class HealthProgressSection extends StatefulWidget {
  const HealthProgressSection({super.key});

  @override
  State<HealthProgressSection> createState() =>
      _HealthProgressSectionState();
}

class _HealthProgressSectionState extends State<HealthProgressSection>
    with TickerProviderStateMixin {
  late AnimationController _heartController;
  late AnimationController _pulseController;
  late AnimationController _orbitController;
  late AnimationController _waveController;
  late AnimationController _fillController;

  late Animation<double> _heartbeat;
  late Animation<double> _pulseRing;
  late Animation<double> _orbitAnim;
  late Animation<double> _waveAnim;
  late Animation<double> _fillAnim;

  @override
  void initState() {
    super.initState();

    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _fillController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _heartbeat = Tween<double>(begin: 0.88, end: 1.12).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.easeInOut),
    );

    _pulseRing = Tween<double>(begin: 0.7, end: 1.5).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _waveAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _waveController, curve: Curves.linear),
    );

    _fillAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fillController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    _pulseController.dispose();
    _orbitController.dispose();
    _waveController.dispose();
    _fillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();

    return Row(
      children: [
        // ── Heart Rate Card ──
        Expanded(child: _buildHeartCard()),
        const SizedBox(width: 16),
        // ── Water Intake Card ──
        Expanded(child: _buildWaterCard(controller)),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HEART RATE CARD
  // ─────────────────────────────────────────────
  Widget _buildHeartCard() {
    return _glassContainer(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          // Heart visual with pulse rings
          SizedBox(
            width: 90,
            height: 90,
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _heartbeat,
                _pulseRing,
                _orbitAnim,
              ]),
              builder: (context, _) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outermost pulse ring (fades)
                    Transform.scale(
                      scale: _pulseRing.value,
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF6B6B).withOpacity(
                            (1 - (_pulseRing.value - 0.7) / 0.8)
                                .clamp(0.0, 0.15),
                          ),
                        ),
                      ),
                    ),

                    // Orbit ring
                    Transform.rotate(
                      angle: _orbitAnim.value,
                      child: CustomPaint(
                        size: const Size(78, 78),
                        painter: _DashedRingPainter(
                          color: const Color(0xFFFF6B6B).withOpacity(0.2),
                          strokeWidth: 1.2,
                          dashCount: 16,
                        ),
                      ),
                    ),

                    // 3D Heart circle
                    Transform.scale(
                      scale: _heartbeat.value,
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFFCC2222), Color(0xFFFF6B6B)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF6B6B).withOpacity(0.5),
                              blurRadius: 18,
                              spreadRadius: 2,
                              offset: const Offset(0, 6),
                            ),
                            const BoxShadow(
                              color: Colors.white30,
                              blurRadius: 8,
                              offset: Offset(-4, -4),
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // 3D top highlight
                            Positioned(
                              top: 6,
                              left: 9,
                              child: Container(
                                width: 16,
                                height: 8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white.withOpacity(0.25),
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.favorite_rounded,
                              color: Colors.white,
                              size: 26,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ECG dot orbiting
                    Transform.translate(
                      offset: Offset(
                        math.cos(_orbitAnim.value) * 38,
                        math.sin(_orbitAnim.value) * 38,
                      ),
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF6B6B).withOpacity(0.8),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF6B6B).withOpacity(0.6),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 14),

          Text(
            'Heart Rate',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF006B58).withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 6),

          // BPM value
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '76',
                  style: GoogleFonts.epilogue(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFFF6B6B),
                    height: 1,
                  ),
                ),
                TextSpan(
                  text: ' BPM',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFFF6B6B).withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Mini ECG line
          AnimatedBuilder(
            animation: _waveAnim,
            builder: (context, _) {
              return CustomPaint(
                size: const Size(double.infinity, 24),
                painter: _EcgPainter(phase: _waveAnim.value),
              );
            },
          ),

          const SizedBox(height: 6),

          // Status chip
          _glassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF10B981),
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  'Normal',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF10B981),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // WATER INTAKE CARD
  // ─────────────────────────────────────────────
  Widget _buildWaterCard(PatientController controller) {
    return _glassContainer(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          // Water drop 3D visual
          SizedBox(
            width: 90,
            height: 90,
            child: AnimatedBuilder(
              animation: Listenable.merge([_orbitAnim, _waveAnim]),
              builder: (context, _) {
                return Obx(() {
                  final progress = controller.waterProgress.value;

                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      // Orbit ring
                      Transform.rotate(
                        angle: -_orbitAnim.value * 0.6,
                        child: CustomPaint(
                          size: const Size(78, 78),
                          painter: _DashedRingPainter(
                            color: const Color(0xFF0EA5E9).withOpacity(0.2),
                            strokeWidth: 1.2,
                            dashCount: 14,
                          ),
                        ),
                      ),

                      // Water drop with fill
                      ClipOval(
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFEFF9FF),
                          ),
                          child: Stack(
                            children: [
                              // Water fill (animated)
                              AnimatedBuilder(
                                animation: _fillAnim,
                                builder: (context, _) {
                                  return Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      height: 54 * progress * _fillAnim.value,
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Color(0xFF38BDF8),
                                            Color(0xFF0EA5E9),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                              // Wave overlay
                              Positioned(
                                bottom: 54 * progress * _fillAnim.value - 8,
                                left: 0,
                                right: 0,
                                child: CustomPaint(
                                  size: const Size(54, 12),
                                  painter: _WavePainter(
                                    phase: _waveAnim.value,
                                    color: const Color(0xFF38BDF8)
                                        .withOpacity(0.6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // 3D glow ring
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0EA5E9).withOpacity(0.4),
                              blurRadius: 16,
                              spreadRadius: 1,
                              offset: const Offset(0, 5),
                            ),
                            const BoxShadow(
                              color: Colors.white30,
                              blurRadius: 6,
                              offset: Offset(-3, -3),
                            ),
                          ],
                          border: Border.all(
                            color: const Color(0xFF38BDF8).withOpacity(0.5),
                            width: 2,
                          ),
                        ),
                      ),

                      // Drop icon overlay
                      Icon(
                        Icons.water_drop_rounded,
                        color: Colors.white.withOpacity(0.7),
                        size: 22,
                      ),

                      // Orbiting bubble
                      Transform.translate(
                        offset: Offset(
                          math.cos(_orbitAnim.value) * 38,
                          math.sin(_orbitAnim.value) * 38,
                        ),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF0EA5E9).withOpacity(0.7),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0EA5E9).withOpacity(0.5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                });
              },
            ),
          ),

          const SizedBox(height: 14),

          Text(
            'Water Intake',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF006B58).withOpacity(0.6),
            ),
          ),

          const SizedBox(height: 6),

          // Percentage value
          Obx(() {
            final pct = (controller.waterProgress.value * 100).toInt();
            return RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$pct',
                    style: GoogleFonts.epilogue(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF0EA5E9),
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: '%',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0EA5E9).withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 10),

          // Segmented progress bar
          Obx(() {
            final progress = controller.waterProgress.value;
            return Row(
              children: List.generate(5, (i) {
                final filled = (i / 5) < progress;
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 6,
                    margin: EdgeInsets.only(right: i < 4 ? 4 : 0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      gradient: filled
                          ? const LinearGradient(
                              colors: [
                                Color(0xFF0EA5E9),
                                Color(0xFF38BDF8),
                              ],
                            )
                          : null,
                      color: filled
                          ? null
                          : const Color(0xFF0EA5E9).withOpacity(0.12),
                      boxShadow: filled
                          ? [
                              BoxShadow(
                                color: const Color(0xFF0EA5E9).withOpacity(0.35),
                                blurRadius: 4,
                              ),
                            ]
                          : null,
                    ),
                  ),
                );
              }),
            );
          }),

          const SizedBox(height: 8),

          // ML label
          Obx(() {
            final ml = (controller.waterProgress.value * 2500).toInt();
            return Text(
              '$ml / 2500 ml',
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF0EA5E9).withOpacity(0.6),
              ),
            );
          }),

          const SizedBox(height: 6),

          // Status chip
          _glassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.water_drop_rounded,
                    color: Color(0xFF0EA5E9), size: 10),
                const SizedBox(width: 4),
                Text(
                  'On Track',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0EA5E9),
                  ),
                ),
              ],
            ),
          ),
        ],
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
    double borderRadius = 22,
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
// ECG LINE PAINTER
// ─────────────────────────────────────────────
class _EcgPainter extends CustomPainter {
  final double phase;
  const _EcgPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF6B6B).withOpacity(0.7)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final w = size.width;
    final h = size.height;
    final mid = h / 2;

    path.moveTo(0, mid);

    for (double x = 0; x <= w; x++) {
      final t = (x / w + phase / (2 * math.pi)) % 1.0;
      double y = mid;

      if (t < 0.1) {
        y = mid;
      } else if (t < 0.15) {
        y = mid - h * 0.3 * math.sin((t - 0.1) / 0.05 * math.pi);
      } else if (t < 0.2) {
        y = mid + h * 0.5 * math.sin((t - 0.15) / 0.05 * math.pi);
      } else if (t < 0.25) {
        y = mid - h * 0.15 * math.sin((t - 0.2) / 0.05 * math.pi);
      } else {
        y = mid;
      }

      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_EcgPainter old) => old.phase != phase;
}

// ─────────────────────────────────────────────
// WAVE PAINTER
// ─────────────────────────────────────────────
class _WavePainter extends CustomPainter {
  final double phase;
  final Color color;
  const _WavePainter({required this.phase, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x++) {
      final y = math.sin((x / size.width * 2 * math.pi) + phase) *
              size.height *
              0.4 +
          size.height * 0.5;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.phase != phase;
}

// ─────────────────────────────────────────────
// DASHED RING PAINTER
// ─────────────────────────────────────────────
class _DashedRingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final int dashCount;

  const _DashedRingPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final dashAngle = 2 * math.pi / dashCount;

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
  }

  @override
  bool shouldRepaint(_DashedRingPainter old) => false;
}