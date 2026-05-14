// lib/features/profile/presentation/screens/profile_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../../auth/controller/auth_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
      
   String userName = 'Loading...';

  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _staggerController;
  late AnimationController _btnController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _btnScale;

  final List<Animation<double>> _cardAnims = [];

  @override
  void initState() {
    super.initState();
    fetchUserData();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    )..repeat(reverse: true);

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _btnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeInOut),
    );

    final intervals = [
      const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
      const Interval(0.1, 0.55, curve: Curves.easeOutCubic),
      const Interval(0.2, 0.65, curve: Curves.easeOutCubic),
      const Interval(0.3, 0.75, curve: Curves.easeOutCubic),
      const Interval(0.4, 0.85, curve: Curves.easeOutCubic),
      const Interval(0.5, 0.95, curve: Curves.easeOutCubic),
    ];

    for (final i in intervals) {
      _cardAnims.add(
        CurvedAnimation(parent: _staggerController, curve: i),
      );
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _staggerController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  static const _menuItems = [
    (
      Icons.medical_information_rounded,
      'Medical Information',
      'Blood type, allergies & history',
      Color(0xFF006B58),
      Color(0xFF00C9A7),
    ),
    (
      Icons.monitor_heart_rounded,
      'Health Records',
      'Reports, prescriptions & scans',
      Color(0xFF0EA5E9),
      Color(0xFF38BDF8),
    ),
    (
      Icons.notifications_rounded,
      'Notifications',
      'Alerts, reminders & updates',
      Color(0xFF8B5CF6),
      Color(0xFFB794F4),
    ),
    (
      Icons.security_rounded,
      'Privacy & Security',
      'Password, 2FA & data control',
      Color(0xFFFF9F43),
      Color(0xFFFFBE76),
    ),
    (
      Icons.settings_rounded,
      'Settings',
      'App preferences & account',
      Color(0xFF10B981),
      Color(0xFF34D399),
    ),
    (
      Icons.help_outline_rounded,
      'Help & Support',
      'FAQs, contact & feedback',
      Color(0xFFEF4444),
      Color(0xFFFCA5A5),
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
            right: -size.width * 0.2,
            child: _Orb(
              size: size.width * 0.7,
              color: const Color(0xFF00C9A7),
            ),
          ),
          Positioned(
            bottom: size.height * 0.1,
            left: -size.width * 0.25,
            child: _Orb(
              size: size.width * 0.62,
              color: const Color(0xFF006B58),
            ),
          ),

          // ── Content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildTopBar(),
                  const SizedBox(height: 28),
                  _buildProfileHero(size),
                  const SizedBox(height: 24),
                  _buildStatsRow(),
                  const SizedBox(height: 28),
                  _buildMenuItems(),
                  const SizedBox(height: 28),
                  _buildEditButton(),
                  const SizedBox(height: 16),
                  _buildLogoutButton(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

Future<void> fetchUserData() async {

  try {

    final email =
        FirebaseAuth.instance.currentUser?.email;

    if (email == null) return;

    final response =
        await Supabase.instance.client
            .from('user')
            .select()
            .eq('email', email)
            .single();

    setState(() {

      userName =
          response['name'] ?? 'User';

    });

  } catch (e) {

    print(e);
  }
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
          'My Profile',
          style: GoogleFonts.epilogue(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
          ),
        ),
        _glassContainer(
          padding: const EdgeInsets.all(10),
          child: const Icon(
            Icons.more_horiz_rounded,
            color: Color(0xFF006B58),
            size: 20,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // PROFILE HERO
  // ─────────────────────────────────────────────
  Widget _buildProfileHero(Size size) {
    final avatarSize = size.width * 0.32;

    return AnimatedBuilder(
      animation: Listenable.merge([_orbitAnim, _pulseAnim]),
      builder: (context, _) {
        return Column(
          children: [
            SizedBox(
              width: avatarSize + 40,
              height: avatarSize + 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer orbit ring
                  Transform.rotate(
                    angle: _orbitAnim.value,
                    child: CustomPaint(
                      size: Size(avatarSize + 40, avatarSize + 40),
                      painter: _DashedRingPainter(
                        color: const Color(0xFF00C9A7).withOpacity(0.22),
                        strokeWidth: 1.4,
                        dashCount: 20,
                      ),
                    ),
                  ),

                  // Inner counter ring
                  Transform.rotate(
                    angle: -_orbitAnim.value * 0.6,
                    child: CustomPaint(
                      size: Size(avatarSize + 14, avatarSize + 14),
                      painter: _DashedRingPainter(
                        color: const Color(0xFF006B58).withOpacity(0.14),
                        strokeWidth: 1.1,
                        dashCount: 14,
                      ),
                    ),
                  ),

                  // Orbiting badge dots
                  ..._buildOrbitBadges(avatarSize + 40),

                  // Avatar
                  Transform.scale(
                    scale: _pulseAnim.value,
                    child: _buildAvatar(avatarSize),
                  ),

                  // Verified badge
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: _glassContainer(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_rounded,
                              color: Color(0xFF006B58), size: 11),
                          const SizedBox(width: 4),
                          Text(
                            'Verified',
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF006B58),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Text(
  FirebaseAuth.instance.currentUser?.email
          ?.split('@')
          .first ??
      'User',
              style: GoogleFonts.epilogue(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF006B58),
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _glassContainer(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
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
                        'Patient ID: MG-2026',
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
            ),
          ],
        );
      },
    );
  }

  Widget _buildAvatar(double size) {
    return Container(
      width: size,
      height: size,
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
            color: const Color(0xFF006B58).withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(-4, -4),
          ),
          const BoxShadow(
            color: Colors.white30,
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
            top: size * 0.06,
            left: size * 0.1,
            child: Container(
              width: size * 0.28,
              height: size * 0.14,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                color: Colors.white.withOpacity(0.22),
              ),
            ),
          ),
          Icon(
            Icons.person_rounded,
            color: Colors.white,
            size: size * 0.5,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildOrbitBadges(double heroSize) {
    final badges = [
      (Icons.favorite_rounded, const Color(0xFFFF6B6B)),
      (Icons.star_rounded, const Color(0xFFFFBE76)),
      (Icons.shield_rounded, const Color(0xFF00C9A7)),
    ];

    return badges.asMap().entries.map((entry) {
      final i = entry.key;
      final badge = entry.value;
      final angle = _orbitAnim.value + (i * 2 * math.pi / 3);
      final radius = heroSize / 2 * 0.95;
      final dx = math.cos(angle) * radius;
      final dy = math.sin(angle) * radius;

      return Transform.translate(
        offset: Offset(dx, dy),
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: badge.$2.withOpacity(0.15),
            border: Border.all(
              color: badge.$2.withOpacity(0.5),
              width: 1,
            ),
          ),
          child: Icon(badge.$1, color: badge.$2, size: 11),
        ),
      );
    }).toList();
  }

  // ─────────────────────────────────────────────
  // STATS ROW
  // ─────────────────────────────────────────────
  Widget _buildStatsRow() {
    final stats = [
      ('24', 'Reports', Icons.description_rounded, const Color(0xFF006B58)),
      ('8', 'Doctors', Icons.people_rounded, const Color(0xFF0EA5E9)),
      ('142', 'Days', Icons.calendar_today_rounded, const Color(0xFF8B5CF6)),
    ];

    return _glassContainer(
      padding: const EdgeInsets.symmetric(vertical: 18),
      borderRadius: 24,
      child: Row(
        children: stats.asMap().entries.map((entry) {
          final i = entry.key;
          final s = entry.value;

          return Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: i < 2
                    ? Border(
                        right: BorderSide(
                          color: const Color(0xFF006B58).withOpacity(0.1),
                          width: 1,
                        ),
                      )
                    : null,
              ),
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: s.$4.withOpacity(0.12),
                    ),
                    child: Icon(s.$3, color: s.$4, size: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.$1,
                    style: GoogleFonts.epilogue(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF006B58),
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    s.$2,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF006B58).withOpacity(0.55),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // MENU ITEMS
  // ─────────────────────────────────────────────
  Widget _buildMenuItems() {
    return Column(
      children: _menuItems.asMap().entries.map((entry) {
        final i = entry.key;
        final item = entry.value;
        final anim = i < _cardAnims.length ? _cardAnims[i] : null;

        Widget card = Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: GestureDetector(
            onTap: () {},
            child: _glassContainer(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 46,
                    height: 46,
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
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(item.$1, color: Colors.white, size: 20),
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
                            color: const Color(0xFF006B58),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.$3,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: const Color(0xFF006B58).withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Arrow
                  _glassContainer(
                    padding: const EdgeInsets.all(7),
                    child: const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF006B58),
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

        if (anim == null) return card;

        return AnimatedBuilder(
          animation: anim,
          builder: (_, __) => Opacity(
            opacity: anim.value.clamp(0.0, 1.0),
            child: Transform.translate(
              offset: Offset(0, 24 * (1 - anim.value)),
              child: card,
            ),
          ),
        );
      }).toList(),
    );
  }

  // ─────────────────────────────────────────────
  // EDIT BUTTON
  // ─────────────────────────────────────────────
  Widget _buildEditButton() {
    return AnimatedBuilder(
      animation: _btnScale,
      builder: (context, _) => Transform.scale(
        scale: _btnScale.value,
        child: GestureDetector(
          onTapDown: (_) => _btnController.forward(),
          onTapUp: (_) async {
            await _btnController.reverse();
            // navigate to edit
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
                    height: 26,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.16),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.edit_rounded,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      'Edit Profile',
                      style: GoogleFonts.epilogue(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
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
  // LOGOUT BUTTON
  // ─────────────────────────────────────────────
  Widget _buildLogoutButton() {
    return GestureDetector(
              onTap: () {
          Get.find<AuthController>().logout();
        },
      child: _glassContainer(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFF4444).withOpacity(0.1),
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: Color(0xFFFF4444),
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Logout',
              style: GoogleFonts.epilogue(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: const Color(0xFFFF4444),
              ),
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