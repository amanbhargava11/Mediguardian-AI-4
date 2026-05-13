// lib/features/health_timeline/presentation/screens/health_timeline_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/patient_controller.dart';

class HealthTimelineScreen extends StatefulWidget {
  const HealthTimelineScreen({super.key});

  @override
  State<HealthTimelineScreen> createState() => _HealthTimelineScreenState();
}

class _HealthTimelineScreenState extends State<HealthTimelineScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _staggerController;
  late AnimationController _lineController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _lineProgress;

  final List<Animation<double>> _cardAnims = [];
  final _selectedFilter = 0.obs;

  static const _filters = ['All', 'Activity', 'Medication', 'Vitals'];

  @override
  void initState() {
    super.initState();
    Get.put(PatientController());

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _lineProgress = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _lineController,
        curve: Curves.easeOutCubic,
      ),
    );

    for (int i = 0; i < 8; i++) {
      _cardAnims.add(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            i * 0.07,
            (i * 0.07 + 0.5).clamp(0.0, 1.0),
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _staggerController.dispose();
    _lineController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  IconData _getIcon(String type) {
    switch (type) {
      case 'favorite':
      case 'heart':
        return Icons.favorite_rounded;
      case 'medication':
        return Icons.medication_rounded;
      case 'water':
        return Icons.water_drop_rounded;
      case 'sleep':
        return Icons.bedtime_rounded;
      case 'steps':
        return Icons.directions_walk_rounded;
      case 'yoga':
        return Icons.self_improvement_rounded;
      case 'report':
        return Icons.description_rounded;
      default:
        return Icons.monitor_heart_rounded;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'favorite':
      case 'heart':
        return const Color(0xFFFF6B6B);
      case 'medication':
        return const Color(0xFF8B5CF6);
      case 'water':
        return const Color(0xFF0EA5E9);
      case 'sleep':
        return const Color(0xFF6366F1);
      case 'steps':
        return const Color(0xFF10B981);
      case 'yoga':
        return const Color(0xFFFF9F43);
      case 'report':
        return const Color(0xFF006B58);
      default:
        return const Color(0xFF00C9A7);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.find<PatientController>();
    final timeline = controller.timeline;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.06,
            right: -size.width * 0.22,
            child: _Orb(
              size: size.width * 0.68,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.1,
            left: -size.width * 0.26,
            child: _Orb(
              size: size.width * 0.6,
              color: const Color(0xFF006B58),
            ),
          ),

          // ── Content ──
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildTopBar(),
                      const SizedBox(height: 22),
                      _buildHeroCard(size),
                      const SizedBox(height: 22),
                      _buildFilterBar(),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),

                // ── Timeline list ──
                Expanded(
                  child: _buildTimelineList(timeline),
                ),
              ],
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
        GestureDetector(
          onTap: () => Get.back(),
          child: _glassContainer(
            padding: const EdgeInsets.all(10),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF006B58),
              size: 18,
            ),
          ),
        ),
        Text(
          'Health Timeline',
          style: GoogleFonts.epilogue(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
          ),
        ),
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calendar_today_rounded,
                  color: Color(0xFF006B58), size: 14),
              const SizedBox(width: 5),
              Text(
                'Today',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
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
  // HERO CARD — Timeline stats
  // ─────────────────────────────────────────────
  Widget _buildHeroCard(Size size) {
    return AnimatedBuilder(
      animation: Listenable.merge([_orbitAnim, _pulseAnim]),
      builder: (context, _) {
        return _glassContainer(
          padding: const EdgeInsets.all(20),
          borderRadius: 26,
          child: Row(
            children: [
              // Timeline visual
              SizedBox(
                width: 76,
                height: 76,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Orbit ring
                    Transform.rotate(
                      angle: _orbitAnim.value,
                      child: CustomPaint(
                        size: const Size(76, 76),
                        painter: _DashedRingPainter(
                          color: const Color(0xFF00C9A7).withOpacity(0.22),
                          strokeWidth: 1.2,
                          dashCount: 16,
                        ),
                      ),
                    ),

                    // Central 3D icon
                    Transform.scale(
                      scale: _pulseAnim.value,
                      child: Container(
                        width: 48,
                        height: 48,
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
                              blurRadius: 16,
                              offset: const Offset(0, 5),
                            ),
                            const BoxShadow(
                              color: Colors.white24,
                              blurRadius: 6,
                              offset: Offset(-3, -3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.timeline_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 18),

              // Stats
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '8',
                          style: GoogleFonts.epilogue(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF006B58),
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Activities',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF006B58).withOpacity(0.6),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tracked today',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF006B58).withOpacity(0.55),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Mini timeline dots
                    Row(
                      children: List.generate(5, (i) {
                        final isActive = i < 3;
                        return Container(
                          margin: EdgeInsets.only(
                            right: i < 4 ? 6 : 0,
                          ),
                          width: isActive ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: isActive
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF006B58),
                                      Color(0xFF00C9A7),
                                    ],
                                  )
                                : null,
                            color: isActive
                                ? null
                                : const Color(0xFF006B58).withOpacity(0.15),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // FILTER BAR
  // ─────────────────────────────────────────────
  Widget _buildFilterBar() {
    return Obx(() => Row(
          children: _filters.asMap().entries.map((entry) {
            final i = entry.key;
            final filter = entry.value;
            final isActive = _selectedFilter.value == i;

            return Expanded(
              child: GestureDetector(
                onTap: () => _selectedFilter.value = i,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.only(right: i < _filters.length - 1 ? 8 : 0),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: isActive
                        ? const LinearGradient(
                            colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                          )
                        : null,
                    color: isActive
                        ? null
                        : Colors.white.withOpacity(0.55),
                    border: Border.all(
                      color: isActive
                          ? Colors.transparent
                          : Colors.white.withOpacity(0.7),
                      width: 1.2,
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: const Color(0xFF00C9A7).withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.9),
                              offset: const Offset(-2, -2),
                              blurRadius: 6,
                            ),
                            BoxShadow(
                              color: const Color(0xFF006B58).withOpacity(0.06),
                              offset: const Offset(2, 2),
                              blurRadius: 6,
                            ),
                          ],
                  ),
                  child: Text(
                    filter,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? Colors.white
                          : const Color(0xFF006B58).withOpacity(0.55),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ));
  }

  // ─────────────────────────────────────────────
  // TIMELINE LIST
  // ─────────────────────────────────────────────
  Widget _buildTimelineList(List<dynamic> timeline) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      physics: const BouncingScrollPhysics(),
      itemCount: timeline.length,
      itemBuilder: (context, i) {
        final item = timeline[i];
        final anim = i < _cardAnims.length ? _cardAnims[i] : null;

        Widget card = Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: _buildTimelineCard(item, i, timeline.length),
        );

        if (anim == null) return card;

        return AnimatedBuilder(
          animation: anim,
          builder: (_, __) => Opacity(
            opacity: anim.value.clamp(0.0, 1.0),
            child: Transform.translate(
              offset: Offset(30 * (1 - anim.value), 0),
              child: card,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTimelineCard(dynamic item, int index, int total) {
    final type = item['icon'] as String;
    final color = _getColor(type);
    final isLast = index == total - 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline connector
        SizedBox(
          width: 58,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Icon circle
              AnimatedBuilder(
                animation: _pulseAnim,
                builder: (context, _) {
                  return Transform.scale(
                    scale: _pulseAnim.value,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [color, _getLighterColor(color)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                          const BoxShadow(
                            color: Colors.white30,
                            blurRadius: 6,
                            offset: Offset(-3, -3),
                          ),
                        ],
                      ),
                      child: Icon(
                        _getIcon(type),
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  );
                },
              ),

              // Connector line
              if (!isLast)
                Positioned(
                  top: 44,
                  child: AnimatedBuilder(
                    animation: _lineProgress,
                    builder: (context, _) {
                      return Container(
                        width: 2,
                        height: 60 * _lineProgress.value,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              color.withOpacity(0.6),
                              color.withOpacity(0.1),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(width: 18),

        // Card content
        Expanded(
          child: _glassContainer(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item['title'] as String,
                        style: GoogleFonts.epilogue(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                    ),
                    // Time badge
                    _glassContainer(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Text(
                        item['time'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (item.containsKey('subtitle'))
                  Text(
                    item['subtitle'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF006B58).withOpacity(0.6),
                      height: 1.4,
                    ),
                  ),
                const SizedBox(height: 8),
                // Value pill
                if (item.containsKey('value'))
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(
                        colors: [color.withOpacity(0.15), color.withOpacity(0.05)],
                      ),
                      border: Border.all(
                        color: color.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_getIcon(type), color: color, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          item['value'] as String,
                          style: GoogleFonts.epilogue(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Color _getLighterColor(Color color) {
    return Color.fromRGBO(
      (color.red + 255) ~/ 2,
      (color.green + 255) ~/ 2,
      (color.blue + 255) ~/ 2,
      1.0,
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