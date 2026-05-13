// lib/features/auth/presentation/screens/login_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../../../app/app_routes.dart';
import '../../controller/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _btnController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _btnScale;
  late Animation<Offset> _formSlide;
  late Animation<double> _formFade;

  final _emailFocus = FocusNode();
  final _passFocus = FocusNode();
  bool _emailFocused = false;
  bool _passFocused = false;

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_orbitController);

    _pulseAnim = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    _formSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _formFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOut),
    );

    _emailFocus.addListener(() {
      setState(() => _emailFocused = _emailFocus.hasFocus);
    });
    _passFocus.addListener(() {
      setState(() => _passFocused = _passFocus.hasFocus);
    });
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _slideController.dispose();
    _btnController.dispose();
    _emailFocus.dispose();
    _passFocus.dispose();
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
            top: -size.height * 0.07,
            right: -size.width * 0.2,
            child: _Orb(
              size: size.width * 0.7,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.08,
            left: -size.width * 0.28,
            child: _Orb(
              size: size.width * 0.6,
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
                  _buildSignupRow(),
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

        // Help badge
        _glassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.headset_mic_rounded,
                color: Color(0xFF006B58),
                size: 15,
              ),
              const SizedBox(width: 6),
              Text(
                'Help',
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
  // HERO SECTION
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.42;

    return AnimatedBuilder(
      animation: Listenable.merge([_orbitAnim, _pulseAnim]),
      builder: (context, _) {
        return Column(
          children: [
            SizedBox(
              width: heroSize,
              height: heroSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer dashed ring
                  Transform.rotate(
                    angle: _orbitAnim.value,
                    child: CustomPaint(
                      size: Size(heroSize, heroSize),
                      painter: _DashedRingPainter(
                        color: const Color(0xFF00C9A7).withOpacity(0.22),
                        strokeWidth: 1.4,
                        dashCount: 20,
                      ),
                    ),
                  ),

                  // Inner ring counter
                  Transform.rotate(
                    angle: -_orbitAnim.value * 0.65,
                    child: CustomPaint(
                      size: Size(heroSize * 0.75, heroSize * 0.75),
                      painter: _DashedRingPainter(
                        color: const Color(0xFF006B58).withOpacity(0.14),
                        strokeWidth: 1.1,
                        dashCount: 14,
                      ),
                    ),
                  ),

                  // Central pulsing glass circle
                  Transform.scale(
                    scale: _pulseAnim.value,
                    child: _glassContainer(
                      width: heroSize * 0.58,
                      height: heroSize * 0.58,
                      borderRadius: heroSize,
                      child: Center(
                        child: Container(
                          width: heroSize * 0.32,
                          height: heroSize * 0.32,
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
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Orbiting dot badges
                  ..._buildOrbitDots(heroSize),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Welcome Back',
              style: GoogleFonts.epilogue(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF006B58),
                letterSpacing: -0.5,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Login securely to continue your\nhealthcare journey.',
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
      final radius = heroSize * 0.49;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors[i].withOpacity(0.7),
            boxShadow: [
              BoxShadow(
                color: colors[i].withOpacity(0.5),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      );
    });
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
          // ── Email field ──
          _buildFieldLabel('Email Address', Icons.email_outlined),
          const SizedBox(height: 8),
          _buildTextField(
            controller: controller.loginEmailController,
            hint: 'you@example.com',
            keyboardType: TextInputType.emailAddress,
            focusNode: _emailFocus,
            isFocused: _emailFocused,
            icon: Icons.email_outlined,
          ),

          const SizedBox(height: 20),

          // ── Password field ──
          _buildFieldLabel('Password', Icons.lock_outline_rounded),
          const SizedBox(height: 8),
          Obx(() => _buildTextField(
                controller: controller.loginPasswordController,
                hint: '••••••••',
                obscureText: controller.obscurePassword.value,
                focusNode: _passFocus,
                isFocused: _passFocused,
                icon: Icons.lock_outline_rounded,
                suffixIcon: GestureDetector(
                  onTap: () => controller.obscurePassword.value =
                      !controller.obscurePassword.value,
                  child: Icon(
                    controller.obscurePassword.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: const Color(0xFF006B58).withOpacity(0.5),
                    size: 20,
                  ),
                ),
              )),

          const SizedBox(height: 16),

          // ── Remember me + Forgot ──
          Row(
            children: [
              Obx(() => _buildCustomCheckbox(
                    value: controller.rememberMe.value,
                    onTap: () => controller.rememberMe.value =
                        !controller.rememberMe.value,
                  )),
              const SizedBox(width: 8),
              Text(
                'Remember me',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF006B58).withOpacity(0.7),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.forgotPassword),
                child: Text(
                  'Forgot Password?',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ── Login button ──
          _buildLoginButton(controller),

          const SizedBox(height: 28),

          // ── OR divider ──
          _buildOrDivider(),

          const SizedBox(height: 24),

          // ── Social buttons ──
          _buildSocialButtons(),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label, IconData icon) {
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

  // ─────────────────────────────────────────────
  // FIXED TEXT FIELD - White background & text
  // ─────────────────────────────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    FocusNode? focusNode,
    bool isFocused = false,
    Widget? suffixIcon,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        // ✅ FIXED: Pure white background instead of semi-transparent
        color: isFocused
            ? Colors.white
            : Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused
              ? const Color(0xFF00C9A7).withOpacity(0.7)
              : const Color(0xFF006B58).withOpacity(0.15),
          width: isFocused ? 1.5 : 1.2,
        ),
        boxShadow: [
          if (isFocused)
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
        controller: controller,
        focusNode: focusNode,
        obscureText: obscureText,
        keyboardType: keyboardType,
        // ✅ FIXED: White/light text color changed to dark green for visibility
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF006B58), // ✅ Changed from 0xFF1A1A1A black
        ),
        // ✅ FIXED: Cursor color set to brand color
        cursorColor: const Color(0xFF00C9A7),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.35),
          ),
          prefixIcon: Icon(
            icon,
            color: isFocused
                ? const Color(0xFF00C9A7)
                : const Color(0xFF006B58).withOpacity(0.4),
            size: 20,
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          // ✅ FIXED: Removed extra padding that caused layout issues
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          // ✅ FIXED: Ensure no default fill color overrides our container
          filled: true,
          fillColor: Colors.transparent,
        ),
      ),
    );
  }

  Widget _buildCustomCheckbox({
    required bool value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          gradient: value
              ? const LinearGradient(
                  colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                )
              : null,
          color: value ? null : Colors.white.withOpacity(0.6),
          border: Border.all(
            color: value
                ? Colors.transparent
                : const Color(0xFF006B58).withOpacity(0.25),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.8),
              offset: const Offset(-2, -2),
              blurRadius: 4,
            ),
            BoxShadow(
              color: const Color(0xFF006B58).withOpacity(0.08),
              offset: const Offset(2, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: value
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 13)
            : null,
      ),
    );
  }

  Widget _buildLoginButton(AuthController controller) {
    return AnimatedBuilder(
      animation: _btnScale,
      builder: (context, _) => Transform.scale(
        scale: _btnScale.value,
        child: GestureDetector(
          onTapDown: (_) => _btnController.forward(),
          onTapUp: (_) async {
            await _btnController.reverse();
            controller.login();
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
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Login',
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

  Widget _buildOrDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  const Color(0xFF006B58).withOpacity(0.15),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF006B58).withOpacity(0.4),
              letterSpacing: 1.5,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF006B58).withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: _socialBtn('Google', 'G', const Color(0xFFEA4335)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _socialBtn('Apple', '', const Color(0xFF1A1A1A)),
        ),
      ],
    );
  }

  Widget _socialBtn(String label, String letter, Color color) {
    return _glassContainer(
      padding: const EdgeInsets.symmetric(vertical: 14),
      borderRadius: 14,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.12),
            ),
            child: Center(
              child: label == 'Apple'
                  ? Icon(Icons.apple_rounded, color: color, size: 16)
                  : Text(
                      letter,
                      style: GoogleFonts.epilogue(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: color,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF006B58).withOpacity(0.75),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SIGN UP ROW
  // ─────────────────────────────────────────────
  Widget _buildSignupRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.6),
          ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () => _showRoleSelectionDialog(),
          child: Text(
            'Sign Up',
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
  // ROLE SELECTION DIALOG
  // ─────────────────────────────────────────────
  void _showRoleSelectionDialog() {
    showDialog(
      context: context,
      barrierColor: const Color(0xFF006B58).withOpacity(0.3),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: _glassContainer(
          padding: const EdgeInsets.all(24),
          borderRadius: 24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Sign Up As',
                style: GoogleFonts.epilogue(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF006B58),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Choose your role to continue',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF006B58).withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 24),

              // Patient Button
              _buildRoleButton(
                label: 'Patient',
                icon: Icons.person_rounded,
                description: 'Find doctors & manage health',
                isPrimary: true,
                onTap: () {
                  Get.back();
                  Get.toNamed(AppRoutes.signup, arguments: 'patient');
                },
              ),

              const SizedBox(height: 12),

              // Doctor Button
              _buildRoleButton(
                label: 'Doctor',
                icon: Icons.medical_services_rounded,
                description: 'Provide care & consultations',
                isPrimary: false,
                onTap: () {
                  Get.back();
                  Get.toNamed(AppRoutes.signup, arguments: 'doctor');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // ROLE BUTTON
  // ─────────────────────────────────────────────
  Widget _buildRoleButton({
    required String label,
    required IconData icon,
    required String description,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: isPrimary
              ? const LinearGradient(
                  colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                )
              : null,
          color: isPrimary ? null : Colors.white,
          border: Border.all(
            color: const Color(0xFF006B58),
            width: isPrimary ? 0 : 1.5,
          ),
          boxShadow: [
            if (isPrimary)
              BoxShadow(
                color: const Color(0xFF00C9A7).withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPrimary
                    ? Colors.white.withOpacity(0.2)
                    : const Color(0xFF006B58).withOpacity(0.1),
              ),
              child: Icon(
                icon,
                color: isPrimary ? Colors.white : const Color(0xFF006B58),
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color:
                          isPrimary ? Colors.white : const Color(0xFF006B58),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: isPrimary
                          ? Colors.white.withOpacity(0.8)
                          : const Color(0xFF006B58).withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: isPrimary ? Colors.white : const Color(0xFF006B58),
              size: 16,
            ),
          ],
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
        // ✅ FIXED: Increased opacity for better white appearance
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: Colors.white.withOpacity(0.85),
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