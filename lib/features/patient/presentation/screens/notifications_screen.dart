// lib/features/notifications/presentation/screens/notifications_screen.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _staggerController;

  late Animation<double> _orbitAnim;
  late Animation<double> _pulseAnim;

  final List<Animation<double>> _cardAnims = [];

  // Dismiss tracking
  final List<RxBool> _dismissed =
      List.generate(7, (_) => false.obs);

  // Tab selection
  final _selectedTab = 0.obs;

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

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
          parent: _pulseController, curve: Curves.easeInOut),
    );

    for (int i = 0; i < 7; i++) {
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
    _orbitController.dispose();
    _pulseController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────
  static const _notifications = [
    (
      Icons.medication_rounded,
      'Medication Reminder',
      'Vitamin D supplement at 08:00 PM today',
      '2m ago',
      Color(0xFF8B5CF6),
      Color(0xFFB794F4),
      true, // unread
    ),
    (
      Icons.auto_awesome_rounded,
      'AI Weekly Report',
      'Your health score improved by 12% this week',
      '1h ago',
      Color(0xFF006B58),
      Color(0xFF00C9A7),
      true,
    ),
    (
      Icons.calendar_today_rounded,
      'Doctor Appointment',
      'Dr. Priya Sharma — Tomorrow at 10:30 AM',
      '3h ago',
      Color(0xFF0EA5E9),
      Color(0xFF38BDF8),
      true,
    ),
    (
      Icons.water_drop_rounded,
      'Water Intake Alert',
      'You\'re 600ml short of your daily goal',
      '5h ago',
      Color(0xFF3B82F6),
      Color(0xFF60A5FA),
      false,
    ),
    (
      Icons.monitor_heart_rounded,
      'Vitals Check',
      'Time to log your blood pressure reading',
      '8h ago',
      Color(0xFFFF6B6B),
      Color(0xFFFCA5A5),
      false,
    ),
    (
      Icons.restaurant_rounded,
      'Diet Plan Updated',
      'Your AI meal plan for tomorrow is ready',
      '1d ago',
      Color(0xFFFF9F43),
      Color(0xFFFFBE76),
      false,
    ),
    (
      Icons.security_rounded,
      'Security Alert',
      'New login detected from Mumbai, India',
      '2d ago',
      Color(0xFF10B981),
      Color(0xFF34D399),
      false,
    ),
  ];

  static const _tabs = ['All', 'Unread', 'Health', 'Reminders'];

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
                      _buildTabBar(),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),

                // ── Notification list ──
                Expanded(
                  child: _buildNotificationList(),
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
          'Notifications',
          style: GoogleFonts.epilogue(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
          ),
        ),
        _glassContainer(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            'Clear All',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF006B58),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // HERO CARD — Stats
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
              // Bell visual
              SizedBox(
                width: 80,
                height: 80,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Orbit ring
                    Transform.rotate(
                      angle: _orbitAnim.value,
                      child: CustomPaint(
                        size: const Size(80, 80),
                        painter: _DashedRingPainter(
                          color: const Color(0xFF00C9A7).withOpacity(0.22),
                          strokeWidth: 1.2,
                          dashCount: 16,
                        ),
                      ),
                    ),

                    // Bell icon 3D
                    Transform.scale(
                      scale: _pulseAnim.value,
                      child: Container(
                        width: 52,
                        height: 52,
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
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                            const BoxShadow(
                              color: Colors.white24,
                              blurRadius: 8,
                              offset: Offset(-4, -4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.notifications_active_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),

                    // Unread badge
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFFFF4444), Color(0xFFFF6B6B)],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '3',
                            style: GoogleFonts.epilogue(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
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
                    Text(
                      '3 Unread',
                      style: GoogleFonts.epilogue(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF006B58),
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '7 total notifications today',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF006B58).withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Mini progress
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: 3 / 7,
                              backgroundColor:
                                  const Color(0xFF006B58).withOpacity(0.1),
                              valueColor: const AlwaysStoppedAnimation(
                                  Color(0xFF00C9A7)),
                              minHeight: 6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '3/7',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006B58).withOpacity(0.6),
                          ),
                        ),
                      ],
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
  // TAB BAR
  // ─────────────────────────────────────────────
  Widget _buildTabBar() {
    return Obx(() => Row(
          children: _tabs.asMap().entries.map((entry) {
            final i = entry.key;
            final tab = entry.value;
            final isActive = _selectedTab.value == i;

            return Expanded(
              child: GestureDetector(
                onTap: () => _selectedTab.value = i,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.only(right: i < _tabs.length - 1 ? 8 : 0),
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
                    tab,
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
  // NOTIFICATION LIST
  // ─────────────────────────────────────────────
  Widget _buildNotificationList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      physics: const BouncingScrollPhysics(),
      itemCount: _notifications.length,
      itemBuilder: (context, i) {
        final item = _notifications[i];
        final anim = i < _cardAnims.length ? _cardAnims[i] : null;

        Widget card = Obx(() {
          if (_dismissed[i].value) return const SizedBox.shrink();

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Dismissible(
              key: Key('notif_$i'),
              direction: DismissDirection.endToStart,
              onDismissed: (_) => _dismissed[i].value = true,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF6B6B), Color(0xFFFF4444)],
                  ),
                ),
                child: const Icon(Icons.delete_rounded,
                    color: Colors.white, size: 24),
              ),
              child: _buildNotificationCard(item, i),
            ),
          );
        });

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

  Widget _buildNotificationCard(
    (IconData, String, String, String, Color, Color, bool) item,
    int index,
  ) {
    final isUnread = item.$7;

    return _glassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [item.$5, item.$6],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: item.$5.withOpacity(0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(item.$1, color: Colors.white, size: 22),
          ),

          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.$2,
                        style: GoogleFonts.epilogue(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                    ),
                    if (isUnread)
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
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.$3,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.$4,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF006B58).withOpacity(0.4),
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