// lib/features/auth/presentation/screens/forgot_password_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late AnimationController _btnController;
  late AnimationController _slideController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _btnScale;
  late Animation<Offset> _formSlide;
  late Animation<double> _formFade;

  final _emailFocus = FocusNode();
  bool _emailFocused = false;

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    )..repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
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

    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _floatAnim = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    _formSlide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _formFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: const Interval(0.0, 0.7),
      ),
    );

    _emailFocus.addListener(
        () => setState(() => _emailFocused = _emailFocus.hasFocus));
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    _slideController.dispose();
    _btnController.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.08,
            right: -size.width * 0.2,
            child: _Orb(
              size: size.width * 0.68,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.06,
            left: -size.width * 0.26,
            child: _Orb(
              size: size.width * 0.6,
              color: const Color(0xFF006B58),
            ),
          ),

          // ── Content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  _buildTopBar(),
                  const SizedBox(height: 28),
                  _buildHeroSection(size),
                  const SizedBox(height: 32),
                  FadeTransition(
                    opacity: _formFade,
                    child: SlideTransition(
                      position: _formSlide,
                      child: _buildFormCard(controller),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildBackToLogin(),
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
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF006B58),
              size: 18,
            ),
          ),
        ),
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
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
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HERO — 3D Lock Reset Icon
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.4;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _orbitAnim,
        _pulseAnim,
        _floatAnim,
      ]),
      builder: (context, _) {
        return Column(
          children: [
            SizedBox(
              width: heroSize + 32,
              height: heroSize + 32,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer orbit ring
                  Transform.rotate(
                    angle: _orbitAnim.value,
                    child: CustomPaint(
                      size: Size(heroSize + 32, heroSize + 32),
                      painter: _DashedRingPainter(
                        color:
                            const Color(0xFF00C9A7).withOpacity(0.22),
                        strokeWidth: 1.4,
                        dashCount: 20,
                      ),
                    ),
                  ),

                  // Inner counter ring
                  Transform.rotate(
                    angle: -_orbitAnim.value * 0.7,
                    child: CustomPaint(
                      size: Size(heroSize + 8, heroSize + 8),
                      painter: _DashedRingPainter(
                        color:
                            const Color(0xFF006B58).withOpacity(0.15),
                        strokeWidth: 1.1,
                        dashCount: 14,
                      ),
                    ),
                  ),

                  // Orbiting reset arrow dots
                  ..._buildOrbitDots(heroSize + 32),

                  // Central 3D lock-reset
                  Transform.translate(
                    offset: Offset(0, _floatAnim.value),
                    child: Transform.scale(
                      scale: _pulseAnim.value,
                      child: _build3DLockReset(heroSize),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Forgot Password',
              style: GoogleFonts.epilogue(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF006B58),
                letterSpacing: -0.5,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Enter your email to receive password\nreset instructions.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF006B58).withOpacity(0.6),
                height: 1.55,
              ),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _buildOrbitDots(double heroSize) {
    final colors = [
      const Color(0xFF00C9A7),
      const Color(0xFF006B58),
      const Color(0xFF38DEBB),
    ];
    return List.generate(3, (i) {
      final angle = _orbitAnim.value + (i * 2 * math.pi / 3);
      final radius = (heroSize / 2) * 0.94;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors[i].withOpacity(0.8),
            boxShadow: [
              BoxShadow(
                color: colors[i].withOpacity(0.6),
                blurRadius: 8,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _build3DLockReset(double heroSize) {
    return Container(
      width: heroSize,
      height: heroSize,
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
            blurRadius: 28,
            spreadRadius: 4,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(-4, -4),
          ),
          const BoxShadow(
            color: Colors.white24,
            blurRadius: 12,
            offset: Offset(-6, -6),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 3D inner highlight
          Positioned(
            top: heroSize * 0.06,
            left: heroSize * 0.1,
            child: Container(
              width: heroSize * 0.3,
              height: heroSize * 0.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(heroSize),
                color: Colors.white.withOpacity(0.2),
              ),
            ),
          ),
          const Icon(
            Icons.lock_reset_rounded,
            color: Colors.white,
            size: 42,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // FORM CARD
  // ─────────────────────────────────────────────
  Widget _buildFormCard(AuthController controller) {
    return _glassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 28,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email field
          _buildFieldLabel('Email Address'),
          const SizedBox(height: 8),
          _buildEmailField(controller),
          const SizedBox(height: 28),

          // Reset button
          _buildResetButton(controller),

          const SizedBox(height: 24),

          // Help info card
          _buildHelpCard(),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF006B58).withOpacity(0.8),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildEmailField(AuthController controller) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(_emailFocused ? 0.88 : 0.55),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _emailFocused
              ? const Color(0xFF00C9A7).withOpacity(0.7)
              : Colors.white.withOpacity(0.7),
          width: _emailFocused ? 1.5 : 1.2,
        ),
        boxShadow: [
          if (_emailFocused)
            BoxShadow(
              color: const Color(0xFF00C9A7).withOpacity(0.15),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            offset: const Offset(-3, -3),
            blurRadius: 8,
          ),
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.06),
            offset: const Offset(3, 3),
            blurRadius: 8,
          ),
        ],
      ),
      child: TextField(
        controller: controller.forgotEmailController,
        focusNode: _emailFocus,
        keyboardType: TextInputType.emailAddress,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1A1A1A),
        ),
        decoration: InputDecoration(
          hintText: 'you@example.com',
          hintStyle: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.35),
          ),
          prefixIcon: Icon(
            Icons.email_outlined,
            color: _emailFocused
                ? const Color(0xFF00C9A7)
                : const Color(0xFF006B58).withOpacity(0.4),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildResetButton(AuthController controller) {
    return AnimatedBuilder(
      animation: _btnScale,
      builder: (context, _) => Transform.scale(
        scale: _btnScale.value,
        child: GestureDetector(
          onTapDown: (_) => _btnController.forward(),
          onTapUp: (_) async {
            await _btnController.reverse();
            controller.forgotPassword();
          },
          onTapCancel: () => _btnController.reverse(),
          child: Container(
            width: double.infinity,
            height: 56,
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
                BoxShadow(
                  color: const Color(0xFF006B58).withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Reset Password',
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

  Widget _buildHelpCard() {
    return _glassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C9A7).withOpacity(0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.help_outline_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help?',
                  style: GoogleFonts.epilogue(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Check your spam folder or contact support@mediguardian.ai',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackToLogin() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Back to ',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.6),
          ),
        ),
        GestureDetector(
          onTap: () => Get.offNamed('/login'),
          child: Text(
            'Login',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF006B58),
            ),
          ),
        ),
      ],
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