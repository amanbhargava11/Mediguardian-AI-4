import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../reports/presentation/screens/reports_screen.dart';
import '../../../ai_chat/presentation/screens/ai_chat_screen.dart';
import '../../../patient/presentation/screens/patient_dashboard.dart';
import '../../../patient/presentation/screens/profile_screen.dart';
import '../../../diet/presentation/screens/diet_dashboard.dart';
import '../../../yoga/presentation/screens/yoga_screen.dart';
import '../../../scanner/presentation/screens/scanner_screen.dart';
import 'package:mediguardian_ai/core/services/user_service.dart';


// ════════════════════════════════════════════
//  THEME CONSTANTS
// ════════════════════════════════════════════
const kTeal      = Color(0xFF1DB8A0);
const kTealLight = Color(0xFFE6F9F5);
const kTealDark  = Color(0xFF0D8C78);
const kBg        = Color(0xFFEDF8F5);
const kCardBg    = Colors.white;
const kTextDark  = Color(0xFF0D2B24);
const kTextGrey  = Color(0xFF8FA8A2);
const kRed       = Color(0xFFFF3B30);
const kPurple    = Color(0xFF7C3AED);
const kOrange    = Color(0xFFFF6B35);
const kBlue      = Color(0xFF3B82F6);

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
  String userName = "User";

  Future<void> loadUserData() async {

  final userService = UserService();

  final userData = await userService.getUserData();

  if (userData != null) {
    setState(() {
      userName = userData['name'] ?? "User";
    });
  }
}
  late AnimationController _entryCtrl;
  late AnimationController _ringCtrl;
  late AnimationController _staggerCtrl;
  late AnimationController _pulseCtrl;
  late AnimationController _floatCtrl;
  late AnimationController _shimmerCtrl;

  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _ringAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;
  late Animation<double> _shimmerAnim;

  @override
  void initState() {
    
    super.initState();
    loadUserData();

    _entryCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(
        parent: _entryCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06), end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _entryCtrl, curve: Curves.easeOutCubic));

    _ringCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000));
    _ringAnim = Tween<double>(begin: 0, end: 0.94).animate(
        CurvedAnimation(parent: _ringCtrl, curve: Curves.easeOutCubic));

    _staggerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));

    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.92, end: 1.0).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _floatCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2500))
      ..repeat(reverse: true);
    _floatAnim = Tween<double>(begin: -6, end: 6).animate(
        CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut));

    _shimmerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat();
    _shimmerAnim = Tween<double>(begin: -1, end: 2).animate(
        CurvedAnimation(parent: _shimmerCtrl, curve: Curves.linear));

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
    _floatCtrl.dispose();
    _shimmerCtrl.dispose();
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
              color: kTeal.withValues(alpha: 0.15),
              blurRadius: 30,
              offset: const Offset(0, 8)),
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2)),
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
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? kTeal : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: sel
                    ? [
                        BoxShadow(
                          color: kTeal.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedScale(
                  scale: sel ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  child: Icon(items[i].$1,
                      color: sel ? Colors.white : kTextGrey,
                      size: 22),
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
          physics: const BouncingScrollPhysics(),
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
              _buildMainFeatures(),
              const SizedBox(height: 22),
              _buildAiBodyScanBanner(),
              const SizedBox(height: 22),
              _buildYogaSection(),
              const SizedBox(height: 22),
              _buildAddMealSection(),
              const SizedBox(height: 22),
              _buildVitalsRow(),
              const SizedBox(height: 22),
              _buildHealthInsights(),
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
        _ThreeDContainer(
          width: 48,
          height: 48,
          borderRadius: 24,
          color: kTealLight,
          shadowColor: kTeal,
          child: const Icon(Icons.person_rounded, color: kTeal, size: 26),
        ),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('MediGuardian AI',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kTeal,
                    letterSpacing: -0.3)),
            Text('Stay Healthy Today 💚',
                style: TextStyle(fontSize: 11, color: kTextGrey)),
          ],
        ),
        const Spacer(),
        _ThreeDIconButton(
          icon: Icons.notifications_rounded,
          color: kTealLight,
          iconColor: kTeal,
          onTap: () {},
          hasBadge: true,
        ),
        const SizedBox(width: 8),
        ScaleTransition(
          scale: _pulseAnim,
          child: _ThreeDContainer(
            width: 46,
            height: 46,
            borderRadius: 23,
            color: kTeal,
            shadowColor: kTeal,
            child: const Icon(Icons.wifi_tethering_rounded,
                color: Colors.white, size: 22),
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
    String greeting = 'Good Morning,';
    String emoji = '🌅';
    if (now.hour >= 12 && now.hour < 17) {
      greeting = 'Good Afternoon,';
      emoji = '☀️';
    }
    if (now.hour >= 17) {
      greeting = 'Good Evening,';
      emoji = '🌙';
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Text(dateStr,
            style: const TextStyle(
                fontSize: 13,
                color: kTextGrey,
                fontWeight: FontWeight.w500)),
        const SizedBox(width: 6),
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: kTealLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.verified_rounded, color: kTeal, size: 12),
            SizedBox(width: 3),
            Text('Monitored',
                style: TextStyle(
                    fontSize: 10,
                    color: kTeal,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      ]),
      const SizedBox(height: 6),
      Text('$greeting $emoji',
          style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: kTextDark,
              letterSpacing: -0.5,
              height: 1.1)),
      const SizedBox(height: 2),
      Text('$userName 👋',
          style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: kTeal,
              height: 1.1)),
      const SizedBox(height: 8),
      _buildStatusBanner(),
    ]);
  }

  Widget _buildStatusBanner() {
    return AnimatedBuilder(
      animation: _shimmerAnim,
      builder: (_, __) {
        return Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                kTeal.withValues(alpha: 0.08),
                kTeal.withValues(alpha: 0.15),
                kTeal.withValues(alpha: 0.08),
              ],
              stops: [
                (_shimmerAnim.value - 1).clamp(0.0, 1.0),
                _shimmerAnim.value.clamp(0.0, 1.0),
                (_shimmerAnim.value + 1).clamp(0.0, 1.0),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: kTeal.withValues(alpha: 0.2), width: 1),
          ),
          child: const Row(children: [
            Icon(Icons.shield_rounded, color: kTeal, size: 18),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Your health is continuously monitored and stable.',
                style: TextStyle(
                    fontSize: 12,
                    color: kTextDark,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ]),
        );
      },
    );
  }

  // ── Health Score Card ────────────────────
  Widget _buildHealthScoreCard() {
    return _StaggerItem(
      controller: _staggerCtrl,
      index: 0,
      child: Transform(
        transform: Matrix4.identity()..setEntry(3, 2, 0.001),
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Color(0xFFF0FDF9)],
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                  color: kTeal.withValues(alpha: 0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10)),
              BoxShadow(
                  color: kTeal.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2)),
              const BoxShadow(
                  color: Colors.white,
                  blurRadius: 10,
                  offset: Offset(-4, -4)),
            ],
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kTeal, kTealDark],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: kTeal.withValues(alpha: 0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: const Icon(Icons.favorite_rounded,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI Health Score',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: kTextDark)),
                      Text('Based on your biometrics',
                          style:
                              TextStyle(fontSize: 12, color: kTextGrey)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        color: kTealLight,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.trending_up_rounded,
                              color: kTeal, size: 16),
                          SizedBox(width: 4),
                          Text('+8%',
                              style: TextStyle(
                                  color: kTeal,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                        ]),
                  ),
                ]),
                const SizedBox(height: 24),

                // Animated arc ring with float effect
                Center(
                  child: AnimatedBuilder(
                    animation: _ringAnim,
                    builder: (_, __) {
                      final score =
                          (_ringAnim.value / 0.94 * 94).round();
                      return AnimatedBuilder(
                        animation: _floatAnim,
                        builder: (_, __) {
                          return Transform.translate(
                            offset:
                                Offset(0, _floatAnim.value * 0.3),
                            child: SizedBox(
                              width: 200,
                              height: 200,
                              child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Outer glow
                                    Container(
                                      width: 180,
                                      height: 180,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: kTeal.withValues(
                                                alpha: 0.1 *
                                                    _ringAnim.value),
                                            blurRadius: 30,
                                            spreadRadius: 10,
                                          )
                                        ],
                                      ),
                                    ),
                                    // Background arc
                                    const SizedBox.expand(
                                        child: CustomPaint(
                                            painter: _ArcPainter(
                                                value: 1.0,
                                                color:
                                                    Color(0xFFDDF3EE),
                                                strokeWidth: 18))),
                                    // Progress arc
                                    SizedBox.expand(
                                        child: CustomPaint(
                                            painter: _ArcPainter(
                                                value: _ringAnim.value,
                                                color: kTeal,
                                                strokeWidth: 18))),
                                    // Center content
                                    Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ShaderMask(
                                            shaderCallback: (bounds) =>
                                                const LinearGradient(
                                              colors: [kTeal, kTealDark],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ).createShader(bounds),
                                            child: Text('$score',
                                                style: const TextStyle(
                                                    fontSize: 60,
                                                    fontWeight:
                                                        FontWeight.w900,
                                                    color: Colors.white,
                                                    height: 1)),
                                          ),
                                          const Text('/100',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: kTextGrey,
                                                  fontWeight:
                                                      FontWeight.w600)),
                                          const SizedBox(height: 4),
                                          Container(
                                            padding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 3),
                                            decoration: BoxDecoration(
                                              color: kTealLight,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      8),
                                            ),
                                            child: const Text('OPTIMAL',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight:
                                                        FontWeight.w800,
                                                    color: kTeal,
                                                    letterSpacing: 2)),
                                          ),
                                        ]),
                                  ]),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
                // Stats row
                Row(children: [
                  _buildMiniStat('❤️', '72', 'BPM'),
                  _buildMiniStatDivider(),
                  _buildMiniStat('🩸', '120/80', 'BP'),
                  _buildMiniStatDivider(),
                  _buildMiniStat('🌡️', '98.6°', 'TEMP'),
                  _buildMiniStatDivider(),
                  _buildMiniStat('💧', '98%', 'SPO2'),
                ]),
              ]),
        ),
      ),
    );
  }

  Widget _buildMiniStat(String emoji, String value, String label) {
    return Expanded(
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: kTextDark)),
        Text(label,
            style: const TextStyle(
                fontSize: 9,
                color: kTextGrey,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5)),
      ]),
    );
  }

  Widget _buildMiniStatDivider() {
    return Container(
      height: 36,
      width: 1,
      color: kTeal.withValues(alpha: 0.15),
    );
  }

  // ── Medicine Reminder ────────────────────
  Widget _buildMedicineReminder() {
    return _StaggerItem(
      controller: _staggerCtrl,
      index: 1,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFFFF5F5)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: kRed.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 6)),
            const BoxShadow(
                color: Colors.white,
                blurRadius: 8,
                offset: Offset(-3, -3)),
          ],
        ),
        child: Column(children: [
          Row(children: [
            const Icon(Icons.alarm_rounded, color: kRed, size: 16),
            const SizedBox(width: 6),
            const Text('MEDICINE REMINDER',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: kRed,
                    letterSpacing: 1)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                  color: kRed.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: const Text('UPCOMING',
                  style: TextStyle(
                      fontSize: 9,
                      color: kRed,
                      fontWeight: FontWeight.w700)),
            ),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            // 3D Pill icon
            Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(-0.2),
              alignment: Alignment.center,
              child: Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [kTeal, kTealDark],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: kTeal.withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(4, 6),
                      )
                    ]),
                child: const Center(
                    child:
                        Text('💊', style: TextStyle(fontSize: 26))),
              ),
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
                  Text('Take with water • 1 tablet',
                      style: TextStyle(
                          fontSize: 13, color: kTextGrey)),
                ],
              ),
            ),
            Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('14:00',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: kRed)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: kRed,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: kRed.withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ]),
                    child: const Text('IN 30 MINS',
                        style: TextStyle(
                            fontSize: 9,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4)),
                  ),
                ]),
          ]),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kTeal, kTealDark],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: kTeal.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Center(
                child: Text('✓  Mark as Taken',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  // ── Main Features Grid ───────────────────
  Widget _buildMainFeatures() {
    final features = [
      _FeatureItem(
        Icons.smart_toy_rounded,
        'AI Doctor',
        kTeal,
        kTealLight,
        'Chat now',
        () => ctrl.changeTab(2),
      ),
      _FeatureItem(
        Icons.document_scanner_rounded,
        'Scanner',
        kBlue,
        const Color(0xFFEFF6FF),
        'Scan doc',
        () => Get.snackbar(
          'Scanner',
          'Opening Scanner...',
          backgroundColor: kBlue,
          colorText: Colors.white,
        ),
      ),
      _FeatureItem(
        Icons.bar_chart_rounded,
        'Reports',
        kPurple,
        const Color(0xFFF5F3FF),
        'View all',
        () => ctrl.changeTab(1),
      ),
      _FeatureItem(
        Icons.coronavirus_rounded,
        'Infection\nAnalysis',
        kOrange,
        const Color(0xFFFFF7ED),
        'Analyze',
        () => Get.snackbar(
          'Infection Analysis',
          'Opening Analysis...',
          backgroundColor: kOrange,
          colorText: Colors.white,
        ),
      ),
    ];

    return _StaggerItem(
      controller: _staggerCtrl,
      index: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Access',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: kTextDark)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.55,
            children: features
                .map((f) => _FeatureTile3D(feature: f))
                .toList(),
          ),
        ],
      ),
    );
  }

  // ── AI Body Scan Banner ──────────────────
  Widget _buildAiBodyScanBanner() {
    return _StaggerItem(
      controller: _staggerCtrl,
      index: 3,
      child: GestureDetector(
        onTap: () => ctrl.changeTab(2),
        child: AnimatedBuilder(
          animation: _floatAnim,
          builder: (_, __) {
            return Transform.translate(
              offset: Offset(0, _floatAnim.value * 0.2),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0D2B24), Color(0xFF1DB8A0)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: kTeal.withValues(alpha: 0.4),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                    BoxShadow(
                      color: kTealDark.withValues(alpha: 0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('✨ NEW FEATURE',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1)),
                        ),
                        const SizedBox(height: 10),
                        const Text('AI Body\nScan',
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1.1)),
                        const SizedBox(height: 8),
                        const Text(
                            'Full body health analysis\nusing AI in seconds',
                            style: TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                                height: 1.4)),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withValues(alpha: 0.15),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ],
                          ),
                          child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Start Scan',
                                    style: TextStyle(
                                        color: kTeal,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13)),
                                SizedBox(width: 6),
                                Icon(Icons.arrow_forward_rounded,
                                    color: kTeal, size: 16),
                              ]),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Scan Visual
                  SizedBox(
                    width: 110,
                    height: 150,
                    child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: _shimmerCtrl,
                            builder: (_, __) {
                              return CustomPaint(
                                size: const Size(110, 150),
                                painter: _ScanLinePainter(
                                  progress: _shimmerCtrl.value,
                                ),
                              );
                            },
                          ),
                          Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 55,
                                height: 55,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white
                                      .withValues(alpha: 0.1),
                                  border: Border.all(
                                    color: Colors.white
                                        .withValues(alpha: 0.3),
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.accessibility_new_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children:
                                    List.generate(3, (i) {
                                  return AnimatedBuilder(
                                    animation: _pulseCtrl,
                                    builder: (_, __) {
                                      final delay = i * 0.33;
                                      final val = ((_pulseCtrl
                                                      .value -
                                                  delay) %
                                              1.0)
                                          .abs();
                                      return Container(
                                        margin: const EdgeInsets
                                            .symmetric(
                                            horizontal: 2),
                                        width: 6,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white
                                              .withValues(
                                                  alpha: val),
                                        ),
                                      );
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                        ]),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    );
  }

  // ── Yoga Section ─────────────────────────
  Widget _buildYogaSection() {
    final poses = [
      ('🧘', 'Morning\nFlow', '15 min', kPurple),
      ('🌿', 'Breathing\nExercise', '10 min', kTeal),
      ('🏃', 'Stretch\nRoutine', '20 min', kOrange),
    ];

    return _StaggerItem(
      controller: _staggerCtrl,
      index: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Text('Yoga & Wellness',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: kTextDark)),
            const Spacer(),
            GestureDetector(
              onTap: () => Get.snackbar(
                'Yoga',
                'Opening Yoga sessions...',
                backgroundColor: kPurple,
                colorText: Colors.white,
              ),
              child: const Text('See All →',
                  style: TextStyle(
                      fontSize: 13,
                      color: kTeal,
                      fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 12),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: poses.length,
              itemBuilder: (_, i) {
                final p = poses[i];
                final pColor = p.$4;
                return GestureDetector(
                  onTap: () => Get.snackbar(
                    'Yoga',
                    'Opening ${p.$1} session...',
                    backgroundColor: pColor,
                    colorText: Colors.white,
                  ),
                  child: AnimatedBuilder(
                    animation: _floatAnim,
                    builder: (_, __) {
                      final direction = (i % 2 == 0) ? 1.0 : -1.0;
                      return Transform.translate(
                        offset: Offset(
                            0, _floatAnim.value * direction * 0.3),
                        child: Container(
                          width: 130,
                          margin: EdgeInsets.only(
                              right: i < 2 ? 12 : 0),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                pColor.withValues(alpha: 0.12),
                                pColor.withValues(alpha: 0.06),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: pColor.withValues(alpha: 0.2),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    pColor.withValues(alpha: 0.12),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(p.$1,
                                  style: const TextStyle(
                                      fontSize: 32)),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(p.$2,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight:
                                              FontWeight.w800,
                                          color: pColor,
                                          height: 1.2)),
                                  const SizedBox(height: 4),
                                  Row(children: [
                                    const Icon(
                                        Icons.timer_rounded,
                                        size: 11,
                                        color: kTextGrey),
                                    const SizedBox(width: 3),
                                    Text(p.$3,
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color: kTextGrey,
                                            fontWeight:
                                                FontWeight.w500)),
                                  ]),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Add Meal Section ─────────────────────
  Widget _buildAddMealSection() {
    final meals = [
      ('🌅', 'Breakfast', '320 kcal', '8:00 AM', kOrange, true),
      ('☀️', 'Lunch', '540 kcal', '1:00 PM', kTeal, true),
      ('🌙', 'Dinner', 'Not logged', '7:00 PM', kPurple, false),
    ];

    return _StaggerItem(
      controller: _staggerCtrl,
      index: 5,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: kCardBg,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
                color: kTeal.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 6)),
            const BoxShadow(
                color: Colors.white,
                blurRadius: 8,
                offset: Offset(-3, -3)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: kOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.restaurant_rounded,
                    color: kOrange, size: 20),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Today's Diet",
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: kTextDark)),
                  Text('1,840 / 2,200 kcal',
                      style:
                          TextStyle(fontSize: 12, color: kTextGrey)),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Get.to(() => const DietDashboard()),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [kOrange, Color(0xFFFF8C00)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: kOrange.withValues(alpha: 0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: const Text('+ Add Meal',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
            const SizedBox(height: 16),

            // Calorie progress bar
            Column(children: [
              Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Daily Calories',
                        style: TextStyle(
                            fontSize: 12,
                            color: kTextGrey,
                            fontWeight: FontWeight.w500)),
                    Text('84%',
                        style: TextStyle(
                            fontSize: 12,
                            color: kOrange,
                            fontWeight: FontWeight.w700)),
                  ]),
              const SizedBox(height: 6),
              AnimatedBuilder(
                animation: _ringCtrl,
                builder: (_, __) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _ringCtrl.value * 0.84,
                      backgroundColor:
                          kOrange.withValues(alpha: 0.1),
                      valueColor:
                          const AlwaysStoppedAnimation(kOrange),
                      minHeight: 8,
                    ),
                  );
                },
              ),
            ]),

            const SizedBox(height: 16),

            // Meal rows
            ...meals.map((m) {
              final mColor  = m.$5;
              final isLogged = m.$6;
              return GestureDetector(
                onTap: () =>
                    Get.to(() => const DietDashboard()),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isLogged
                        ? mColor.withValues(alpha: 0.06)
                        : const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isLogged
                          ? mColor.withValues(alpha: 0.2)
                          : Colors.grey.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Row(children: [
                    Text(m.$1,
                        style:
                            const TextStyle(fontSize: 24)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(m.$2,
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: kTextDark)),
                          Text(m.$4,
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: kTextGrey)),
                        ],
                      ),
                    ),
                    if (isLogged)
                      Text(m.$3,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: mColor))
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: mColor.withValues(alpha: 0.1),
                          borderRadius:
                              BorderRadius.circular(8),
                        ),
                        child: Text('+ Log',
                            style: TextStyle(
                                fontSize: 12,
                                color: mColor,
                                fontWeight: FontWeight.w700)),
                      ),
                  ]),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ── Vitals ───────────────────────────────
  Widget _buildVitalsRow() {
    final vitals = [
      (Icons.directions_walk_rounded, '6.2K', 'STEPS', 0.62, kTeal),
      (Icons.water_drop_rounded, '1.2L', 'WATER', 0.48, kBlue),
      (Icons.nightlight_round, '7H', 'SLEEP', 0.875, kPurple),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Today's Vitals",
            style: TextStyle(
                fontSize: 18,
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
                  index: i + 6,
                  child: _VitalCard3D(
                    icon: vitals[i].$1,
                    value: vitals[i].$2,
                    label: vitals[i].$3,
                    progress: vitals[i].$4,
                    color: vitals[i].$5,
                    ringCtrl: _ringCtrl,
                    floatCtrl: _floatCtrl,
                    isEvenIndex: i % 2 == 0,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // ── Health Insights ──────────────────────
  Widget _buildHealthInsights() {
    return _StaggerItem(
      controller: _staggerCtrl,
      index: 9,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('AI Insights',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: kTextDark)),
          const SizedBox(height: 12),
          _InsightCard(
            emoji: '💡',
            title: 'Hydration Alert',
            description:
                "You're 1.3L behind your water goal. Drink more water now!",
            color: kBlue,
          ),
          const SizedBox(height: 10),
          _InsightCard(
            emoji: '🧠',
            title: 'Sleep Pattern',
            description:
                'Great sleep streak! 7+ hours for 5 days. Keep it up!',
            color: kPurple,
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════
//  FEATURE ITEM MODEL
// ════════════════════════════════════════════
class _FeatureItem {
  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;
  final String subLabel;
  final VoidCallback onTap;

  const _FeatureItem(this.icon, this.label, this.color,
      this.bgColor, this.subLabel, this.onTap);
}

// ════════════════════════════════════════════
//  3D FEATURE TILE
// ════════════════════════════════════════════
class _FeatureTile3D extends StatefulWidget {
  const _FeatureTile3D({required this.feature});
  final _FeatureItem feature;

  @override
  State<_FeatureTile3D> createState() => _FeatureTile3DState();
}

class _FeatureTile3DState extends State<_FeatureTile3D>
    with SingleTickerProviderStateMixin {
  late AnimationController _tap;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _tap = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 120),
        reverseDuration: const Duration(milliseconds: 250));
  }

  @override
  void dispose() {
    _tap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _tap.forward();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _tap.reverse();
        widget.feature.onTap();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _tap.reverse();
      },
      child: AnimatedBuilder(
        animation: _tap,
        builder: (_, __) {
          final press = _tap.value;
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(press * 0.05)
              ..scale(1 - press * 0.04, 1 - press * 0.04, 1.0),

            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.feature.bgColor,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: widget.feature.color
                        .withValues(alpha: 0.2 - press * 0.1),
                    blurRadius: 16 - press * 8,
                    offset: Offset(0, 8 - press * 6),
                  ),
                  if (!_isPressed)
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.8),
                      blurRadius: 8,
                      offset: const Offset(-3, -3),
                    ),
                ],
                border: Border.all(
                  color:
                      widget.feature.color.withValues(alpha: 0.15),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.feature.color,
                          widget.feature.color
                              .withValues(alpha: 0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: widget.feature.color
                              .withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Icon(widget.feature.icon,
                        color: Colors.white, size: 22),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.feature.label,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: widget.feature.color,
                              height: 1.2)),
                      const SizedBox(height: 2),
                      Text(widget.feature.subLabel,
                          style: const TextStyle(
                              fontSize: 10,
                              color: kTextGrey,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ════════════════════════════════════════════
//  THREE-D CONTAINER
// ════════════════════════════════════════════
class _ThreeDContainer extends StatelessWidget {
  const _ThreeDContainer({
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.color,
    required this.shadowColor,
    required this.child,
  });

  final double width;
  final double height;
  final double borderRadius;
  final Color color;
  final Color shadowColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: shadowColor.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          const BoxShadow(
            color: Colors.white,
            blurRadius: 6,
            offset: Offset(-2, -2),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ════════════════════════════════════════════
//  THREE-D ICON BUTTON
// ════════════════════════════════════════════
class _ThreeDIconButton extends StatefulWidget {
  const _ThreeDIconButton({
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
    this.hasBadge = false,
  });

  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;
  final bool hasBadge;

  @override
  State<_ThreeDIconButton> createState() => _ThreeDIconButtonState();
}

class _ThreeDIconButtonState extends State<_ThreeDIconButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 100));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          return Transform.scale(
            scale: 1 - _ctrl.value * 0.1,
            child: Stack(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color:
                          widget.iconColor.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                    const BoxShadow(
                      color: Colors.white,
                      blurRadius: 6,
                      offset: Offset(-2, -2),
                    ),
                  ],
                ),
                child: Icon(widget.icon,
                    color: widget.iconColor, size: 22),
              ),
              if (widget.hasBadge)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: kRed,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ]),
          );
        },
      ),
    );
  }
}

