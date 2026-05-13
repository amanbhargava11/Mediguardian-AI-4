// lib/features/onboarding/presentation/screens/permissions_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../../../app/app_routes.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _shieldController;
  late AnimationController _staggerController;
  late AnimationController _btnController;
  late AnimationController _scanController;

  late Animation<double> _pulseAnim;
  late Animation<double> _shieldRotate;
  late Animation<double> _btnScale;
  late Animation<double> _scanAnim;

  final List<Animation<double>> _cardAnims = [];

  // Permission toggle states
  final List<bool> _toggleStates = [true, true, true, true];

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _shieldController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _pulseAnim = Tween<double>(begin: 0.94, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _shieldRotate = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _shieldController, curve: Curves.linear),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    _scanAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scanController, curve: Curves.easeInOut),
    );

    // Staggered card animations
    final intervals = [
      const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
      const Interval(0.15, 0.60, curve: Curves.easeOutCubic),
      const Interval(0.30, 0.75, curve: Curves.easeOutCubic),
      const Interval(0.45, 0.90, curve: Curves.easeOutCubic),
    ];

    for (final interval in intervals) {
      _cardAnims.add(
        CurvedAnimation(parent: _staggerController, curve: interval),
      );
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _shieldController.dispose();
    _staggerController.dispose();
    _btnController.dispose();
    _scanController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  static const _permissions = [
    (
      Icons.camera_alt_rounded,
      'Camera Access',
      'Scan reports, prescriptions & medicines',
      Color(0xFF006B58),
      Color(0xFF00C9A7),
    ),
    (
      Icons.notifications_active_rounded,
      'Notifications',
      'Medication reminders & health alerts',
      Color(0xFF8B5CF6),
      Color(0xFFB794F4),
    ),
    (
      Icons.folder_special_rounded,
      'Storage',
      'Upload & save reports and documents',
      Color(0xFF0EA5E9),
      Color(0xFF38BDF8),
    ),
    (
      Icons.mic_rounded,
      'Microphone',
      'Voice AI conversations with doctors',
      Color(0xFFFF9F43),
      Color(0xFFFFBE76),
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
            top: -size.height * 0.06,
            right: -size.width * 0.22,
            child: _Orb(size: size.width * 0.7, color: const Color(0xFF00C9A7)),
          ),
          Positioned(
            bottom: size.height * 0.1,
            left: -size.width * 0.28,
            child: _Orb(size: size.width * 0.65, color: const Color(0xFF006B58)),
          ),

          // ── Main scroll content ──
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        _buildTopBar(),
                        const SizedBox(height: 32),
                        _buildHeroShield(size),
                        const SizedBox(height: 32),
                        _buildHeading(),
                        const SizedBox(height: 28),
                        _buildPermissionCards(),
                        const SizedBox(height: 16),
                        _buildPrivacyNote(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),

                // ── Fixed bottom CTA ──
                _buildBottomCTA(),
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
        _glassContainer(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Color(0xFF006B58), size: 18),
          ),
        ),
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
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
  // HERO SHIELD VISUAL
  // ─────────────────────────────────────────────
  Widget _buildHeroShield(Size size) {
    final heroSize = size.width * 0.56;

    return AnimatedBuilder(
      animation: Listenable.merge([_pulseAnim, _shieldRotate, _scanAnim]),
      builder: (context, _) {
        return SizedBox(
          width: heroSize,
          height: heroSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer rotating ring
              Transform.rotate(
                angle: _shieldRotate.value,
                child: CustomPaint(
                  size: Size(heroSize, heroSize),
                  painter: _DashedRingPainter(
                    color: const Color(0xFF00C9A7).withOpacity(0.25),
                    strokeWidth: 1.5,
                    dashCount: 24,
                  ),
                ),
              ),

              // Inner counter-rotating ring
              Transform.rotate(
                angle: -_shieldRotate.value * 0.6,
                child: CustomPaint(
                  size: Size(heroSize * 0.78, heroSize * 0.78),
                  painter: _DashedRingPainter(
                    color: const Color(0xFF006B58).withOpacity(0.15),
                    strokeWidth: 1.2,
                    dashCount: 16,
                  ),
                ),
              ),

              // Scan line
              ClipOval(
                child: SizedBox(
                  width: heroSize * 0.56,
                  height: heroSize * 0.56,
                  child: Stack(
                    children: [
                      Positioned(
                        top: _scanAnim.value * heroSize * 0.56 - 2,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                const Color(0xFF00C9A7).withOpacity(0.8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Central glass shield
              Transform.scale(
                scale: _pulseAnim.value,
                child: _glassContainer(
                  width: heroSize * 0.58,
                  height: heroSize * 0.58,
                  borderRadius: heroSize * 0.29,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00C9A7).withOpacity(0.5),
                              blurRadius: 22,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.shield_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'SECURE',
                        style: GoogleFonts.epilogue(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF006B58),
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Floating corner badges
              Positioned(
                top: heroSize * 0.08,
                right: heroSize * 0.05,
                child: _floatingBadge(
                  Icons.lock_rounded,
                  'Encrypted',
                  const Color(0xFF006B58),
                ),
              ),
              Positioned(
                bottom: heroSize * 0.08,
                left: heroSize * 0.05,
                child: _floatingBadge(
                  Icons.verified_rounded,
                  'HIPAA',
                  const Color(0xFF8B5CF6),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _floatingBadge(IconData icon, String label, Color color) {
    return _glassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 11),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // HEADING
  // ─────────────────────────────────────────────
  Widget _buildHeading() {
    return Column(
      children: [
        Text(
          'Enable Permissions',
          textAlign: TextAlign.center,
          style: GoogleFonts.epilogue(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Grant access to unlock your complete\npersonalized health experience.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.6),
            height: 1.55,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // PERMISSION CARDS
  // ─────────────────────────────────────────────
  Widget _buildPermissionCards() {
    return Column(
      children: _permissions.asMap().entries.map((entry) {
        final i = entry.key;
        final item = entry.value;
        final anim = _cardAnims[i];

        return AnimatedBuilder(
          animation: anim,
          builder: (context, _) {
            return Opacity(
              opacity: anim.value.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - anim.value)),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _buildPermissionCard(i, item),
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildPermissionCard(
    int index,
    (IconData, String, String, Color, Color) item,
  ) {
    return _glassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Icon
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [item.$4, item.$5],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: item.$4.withOpacity(0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(item.$1, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),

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
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.$3,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Toggle
          StatefulBuilder(
            builder: (context, setLocal) {
              return GestureDetector(
                onTap: () {
                  setLocal(() => _toggleStates[index] = !_toggleStates[index]);
                  setState(() {});
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 46,
                  height: 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    gradient: _toggleStates[index]
                        ? const LinearGradient(
                            colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                          )
                        : null,
                    color: _toggleStates[index]
                        ? null
                        : const Color(0xFF006B58).withOpacity(0.12),
                    boxShadow: _toggleStates[index]
                        ? [
                            BoxShadow(
                              color: const Color(0xFF00C9A7).withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 250),
                    alignment: _toggleStates[index]
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(3),
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // PRIVACY NOTE
  // ─────────────────────────────────────────────
  Widget _buildPrivacyNote() {
    return _glassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF006B58).withOpacity(0.1),
            ),
            child: const Icon(
              Icons.info_outline_rounded,
              color: Color(0xFF006B58),
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Your data is encrypted & never sold.\nYou can change permissions anytime in Settings.',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF006B58).withOpacity(0.7),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // BOTTOM CTA - SINGLE CONTINUE BUTTON ✅ UPDATED
  // ─────────────────────────────────────────────
  Widget _buildBottomCTA() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: BoxDecoration(
        color: const Color(0xFFF3FBF7).withOpacity(0.95),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.6),
            width: 1,
          ),
        ),
      ),
      child: AnimatedBuilder(
        animation: _btnScale,
        builder: (context, _) => Transform.scale(
          scale: _btnScale.value,
          child: GestureDetector(
            onTapDown: (_) => _btnController.forward(),
            onTapUp: (_) async {
              await _btnController.reverse();
              Get.toNamed(AppRoutes.login);
            },
            onTapCancel: () => _btnController.reverse(),
            child: Container(
              width: double.infinity,
              height: 58,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00C9A7).withOpacity(0.45),
                    blurRadius: 22,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Continue',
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
  bool shouldRepaint(_DashedRingPainter old) =>
      old.color != color || old.dashCount != dashCount;
}