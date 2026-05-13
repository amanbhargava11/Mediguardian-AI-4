// lib/features/auth/presentation/screens/signup_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';
import '../../../../app/app_routes.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _btnController;
  late AnimationController _floatController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _btnScale;
  late Animation<Offset> _formSlide;
  late Animation<double> _formFade;

  // Focus nodes
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _nameFocused = false;
  bool _emailFocused = false;
  bool _phoneFocused = false;
  bool _passFocused = false;
  bool _confirmFocused = false;

  // Password visibility
  final _passVisible = false.obs;
  final _confirmVisible = false.obs;

  // Step tracker for 3D card flip feel
  final _currentStep = 0.obs;

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 13),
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

    _pulseAnim = Tween<double>(begin: 0.94, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _floatAnim = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    _formSlide = Tween<Offset>(
      begin: const Offset(0, 0.1),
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

    // Focus listeners
    _nameFocus.addListener(
        () => setState(() => _nameFocused = _nameFocus.hasFocus));
    _emailFocus.addListener(
        () => setState(() => _emailFocused = _emailFocus.hasFocus));
    _phoneFocus.addListener(
        () => setState(() => _phoneFocused = _phoneFocus.hasFocus));
    _passFocus.addListener(
        () => setState(() => _passFocused = _passFocus.hasFocus));
    _confirmFocus.addListener(
        () => setState(() => _confirmFocused = _confirmFocus.hasFocus));
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    _slideController.dispose();
    _btnController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _passFocus.dispose();
    _confirmFocus.dispose();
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
            top: -size.height * 0.06,
            right: -size.width * 0.22,
            child: _Orb(
                size: size.width * 0.68,
                color: const Color(0xFF00C9A7)),
          ),
          Positioned(
            bottom: size.height * 0.05,
            left: -size.width * 0.26,
            child: _Orb(
                size: size.width * 0.62,
                color: const Color(0xFF006B58)),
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
                  const SizedBox(height: 24),
                  _buildHeroSection(size),
                  const SizedBox(height: 28),
                  FadeTransition(
                    opacity: _formFade,
                    child: SlideTransition(
                      position: _formSlide,
                      child: _buildFormCard(controller),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildLoginRow(),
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
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                child: const Icon(Icons.favorite_rounded,
                    color: Colors.white, size: 13),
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
  // HERO — 3D rotating DNA / person icon
  // ─────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    final heroSize = size.width * 0.38;

    return AnimatedBuilder(
      animation:
          Listenable.merge([_orbitAnim, _pulseAnim, _floatAnim]),
      builder: (context, _) {
        return Column(
          children: [
            SizedBox(
              width: heroSize + 40,
              height: heroSize + 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer orbit ring
                  Transform.rotate(
                    angle: _orbitAnim.value,
                    child: CustomPaint(
                      size: Size(heroSize + 40, heroSize + 40),
                      painter: _DashedRingPainter(
                        color:
                            const Color(0xFF00C9A7).withOpacity(0.2),
                        strokeWidth: 1.4,
                        dashCount: 22,
                      ),
                    ),
                  ),

                  // Inner orbit ring counter
                  Transform.rotate(
                    angle: -_orbitAnim.value * 0.7,
                    child: CustomPaint(
                      size: Size(heroSize + 10, heroSize + 10),
                      painter: _DashedRingPainter(
                        color:
                            const Color(0xFF006B58).withOpacity(0.14),
                        strokeWidth: 1.1,
                        dashCount: 14,
                      ),
                    ),
                  ),

                  // 3 orbiting glow dots
                  ..._buildOrbitDots(heroSize + 40),

                  // Central 3D-look card
                  Transform.translate(
                    offset: Offset(0, _floatAnim.value),
                    child: Transform.scale(
                      scale: _pulseAnim.value,
                      child: _build3DHeroCard(heroSize),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            Text(
              'Create Account',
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
              'Join MediGuardian AI for smarter\nhealthcare tracking.',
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

  Widget _build3DHeroCard(double heroSize) {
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
            blurRadius: 30,
            spreadRadius: 4,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(-4, -4),
          ),
          // 3D highlight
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
          // Subtle inner highlight for 3D feel
          Positioned(
            top: heroSize * 0.08,
            left: heroSize * 0.12,
            child: Container(
              width: heroSize * 0.3,
              height: heroSize * 0.18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(heroSize),
                color: Colors.white.withOpacity(0.18),
              ),
            ),
          ),
          const Icon(
            Icons.person_add_alt_1_rounded,
            color: Colors.white,
            size: 42,
          ),
        ],
      ),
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
      final radius = (heroSize / 2) * 0.95;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors[i].withOpacity(0.75),
            boxShadow: [
              BoxShadow(
                color: colors[i].withOpacity(0.55),
                blurRadius: 8,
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
          // ── Progress steps ──
          _buildStepIndicator(),
          const SizedBox(height: 24),

          // ── Full Name ──
          _fieldLabel('Full Name'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: controller.signupNameController,
            hint: 'John Doe',
            icon: Icons.person_outline_rounded,
            focusNode: _nameFocus,
            isFocused: _nameFocused,
          ),
          const SizedBox(height: 18),

          // ── Email ──
          _fieldLabel('Email Address'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: controller.signupEmailController,
            hint: 'you@example.com',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            focusNode: _emailFocus,
            isFocused: _emailFocused,
          ),
          const SizedBox(height: 18),

          // ── Phone ──
          _fieldLabel('Phone Number'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: controller.signupPhoneController,
            hint: '+91 98765 43210',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            focusNode: _phoneFocus,
            isFocused: _phoneFocused,
          ),
          const SizedBox(height: 18),

          // ── Password ──
          _fieldLabel('Password'),
          const SizedBox(height: 8),
          Obx(() => _buildTextField(
                controller: controller.signupPasswordController,
                hint: '••••••••',
                icon: Icons.lock_outline_rounded,
                focusNode: _passFocus,
                isFocused: _passFocused,
                obscureText: !_passVisible.value,
                suffixIcon: GestureDetector(
                  onTap: () =>
                      _passVisible.value = !_passVisible.value,
                  child: Icon(
                    _passVisible.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFF006B58).withOpacity(0.45),
                    size: 20,
                  ),
                ),
              )),
          const SizedBox(height: 18),

          // ── Confirm Password ──
          _fieldLabel('Confirm Password'),
          const SizedBox(height: 8),
          Obx(() => _buildTextField(
                controller:
                    controller.signupConfirmPasswordController,
                hint: '••••••••',
                icon: Icons.lock_outline_rounded,
                focusNode: _confirmFocus,
                isFocused: _confirmFocused,
                obscureText: !_confirmVisible.value,
                suffixIcon: GestureDetector(
                  onTap: () =>
                      _confirmVisible.value = !_confirmVisible.value,
                  child: Icon(
                    _confirmVisible.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFF006B58).withOpacity(0.45),
                    size: 20,
                  ),
                ),
              )),

          const SizedBox(height: 12),

          // ── Terms ──
          _buildTermsRow(),

          const SizedBox(height: 28),

          // ── CTA ──
          _buildCreateButton(controller),

          const SizedBox(height: 24),

          // ── OR divider ──
          _buildOrDivider(),
          const SizedBox(height: 20),

          // ── Social ──
          _buildSocialButtons(),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // STEP INDICATOR
  // ─────────────────────────────────────────────
  Widget _buildStepIndicator() {
    final steps = ['Personal', 'Contact', 'Security'];
    return Row(
      children: steps.asMap().entries.map((entry) {
        final i = entry.key;
        final label = entry.value;
        final isActive = i == 0;
        final isDone = false;

        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        gradient: isActive || isDone
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF006B58),
                                  Color(0xFF00C9A7),
                                ],
                              )
                            : null,
                        color: isActive || isDone
                            ? null
                            : const Color(0xFF006B58).withOpacity(0.12),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isActive
                            ? const Color(0xFF006B58)
                            : const Color(0xFF006B58).withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ),
              if (i < steps.length - 1) const SizedBox(width: 6),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ─────────────────────────────────────────────
  // FIELD LABEL
  // ─────────────────────────────────────────────
  Widget _fieldLabel(String label) {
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
  // TEXT FIELD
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
        color: Colors.white.withOpacity(isFocused ? 0.88 : 0.55),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused
              ? const Color(0xFF00C9A7).withOpacity(0.7)
              : Colors.white.withOpacity(0.7),
          width: isFocused ? 1.5 : 1.2,
        ),
        boxShadow: [
          if (isFocused)
            BoxShadow(
              color: const Color(0xFF00C9A7).withOpacity(0.14),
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
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1A1A1A),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.33),
          ),
          prefixIcon: Icon(
            icon,
            color: isFocused
                ? const Color(0xFF00C9A7)
                : const Color(0xFF006B58).withOpacity(0.38),
            size: 20,
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // TERMS ROW
  // ─────────────────────────────────────────────
  Widget _buildTermsRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 18,
          height: 18,
          margin: const EdgeInsets.only(top: 1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            gradient: const LinearGradient(
              colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
            ),
          ),
          child: const Icon(
            Icons.check_rounded,
            color: Colors.white,
            size: 12,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF006B58).withOpacity(0.6),
                height: 1.5,
              ),
              children: [
                const TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms of Service',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // CREATE ACCOUNT BUTTON
  // ─────────────────────────────────────────────
  Widget _buildCreateButton(AuthController controller) {
    return AnimatedBuilder(
      animation: _btnScale,
      builder: (context, _) => Transform.scale(
        scale: _btnScale.value,
        child: GestureDetector(
          onTapDown: (_) => _btnController.forward(),
          onTapUp: (_) async {
            await _btnController.reverse();
            controller.signup();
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
                // 3D bottom shadow
                BoxShadow(
                  color: const Color(0xFF006B58).withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 4),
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
                        top: Radius.circular(16),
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
                      'Create Account',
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // OR DIVIDER
  // ─────────────────────────────────────────────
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

  // ─────────────────────────────────────────────
  // SOCIAL BUTTONS
  // ─────────────────────────────────────────────
  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: _socialBtn('Google', const Color(0xFFEA4335),
              isApple: false),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _socialBtn('Apple', const Color(0xFF1A1A1A),
              isApple: true),
        ),
      ],
    );
  }

  Widget _socialBtn(String label, Color color,
      {required bool isApple}) {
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
              color: color.withOpacity(0.1),
            ),
            child: Center(
              child: isApple
                  ? Icon(Icons.apple_rounded, color: color, size: 16)
                  : Text(
                      'G',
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
              color: const Color(0xFF1A1A1A).withOpacity(0.72),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // LOGIN ROW
  // ─────────────────────────────────────────────
  Widget _buildLoginRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account?',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF006B58).withOpacity(0.6),
          ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.login),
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