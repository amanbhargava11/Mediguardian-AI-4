import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../reports/presentation/screens/reports_screen.dart';
import '../../../ai_chat/presentation/screens/ai_chat_screen.dart';
import '../../../patient/presentation/screens/patient_dashboard.dart';
import '../../../patient/presentation/screens/profile_screen.dart';
import '../../../diet/presentation/screens/diet_dashboard.dart';

// ════════════════════════════════════════════
//  THEME CONSTANTS
// ════════════════════════════════════════════
const kTeal      = Color(0xFF1DB8A0);
const kTealLight = Color(0xFFE6F9F5);
const kBg        = Color(0xFFEDF8F5);
const kCardBg    = Colors.white;
const kTextDark  = Color(0xFF0D2B24);   // ✅ Fixed: was 'ceonst'
const kTextGrey  = Color(0xFF8FA8A2);
const kRed       = Color(0xFFFF3B30);

// ════════════════════════════════════════════
//  CONTROLLER
// ════════════════════════════════════════════
class HomeController extends GetxController {
  RxInt currentIndex = 0.obs;
  void changeTab(int index) => currentIndex.value = index;
}

// ════════════════════════════════════════════
//  HOME SCREEN
// ════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {

  final ctrl = Get.put(HomeController());

  late AnimationController _entryCtrl;
  late AnimationController _ringCtrl;
  late AnimationController _staggerCtrl;
  late AnimationController _pulseCtrl;

  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _ringAnim;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();

    _entryCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnim = CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06), end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOutCubic));

    _ringCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800));
    _ringAnim = Tween<double>(begin: 0, end: 0.94).animate(
        CurvedAnimation(parent: _ringCtrl, curve: Curves.easeOutCubic));

    _staggerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));

    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1100))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.92, end: 1.0).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _entryCtrl.forward().then((_) {
      _ringCtrl.forward();
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _staggerCtrl.forward();
      });
    });
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _ringCtrl.dispose();
    _staggerCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  // ════════════════════════════════════════
  //  BUILD
  // ════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      const ReportsScreen(),
      const AiChatScreen(),
      const PatientDashboard(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: kBg,
      extendBody: true,
      body: SafeArea(
        child: Obx(() => AnimatedSwitcher(
          duration: const Duration(milliseconds: 380),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.03), end: Offset.zero,
              ).animate(anim),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(ctrl.currentIndex.value),
            child: pages[ctrl.currentIndex.value],
          ),
        )),
      ),
      bottomNavigationBar: Obx(() => _buildNav()),
    );
  }

  // ════════════════════════════════════════
  //  BOTTOM NAV
  // ════════════════════════════════════════
  Widget _buildNav() {
    const items = [
      (Icons.home_rounded,      'Home'),
      (Icons.bar_chart_rounded, 'Reports'),
      (Icons.smart_toy_rounded, 'AI Doctor'),
      (Icons.favorite_rounded,  'Health'),
      (Icons.person_rounded,    'Profile'),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
              color: kTeal.withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, 6)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final sel = ctrl.currentIndex.value == i;
          return GestureDetector(
            onTap: () => ctrl.changeTab(i),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? kTeal : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedScale(
                  scale: sel ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  child: Icon(items[i].$1,
                      color: sel ? Colors.white : kTextGrey, size: 22),
                ),
                const SizedBox(height: 3),
                Text(items[i].$2,
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: sel ? Colors.white : kTextGrey)),
              ]),
            ),
          );
        }),
      ),
    );
  }

  // ════════════════════════════════════════
  //  HOME PAGE
  // ════════════════════════════════════════
  Widget _homePage() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              const SizedBox(height: 20),
              _buildGreeting(),
              const SizedBox(height: 20),
              _buildHealthScoreCard(),
              const SizedBox(height: 16),
              _buildMedicineReminder(),
              const SizedBox(height: 22),
              _buildQuickActions(),
              const SizedBox(height: 22),
              _buildVitalsRow(),
            ],
          ),
        ),
      ),
    );
  }

  // ── App Bar ──────────────────────────────
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: kTeal, width: 2),
            color: kTealLight,
          ),
          child: const Icon(Icons.person_rounded, color: kTeal, size: 24),
        ),
        const SizedBox(width: 10),
        const Text('MediGuardian AI',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTeal,
                letterSpacing: -0.3)),
        const Spacer(),
        ScaleTransition(
          scale: _pulseAnim,
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kTealLight,
              border: Border.all(
                  color: kTeal.withValues(alpha: 0.4), width: 1.5),
            ),
            child: const Icon(Icons.wifi_tethering_rounded,
                color: kTeal, size: 22),
          ),
        ),
      ]),
    );
  }

  // ── Greeting ─────────────────────────────
  Widget _buildGreeting() {
    final now = DateTime.now();
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final dateStr =
        '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
    String greeting = 'Good morning.';
    if (now.hour >= 12 && now.hour < 17) greeting = 'Good afternoon.';
    if (now.hour >= 17) greeting = 'Good evening.';
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(dateStr,
          style: const TextStyle(
              fontSize: 13,
              color: kTextGrey,
              fontWeight: FontWeight.w500)),
      const SizedBox(height: 4),
      Text(greeting,
          style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: kTextDark,
              letterSpacing: -0.5,
              height: 1.1)),
    ]);
  }

  // ── Health Score Card ────────────────────
  Widget _buildHealthScoreCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
              color: kTeal.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('AI\nHealth\nScore',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kTextDark,
                  height: 1.2)),
          const SizedBox(width: 12),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
                color: kTealLight,
                borderRadius: BorderRadius.circular(12)),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.trending_up_rounded, color: kTeal, size: 16),
              SizedBox(width: 4),
              Text('+3%',
                  style: TextStyle(
                      color: kTeal,
                      fontWeight: FontWeight.bold,
                      fontSize: 13)),
            ]),
          ),
        ]),
        const SizedBox(height: 28),

        // Animated arc ring
        Center(
          child: AnimatedBuilder(
            animation: _ringAnim,
            builder: (_, __) {
              final score = (_ringAnim.value / 0.94 * 94).round();
              return SizedBox(
                width: 190,
                height: 190,
                child: Stack(alignment: Alignment.center, children: [
                  const SizedBox.expand(
                      child: CustomPaint(
                          painter: _ArcPainter(
                              value: 1.0,
                              color: Color(0xFFDDF3EE),
                              strokeWidth: 16))),
                  SizedBox.expand(
                      child: CustomPaint(
                          painter: _ArcPainter(
                              value: _ringAnim.value,
                              color: kTeal,
                              strokeWidth: 16))),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    Text('$score',
                        style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w900,
                            color: kTeal,
                            height: 1)),
                    const SizedBox(height: 4),
                    const Text('OPTIMAL',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: kTextGrey,
                            letterSpacing: 2)),
                  ]),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }

  // ── Medicine Reminder ────────────────────
  Widget _buildMedicineReminder() {
    return _StaggerItem(
      controller: _staggerCtrl,
      index: 0,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: kCardBg,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: kTeal.withValues(alpha: 0.07),
                blurRadius: 16,
                offset: const Offset(0, 3))
          ],
        ),
        child: Row(children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
                color: kTeal,
                borderRadius: BorderRadius.circular(16)),
            child: const Center(
                child: Text('pill',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700))),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Lisinopril 10mg',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: kTextDark)),
                SizedBox(height: 3),
                Text('Take with water',
                    style: TextStyle(fontSize: 13, color: kTextGrey)),
              ],
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('14:00',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: kRed)),
            const SizedBox(height: 2),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                  color: kRed.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: const Text('IN 30 MINS',
                  style: TextStyle(
                      fontSize: 10,
                      color: kRed,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4)),
            ),
          ]),
        ]),
      ),
    );
  }

  // ── Quick Actions ────────────────────────
  Widget _buildQuickActions() {
   final actions = [
  (Icons.smart_toy_rounded, 'AI DOCTOR'),
  (Icons.document_scanner_rounded, 'SCANNER'),
  (Icons.restaurant_rounded, 'DIET PLAN'),
];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions',
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: kTextDark)),
        const SizedBox(height: 12),
        Row(
         children: List.generate(actions.length, (i) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: i < 2 ? 10 : 0),
                child: _StaggerItem(
                  controller: _staggerCtrl,
                  index: i + 1,
                  child: GestureDetector(
                    onTap: () {       
                      if (i == 0) {
                          ctrl.changeTab(2); // AI Doctor
                        } else if (i == 1) {
                          ctrl.changeTab(1); // Reports/Scanner
                        } else if (i == 2) {
                        Get.to(() => const DietDashboard());
                        }
                      },
                    child: _ActionTile(
                      icon: actions[i].$1,
                      label: actions[i].$2,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // ── Vitals ───────────────────────────────
  Widget _buildVitalsRow() {
    final vitals = [
      (Icons.directions_walk_rounded, '6.2K', 'STEPS', 0.62),
      (Icons.water_drop_rounded,      '1.2L', 'WATER', 0.48),
      (Icons.nightlight_round,        '7H',   'SLEEP', 0.875),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Today's Vitals",
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: kTextDark)),
        const SizedBox(height: 12),
        Row(
          children: List.generate(3, (i) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: i < 2 ? 10 : 0),
                child: _StaggerItem(
                  controller: _staggerCtrl,
                  index: i + 4,
                  child: _VitalCard(
                    icon: vitals[i].$1,
                    value: vitals[i].$2,
                    label: vitals[i].$3,
                    progress: vitals[i].$4,
                    ringCtrl: _ringCtrl,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════
//  ARC PAINTER
// ════════════════════════════════════════════
class _ArcPainter extends CustomPainter {
  const _ArcPainter({
    required this.value,
    required this.color,
    required this.strokeWidth,
  });
  final double value;
  final Color  color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color       = color
      ..strokeWidth = strokeWidth
      ..strokeCap   = StrokeCap.round
      ..style       = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    const startAngle = 135 * math.pi / 180;
    const totalSweep = 270 * math.pi / 180;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      totalSweep * value,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.value != value || old.color != color;
}

// ════════════════════════════════════════════
//  STAGGER ITEM
// ════════════════════════════════════════════
class _StaggerItem extends StatelessWidget {
  const _StaggerItem({
    required this.controller,
    required this.index,
    required this.child,
  });
  final AnimationController controller;
  final int    index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = (index * 0.1).clamp(0.0, 0.6);
    final end   = (start + 0.4).clamp(0.0, 1.0);

    final fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: controller,
        curve: Interval(start, end, curve: Curves.easeOut)));
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: controller,
        curve: Interval(start, end, curve: Curves.easeOutCubic)));

    return FadeTransition(
        opacity: fade,
        child: SlideTransition(position: slide, child: child));
  }
}

// ════════════════════════════════════════════
//  ACTION TILE
// ════════════════════════════════════════════
class _ActionTile extends StatefulWidget {
  const _ActionTile({required this.icon, required this.label});
  final IconData icon;
  final String   label;

  @override
  State<_ActionTile> createState() => _ActionTileState();
}

class _ActionTileState extends State<_ActionTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _tap;

  @override
  void initState() {
    super.initState();
    _tap = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 100),
        reverseDuration: const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _tap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _tap.forward(),
      onTapUp: (_) => _tap.reverse(),
      onTapCancel: () => _tap.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.93).animate(
            CurvedAnimation(parent: _tap, curve: Curves.easeIn)),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 22),
          decoration: BoxDecoration(
            color: kTealLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(widget.icon, color: kTeal, size: 28),
            const SizedBox(height: 8),
            Text(widget.label,
                style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: kTeal,
                    letterSpacing: 0.5)),
          ]),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════
//  VITAL CARD
// ════════════════════════════════════════════
class _VitalCard extends StatelessWidget {
  const _VitalCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.progress,
    required this.ringCtrl,
  });
  final IconData            icon;
  final String              value;
  final String              label;
  final double              progress;
  final AnimationController ringCtrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
              color: kTeal.withValues(alpha: 0.07),
              blurRadius: 14,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          width: 56,
          height: 48,
          child: AnimatedBuilder(
            animation: ringCtrl,
            builder: (_, __) => CustomPaint(
              painter: _ArcPainter(
                  value: ringCtrl.value * progress,
                  color: kTeal,
                  strokeWidth: 5),
              child: Center(child: Icon(icon, color: kTeal, size: 20)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(value,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: kTextDark)),
        const SizedBox(height: 3),
        Text(label,
            style: const TextStyle(
                fontSize: 10,
                color: kTextGrey,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8)),
      ]),
    );
  }
}