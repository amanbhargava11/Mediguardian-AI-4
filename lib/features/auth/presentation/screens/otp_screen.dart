// lib/features/auth/presentation/screens/otp_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _shieldController;
  late AnimationController _slideController;
  late AnimationController _btnController;
  late AnimationController _successController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _shieldRotate;
  late Animation<double> _btnScale;
  late Animation<Offset> _contentSlide;
  late Animation<double> _contentFade;
  late Animation<double> _successScale;

  final List<TextEditingController> _otpControllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(4, (_) => FocusNode());
  final List<RxBool> _boxFilled =
      List.generate(4, (_) => false.obs);
  final List<RxBool> _boxFocused =
      List.generate(4, (_) => false.obs);

  final _isSuccess = false.obs;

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

    _shieldController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _successController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(CurvedAnimation(
      parent: _orbitController,
      curve: Curves.linear,
    ));

    _pulseAnim = Tween<double>(begin: 0.93, end: 1.07).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _shieldRotate =
        Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _shieldController, curve: Curves.linear),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    _contentSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _contentFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: const Interval(0.0, 0.7),
      ),
    );

    _successScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _successController,
        curve: Curves.elasticOut,
      ),
    );

    // Focus listeners
    for (int i = 0; i < 4; i++) {
      _focusNodes[i].addListener(() {
        _boxFocused[i].value = _focusNodes[i].hasFocus;
      });
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _shieldController.dispose();
    _slideController.dispose();
    _btnController.dispose();
    _successController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(String value, int index) {
    _boxFilled[index].value = value.isNotEmpty;

    if (value.isNotEmpty && index < 3) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    } else if (value.isNotEmpty && index == 3) {
      FocusScope.of(context).unfocus();
      // Check if all filled
      final allFilled =
          _otpControllers.every((c) => c.text.isNotEmpty);
      if (allFilled) {
        _isSuccess.value = true;
        _successController.forward();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.07,
            right: -size.width * 0.22,
            child: _Orb(
              size: size.width * 0.7,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.08,
            left: -size.width * 0.28,
            child: _Orb(
              size: size.width * 0.65,
              color: const Color(0xFF006B58),
            ),
          ),

          // ── Main content ──
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: FadeTransition(
                      opacity: _contentFade,
                      child: SlideTransition(
                        position: _contentSlide,
                        child: Column(
                          children: [
                            const SizedBox(height: 24),
                            _buildTopBar(),
                            const SizedBox(height: 32),
                            _buildHeroShield(size),
                            const SizedBox(height: 32),
                            _buildHeading(),
                            const SizedBox(height: 40),
                            _buildOtpRow(context, authController),
                            const SizedBox(height: 32),
                            _buildResendSection(authController),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Fixed bottom CTA ──
                _buildBottomCTA(authController),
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
        _glassContainer(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Text(
                'Verification',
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
  // HERO SHIELD — 3D rotating security visual
  // ─────────────────────────────────────────────
  Widget _buildHeroShield(Size size) {
    final heroSize = size.width * 0.52;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _orbitAnim,
        _pulseAnim,
        _shieldRotate,
      ]),
      builder: (context, _) {
        return SizedBox(
          width: heroSize,
          height: heroSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer slow orbit ring
              Transform.rotate(
                angle: _shieldRotate.value * 0.4,
                child: CustomPaint(
                  size: Size(heroSize, heroSize),
                  painter: _DashedRingPainter(
                    color:
                        const Color(0xFF00C9A7).withOpacity(0.22),
                    strokeWidth: 1.5,
                    dashCount: 24,
                  ),
                ),
              ),

              // Middle counter ring
              Transform.rotate(
                angle: -_shieldRotate.value * 0.6,
                child: CustomPaint(
                  size: Size(heroSize * 0.78, heroSize * 0.78),
                  painter: _DashedRingPainter(
                    color:
                        const Color(0xFF006B58).withOpacity(0.15),
                    strokeWidth: 1.1,
                    dashCount: 16,
                  ),
                ),
              ),

              // 4 orbiting digit-place indicators
              ..._buildOrbitIndicators(heroSize),

              // Central 3D shield
              Transform.scale(
                scale: _pulseAnim.value,
                child: Obx(() => _build3DShield(heroSize)),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildOrbitIndicators(double heroSize) {
    final labels = ['●', '●', '●', '●'];
    return List.generate(4, (i) {
      final angle = _orbitAnim.value + (i * math.pi / 2);
      final radius = heroSize * 0.46;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;

      return Obx(() {
        final filled = _boxFilled[i].value;
        return Transform.translate(
          offset: Offset(dx, dy),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled
                  ? const Color(0xFF00C9A7)
                  : const Color(0xFF00C9A7).withOpacity(0.25),
              boxShadow: filled
                  ? [
                      BoxShadow(
                        color:
                            const Color(0xFF00C9A7).withOpacity(0.6),
                        blurRadius: 10,
                        spreadRadius: 1,
                      )
                    ]
                  : null,
            ),
          ),
        );
      });
    });
  }

  Widget _build3DShield(double heroSize) {
    final allFilled = _isSuccess.value;

    return AnimatedBuilder(
      animation: _successController,
      builder: (context, _) {
        return Transform.scale(
          scale: allFilled ? _successScale.value : 1.0,
          child: Container(
            width: heroSize * 0.56,
            height: heroSize * 0.56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: allFilled
                    ? [const Color(0xFF00C9A7), const Color(0xFF38DEBB)]
                    : [
                        const Color(0xFF006B58),
                        const Color(0xFF00C9A7),
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C9A7).withOpacity(0.5),
                  blurRadius: 30,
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
                  blurRadius: 10,
                  offset: Offset(-5, -5),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 3D top highlight
                Positioned(
                  top: heroSize * 0.04,
                  left: heroSize * 0.08,
                  child: Container(
                    width: heroSize * 0.22,
                    height: heroSize * 0.12,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(heroSize),
                      color: Colors.white.withOpacity(0.22),
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: allFilled
                      ? const Icon(
                          Icons.check_circle_rounded,
                          key: ValueKey('check'),
                          color: Colors.white,
                          size: 44,
                        )
                      : const Icon(
                          Icons.shield_rounded,
                          key: ValueKey('shield'),
                          color: Colors.white,
                          size: 44,
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // HEADING
  // ─────────────────────────────────────────────
  Widget _buildHeading() {
    return Column(
      children: [
        Text(
          'Verify OTP',
          style: GoogleFonts.epilogue(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
            letterSpacing: -0.5,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Enter the 4-digit verification code\nsent to your registered number.',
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
  // OTP ROW — 4 boxes
  // ─────────────────────────────────────────────
  Widget _buildOtpRow(
      BuildContext context, AuthController authController) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        4,
        (i) => _buildOtpBox(context, i),
      ),
    );
  }

  Widget _buildOtpBox(BuildContext context, int index) {
    return Obx(() {
      final isFocused = _boxFocused[index].value;
      final isFilled = _boxFilled[index].value;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 68,
        height: 76,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(isFocused ? 0.9 : 0.55),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isFilled
                ? const Color(0xFF00C9A7)
                : isFocused
                    ? const Color(0xFF006B58).withOpacity(0.6)
                    : Colors.white.withOpacity(0.7),
            width: isFocused || isFilled ? 2.0 : 1.2,
          ),
          boxShadow: [
            // 3D top-left highlight
            BoxShadow(
              color: Colors.white.withOpacity(isFocused ? 1.0 : 0.85),
              offset: const Offset(-4, -4),
              blurRadius: 10,
            ),
            // 3D bottom-right shadow
            BoxShadow(
              color: const Color(0xFF006B58)
                  .withOpacity(isFocused ? 0.14 : 0.07),
              offset: const Offset(4, 4),
              blurRadius: 12,
            ),
            // Glow when filled
            if (isFilled)
              BoxShadow(
                color: const Color(0xFF00C9A7).withOpacity(0.25),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            // Focus glow
            if (isFocused)
              BoxShadow(
                color: const Color(0xFF006B58).withOpacity(0.12),
                blurRadius: 20,
                spreadRadius: 2,
              ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 3D top highlight strip
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            TextField(
              controller: _otpControllers[index],
              focusNode: _focusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: GoogleFonts.epilogue(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: isFilled
                    ? const Color(0xFF006B58)
                    : const Color(0xFF1A1A1A),
              ),
              cursorColor: const Color(0xFF00C9A7),
              cursorWidth: 2,
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
                fillColor: Colors.transparent,
                filled: true,
              ),
              onChanged: (value) => _onOtpChanged(value, index),
            ),
          ],
        ),
      );
    });
  }

  // ─────────────────────────────────────────────
  // RESEND SECTION
  // ─────────────────────────────────────────────
  Widget _buildResendSection(AuthController authController) {
    return _glassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Didn\'t receive code?',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: const Color(0xFF006B58).withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 2),
              Obx(() => Text(
                    'Resend in ${authController.timer.value}s',
                    style: GoogleFonts.epilogue(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF006B58),
                    ),
                  )),
            ],
          ),
          GestureDetector(
            onTap: authController.resendOtp,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00C9A7).withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                'Resend',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // BOTTOM CTA
  // ─────────────────────────────────────────────
  Widget _buildBottomCTA(AuthController authController) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: BoxDecoration(
        color: const Color(0xFFF3FBF7).withOpacity(0.95),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.6),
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
              final otp = _otpControllers
                  .map((c) => c.text)
                  .join();
              debugPrint('Entered OTP: $otp');
              authController.verifyOtp();
            },
            onTapCancel: () => _btnController.reverse(),
            child: Obx(() {
              final allFilled = _isSuccess.value;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                height: 58,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    colors: allFilled
                        ? [
                            const Color(0xFF00C9A7),
                            const Color(0xFF38DEBB),
                          ]
                        : [
                            const Color(0xFF006B58),
                            const Color(0xFF00C9A7),
                          ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00C9A7)
                          .withOpacity(allFilled ? 0.55 : 0.40),
                      blurRadius: allFilled ? 28 : 20,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: const Color(0xFF006B58).withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // 3D top highlight
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 28,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withOpacity(0.15),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          allFilled ? 'Verified! Continue' : 'Verify & Continue',
                          style: GoogleFonts.epilogue(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(width: 10),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            allFilled
                                ? Icons.check_circle_rounded
                                : Icons.arrow_forward_rounded,
                            key: ValueKey(allFilled),
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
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
  bool shouldRepaint(_DashedRingPainter old) => false;
}