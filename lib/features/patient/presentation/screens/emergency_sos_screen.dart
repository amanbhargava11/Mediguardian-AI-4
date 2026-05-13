// lib/features/emergency/presentation/screens/emergency_sos_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class EmergencySOSScreen extends StatefulWidget {
  const EmergencySOSScreen({super.key});

  @override
  State<EmergencySOSScreen> createState() => _EmergencySOSScreenState();
}

class _EmergencySOSScreenState extends State<EmergencySOSScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rippleController;
  late AnimationController _orbitController;
  late AnimationController _staggerController;
  late AnimationController _btnController;

  late Animation<double> _pulseAnim;
  late Animation<double> _ripple1;
  late Animation<double> _ripple2;
  late Animation<double> _ripple3;
  late Animation<double> _orbitAnim;
  late Animation<double> _btnScale;

  final List<Animation<double>> _cardAnims = [];
  final _sosPressed = false.obs;
  final _countdown = 3.obs;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _pulseAnim = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _ripple1 = Tween<double>(begin: 0.6, end: 1.4).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    _ripple2 = Tween<double>(begin: 0.6, end: 1.4).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );

    _ripple3 = Tween<double>(begin: 0.6, end: 1.4).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    for (int i = 0; i < 5; i++) {
      _cardAnims.add(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            i * 0.08,
            (i * 0.08 + 0.5).clamp(0.0, 1.0),
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rippleController.dispose();
    _orbitController.dispose();
    _staggerController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  void _triggerSOS() {
    HapticFeedback.heavyImpact();
    _sosPressed.value = true;
    _countdown.value = 3;

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (_countdown.value > 0) {
        _countdown.value--;
        HapticFeedback.mediumImpact();
        return true;
      }
      return false;
    }).then((_) {
      _sosPressed.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F5),
      body: Stack(
        children: [
          // ── Red atmospheric orbs ──
          Positioned(
            top: -size.height * 0.06,
            right: -size.width * 0.22,
            child: _Orb(
              size: size.width * 0.7,
              color: const Color(0xFFFF4444),
            ),
          ),
          Positioned(
            bottom: size.height * 0.08,
            left: -size.width * 0.26,
            child: _Orb(
              size: size.width * 0.6,
              color: const Color(0xFFFF6B6B),
            ),
          ),

          // ── Content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildTopBar(),
                  const SizedBox(height: 28),
                  _buildSOSHero(size),
                  const SizedBox(height: 28),
                  _buildStatusBar(),
                  const SizedBox(height: 28),
                  _buildSectionTitle('Emergency Contacts'),
                  const SizedBox(height: 14),
                  _buildContact(
                    0,
                    'Family Contact',
                    '+91 98765 43210',
                    'Primary',
                    Icons.family_restroom_rounded,
                    const Color(0xFFFF6B6B),
                  ),
                  _buildContact(
                    1,
                    'Personal Doctor',
                    '+91 91234 56780',
                    'Medical',
                    Icons.medical_services_rounded,
                    const Color(0xFF006B58),
                  ),
                  _buildContact(
                    2,
                    'National Emergency',
                    '112',
                    'National',
                    Icons.local_police_rounded,
                    const Color(0xFF0EA5E9),
                  ),
                  const SizedBox(height: 24),
                  _buildMedicalInfoCard(),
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
        GestureDetector(
          onTap: () => Get.back(),
          child: _glassContainer(
            padding: const EdgeInsets.all(10),
            color: Colors.white.withOpacity(0.6),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFFFF4444),
              size: 18,
            ),
          ),
        ),
        Text(
          'Emergency SOS',
          style: GoogleFonts.epilogue(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFFCC2200),
          ),
        ),
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          color: Colors.white.withOpacity(0.6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF10B981),
                ),
              ),
              const SizedBox(width: 5),
              Text(
                'Active',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFCC2200),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // SOS HERO
  // ─────────────────────────────────────────────
  Widget _buildSOSHero(Size size) {
    final btnSize = size.width * 0.42;

    return Center(
      child: Column(
        children: [
          // Ripple + SOS button
          AnimatedBuilder(
            animation: Listenable.merge([
              _ripple1,
              _ripple2,
              _ripple3,
              _pulseAnim,
              _orbitAnim,
            ]),
            builder: (context, _) {
              return SizedBox(
                width: btnSize + 80,
                height: btnSize + 80,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Ripple 3 (outermost)
                    Transform.scale(
                      scale: _ripple3.value,
                      child: Container(
                        width: btnSize,
                        height: btnSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF4444).withOpacity(
                            (1 - (_ripple3.value - 0.6) / 0.8).clamp(0.0, 0.08),
                          ),
                        ),
                      ),
                    ),

                    // Ripple 2
                    Transform.scale(
                      scale: _ripple2.value,
                      child: Container(
                        width: btnSize,
                        height: btnSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF4444).withOpacity(
                            (1 - (_ripple2.value - 0.6) / 0.8).clamp(0.0, 0.1),
                          ),
                        ),
                      ),
                    ),

                    // Ripple 1 (inner)
                    Transform.scale(
                      scale: _ripple1.value,
                      child: Container(
                        width: btnSize,
                        height: btnSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF4444).withOpacity(
                            (1 - (_ripple1.value - 0.6) / 0.8).clamp(0.0, 0.14),
                          ),
                        ),
                      ),
                    ),

                    // Orbit ring
                    Transform.rotate(
                      angle: _orbitAnim.value,
                      child: CustomPaint(
                        size: Size(btnSize + 16, btnSize + 16),
                        painter: _DashedRingPainter(
                          color: const Color(0xFFFF4444).withOpacity(0.25),
                          strokeWidth: 1.5,
                          dashCount: 18,
                        ),
                      ),
                    ),

                    // SOS Button
                    GestureDetector(
                      onTapDown: (_) {
                        _btnController.forward();
                        HapticFeedback.heavyImpact();
                      },
                      onTapUp: (_) {
                        _btnController.reverse();
                        _triggerSOS();
                      },
                      onTapCancel: () => _btnController.reverse(),
                      child: AnimatedBuilder(
                        animation: Listenable.merge([_btnScale, _pulseAnim]),
                        builder: (context, _) {
                          return Transform.scale(
                            scale: _btnScale.value * _pulseAnim.value,
                            child: Obx(() => Container(
                                  width: btnSize * 0.75,
                                  height: btnSize * 0.75,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFCC0000),
                                        Color(0xFFFF4444),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFFFF4444)
                                            .withOpacity(0.6),
                                        blurRadius: 30,
                                        spreadRadius: 4,
                                        offset: const Offset(0, 8),
                                      ),
                                      const BoxShadow(
                                        color: Colors.white30,
                                        blurRadius: 12,
                                        offset: Offset(-6, -6),
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // 3D top highlight
                                      Positioned(
                                        top: btnSize * 0.04,
                                        left: btnSize * 0.1,
                                        child: Container(
                                          width: btnSize * 0.28,
                                          height: btnSize * 0.12,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                btnSize),
                                            color: Colors.white.withOpacity(0.22),
                                          ),
                                        ),
                                      ),

                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          _sosPressed.value
                                              ? Text(
                                                  '${_countdown.value}',
                                                  style: GoogleFonts.epilogue(
                                                    fontSize: 44,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.white,
                                                    height: 1,
                                                  ),
                                                )
                                              : const Icon(
                                                  Icons.emergency_rounded,
                                                  color: Colors.white,
                                                  size: 44,
                                                ),
                                          const SizedBox(height: 6),
                                          Text(
                                            _sosPressed.value
                                                ? 'Calling...'
                                                : 'SOS',
                                            style: GoogleFonts.epilogue(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                              letterSpacing: 3,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          Text(
            'Hold to activate emergency',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFFCC2200).withOpacity(0.6),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // STATUS BAR
  // ─────────────────────────────────────────────
  Widget _buildStatusBar() {
    return _fadeSlide(
      0,
      _glassContainer(
        padding: const EdgeInsets.all(16),
        color: Colors.white.withOpacity(0.55),
        child: Row(
          children: [
            _statusChip(Icons.location_on_rounded, 'GPS Active', const Color(0xFF10B981)),
            const SizedBox(width: 10),
            _statusChip(Icons.wifi_rounded, 'Connected', const Color(0xFF0EA5E9)),
            const SizedBox(width: 10),
            _statusChip(Icons.battery_charging_full_rounded, '87%',
                const Color(0xFFFF9F43)),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(IconData icon, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color.withOpacity(0.1),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SECTION TITLE
  // ─────────────────────────────────────────────
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.epilogue(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: const Color(0xFFCC2200),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // CONTACT CARD
  // ─────────────────────────────────────────────
  Widget _buildContact(
    int index,
    String name,
    String number,
    String tag,
    IconData icon,
    Color color,
  ) {
    return _fadeSlide(
      index + 1,
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: _glassContainer(
          padding: const EdgeInsets.all(16),
          color: Colors.white.withOpacity(0.55),
          child: Row(
            children: [
              // Icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [color, _lighten(color)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                    const BoxShadow(
                      color: Colors.white30,
                      blurRadius: 6,
                      offset: Offset(-3, -3),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),

              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          name,
                          style: GoogleFonts.epilogue(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: color.withOpacity(0.1),
                          ),
                          child: Text(
                            tag,
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      number,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: const Color(0xFF006B58).withOpacity(0.6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Call button
              GestureDetector(
                onTap: () => HapticFeedback.lightImpact(),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [color, _lighten(color)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.call_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // MEDICAL INFO CARD
  // ─────────────────────────────────────────────
  Widget _buildMedicalInfoCard() {
    return _fadeSlide(
      4,
      _glassContainer(
        padding: const EdgeInsets.all(20),
        color: Colors.white.withOpacity(0.55),
        borderRadius: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF4444), Color(0xFFFF6B6B)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF4444).withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.medical_information_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Medical Information',
                  style: GoogleFonts.epilogue(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFCC2200),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _medInfoRow(Icons.bloodtype_rounded, 'Blood Group', 'O+',
                const Color(0xFFFF4444)),
            const SizedBox(height: 12),
            _medInfoRow(Icons.warning_rounded, 'Allergies', 'None',
                const Color(0xFFFF9F43)),
            const SizedBox(height: 12),
            _medInfoRow(Icons.favorite_rounded, 'Condition', 'Healthy',
                const Color(0xFF10B981)),
            const SizedBox(height: 12),
            _medInfoRow(Icons.medication_rounded, 'Current Meds', 'Vitamin D',
                const Color(0xFF8B5CF6)),
          ],
        ),
      ),
    );
  }

  Widget _medInfoRow(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.1),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF1A1A1A).withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: color.withOpacity(0.1),
          ),
          child: Text(
            value,
            style: GoogleFonts.epilogue(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // FADE SLIDE HELPER
  // ─────────────────────────────────────────────
  Widget _fadeSlide(int index, Widget child) {
    if (index >= _cardAnims.length) return child;
    final anim = _cardAnims[index];
    return AnimatedBuilder(
      animation: anim,
      builder: (_, __) => Opacity(
        opacity: anim.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - anim.value)),
          child: child,
        ),
      ),
    );
  }

  Color _lighten(Color color) {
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
    Color? color,
  }) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Colors.white.withOpacity(0.55),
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
            color: const Color(0xFFFF4444).withOpacity(0.06),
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
        color: color.withOpacity(0.06),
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