// ════════════════════════════════════════════
//  INSIGHT CARD
// ════════════════════════════════════════════
class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.emoji,
    required this.title,
    required this.description,
    required this.color,
  });

  final String emoji;
  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          const BoxShadow(
            color: Colors.white,
            blurRadius: 6,
            offset: Offset(-2, -2),
          ),
        ],
        border: Border.all(
          color: color.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
              child: Text(emoji,
                  style: const TextStyle(fontSize: 24))),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: color)),
              const SizedBox(height: 3),
              Text(description,
                  style: const TextStyle(
                      fontSize: 12,
                      color: kTextGrey,
                      height: 1.4)),
            ],
          ),
        ),
        Icon(Icons.arrow_forward_ios_rounded,
            size: 14, color: color),
      ]),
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
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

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
//  SCAN LINE PAINTER
// ════════════════════════════════════════════
class _ScanLinePainter extends CustomPainter {
  const _ScanLinePainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 8; i++) {
      final y = (size.height / 8) * i;
      final opacity =
          math.sin((progress * math.pi * 2) + (i * 0.5)).abs();
      linePaint.color =
          Colors.white.withValues(alpha: opacity * 0.3);
      canvas.drawLine(
          Offset(0, y), Offset(size.width, y), linePaint);
    }

    final beamY = size.height * progress;

    final beamPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
        Offset(0, beamY), Offset(size.width, beamY), beamPaint);

    final glowPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..maskFilter =
          const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawLine(
        Offset(0, beamY), Offset(size.width, beamY), glowPaint);

    final cornerPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const cs = 16.0;
    // Top-left
    canvas.drawLine(
        const Offset(0, cs), const Offset(0, 0), cornerPaint);
    canvas.drawLine(
        const Offset(0, 0), Offset(cs, 0), cornerPaint);
    // Top-right
    canvas.drawLine(Offset(size.width - cs, 0),
        Offset(size.width, 0), cornerPaint);
    canvas.drawLine(Offset(size.width, 0),
        Offset(size.width, cs), cornerPaint);
    // Bottom-left
    canvas.drawLine(Offset(0, size.height - cs),
        Offset(0, size.height), cornerPaint);
    canvas.drawLine(Offset(0, size.height),
        Offset(cs, size.height), cornerPaint);
    // Bottom-right
    canvas.drawLine(Offset(size.width - cs, size.height),
        Offset(size.width, size.height), cornerPaint);
    canvas.drawLine(Offset(size.width, size.height - cs),
        Offset(size.width, size.height), cornerPaint);
  }

  @override
  bool shouldRepaint(_ScanLinePainter old) =>
      old.progress != progress;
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
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = (index * 0.08).clamp(0.0, 0.6);
    final end = (start + 0.4).clamp(0.0, 1.0);

    final fade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: controller,
            curve:
                Interval(start, end, curve: Curves.easeOut)));
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: controller,
        curve: Interval(start, end,
            curve: Curves.easeOutCubic)));

    return FadeTransition(
        opacity: fade,
        child:
            SlideTransition(position: slide, child: child));
  }
}

// ════════════════════════════════════════════
//  3D VITAL CARD
// ════════════════════════════════════════════
class _VitalCard3D extends StatefulWidget {
  const _VitalCard3D({
    required this.icon,
    required this.value,
    required this.label,
    required this.progress,
    required this.color,
    required this.ringCtrl,
    required this.floatCtrl,
    required this.isEvenIndex,
  });

  final IconData icon;
  final String value;
  final String label;
  final double progress;
  final Color color;
  final AnimationController ringCtrl;
  final AnimationController floatCtrl;
  final bool isEvenIndex;

  @override
  State<_VitalCard3D> createState() => _VitalCard3DState();
}

class _VitalCard3DState extends State<_VitalCard3D>
    with SingleTickerProviderStateMixin {
  late AnimationController _tap;

  @override
  void initState() {
    super.initState();
    _tap = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 120));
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
      child: AnimatedBuilder(
        animation:
            Listenable.merge([_tap, widget.floatCtrl]),
        builder: (_, __) {
          final floatVal =
              (widget.floatCtrl.value * 2 - 1) * 4;
          final direction = widget.isEvenIndex ? 1.0 : -1.0;
          final press = _tap.value;

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..translate(0.0, floatVal * direction * 0.4, 0.0)
..scale(1 - press * 0.03, 1 - press * 0.03, 1.0),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  vertical: 18, horizontal: 10),
              decoration: BoxDecoration(
                color: kCardBg,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withValues(
                        alpha: 0.15 - press * 0.05),
                    blurRadius: 18 - press * 6,
                    offset: Offset(0, 8 - press * 4),
                  ),
                  BoxShadow(
                    color:
                        Colors.white.withValues(alpha: 0.8),
                    blurRadius: 8,
                    offset: const Offset(-3, -3),
                  ),
                ],
              ),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: AnimatedBuilder(
                        animation: widget.ringCtrl,
                        builder: (_, __) => Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(60, 60),
                              painter: _ArcPainter(
                                  value: 1.0,
                                  color: widget.color
                                      .withValues(
                                          alpha: 0.12),
                                  strokeWidth: 5),
                            ),
                            CustomPaint(
                              size: const Size(60, 60),
                              painter: _ArcPainter(
                                  value: widget.ringCtrl
                                          .value *
                                      widget.progress,
                                  color: widget.color,
                                  strokeWidth: 5),
                            ),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: widget.color
                                    .withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(widget.icon,
                                  color: widget.color,
                                  size: 18),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(widget.value,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: widget.color)),
                    const SizedBox(height: 3),
                    Text(widget.label,
                        style: const TextStyle(
                            fontSize: 9,
                            color: kTextGrey,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8)),
                  ]),
            ),
          );
        },
      ),
    );
  }
}