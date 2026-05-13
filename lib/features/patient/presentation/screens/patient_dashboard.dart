// lib/features/patient/presentation/screens/patient_dashboard.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controller/patient_controller.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _orbitController;
  late AnimationController _staggerController;
  late AnimationController _sosController;

  late Animation<double> _pulseAnim;
  late Animation<double> _orbitAnim;
  late Animation<double> _sosScale;

  final List<Animation<double>> _cardAnims = [];
  int _selectedNav = 0;

  @override
  void initState() {
    super.initState();
    Get.put(PatientController());

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _sosController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _orbitAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _orbitController, curve: Curves.linear),
    );

    _sosScale = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _sosController, curve: Curves.easeInOut),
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
      _cardAnims.add(CurvedAnimation(parent: _staggerController, curve: i));
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _orbitController.dispose();
    _staggerController.dispose();
    _sosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FBF7),
      extendBody: true,
      body: Stack(
        children: [
          // ── Atmospheric orbs ──
          Positioned(
            top: -size.height * 0.06,
            right: -size.width * 0.2,
            child: _Orb(
                size: size.width * 0.7,
                color: const Color(0xFF00C9A7)),
          ),
          Positioned(
            bottom: size.height * 0.12,
            left: -size.width * 0.25,
            child: _Orb(
                size: size.width * 0.6,
                color: const Color(0xFF006B58)),
          ),

          // ── Main scroll ──
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildHeader(),
                        const SizedBox(height: 24),
                        _buildHealthScoreCard(size),
                        const SizedBox(height: 22),
                        _buildVitalsRow(),
                        const SizedBox(height: 22),
                        _buildAiInsightCard(),
                        const SizedBox(height: 18),
                        _buildMedicationCard(),
                        const SizedBox(height: 24),
                        _buildSectionTitle('Quick Actions'),
                        const SizedBox(height: 14),
                        _buildQuickActionsGrid(),
                        const SizedBox(height: 22),
                        _buildSectionTitle('Upcoming'),
                        const SizedBox(height: 14),
                        _buildUpcomingCard(),
                        const SizedBox(height: 22),
                        _buildSOSButton(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // ── Bottom Nav ──
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─────────────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────────────
  Widget _buildHeader() {
    return _fadeSlide(
      0,
      Row(
        children: [
          // Avatar
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C9A7).withOpacity(0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning 👋',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Rahul Sharma',
                  style: GoogleFonts.epilogue(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF006B58),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // Notification bell
          _glassContainer(
            padding: const EdgeInsets.all(10),
            child: Stack(
              children: [
                const Icon(Icons.notifications_outlined,
                    color: Color(0xFF006B58), size: 22),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFF6B6B),
                    ),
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
  // HEALTH SCORE CARD — Big ring
  // ─────────────────────────────────────────────
  Widget _buildHealthScoreCard(Size size) {
    return _fadeSlide(
      1,
      _glassContainer(
        padding: const EdgeInsets.all(22),
        borderRadius: 28,
        child: Row(
          children: [
            // Arc ring
            AnimatedBuilder(
              animation: Listenable.merge([_pulseAnim, _orbitAnim]),
              builder: (context, _) {
                return SizedBox(
                  width: 110,
                  height: 110,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer ring
                      Transform.rotate(
                        angle: _orbitAnim.value * 0.3,
                        child: CustomPaint(
                          size: const Size(110, 110),
                          painter: _ArcRingPainter(
                            progress: 0.78,
                            trackColor:
                                const Color(0xFF006B58).withOpacity(0.1),
                            progressColor: const Color(0xFF00C9A7),
                            strokeWidth: 9,
                          ),
                        ),
                      ),
                      // Score
                      Transform.scale(
                        scale: _pulseAnim.value,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '78',
                              style: GoogleFonts.epilogue(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF006B58),
                                height: 1,
                              ),
                            ),
                            Text(
                              'Score',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: const Color(0xFF006B58)
                                    .withOpacity(0.55),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(width: 22),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _glassContainer(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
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
                        const SizedBox(width: 5),
                        Text(
                          'Good Health',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006B58),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'AI Health Score',
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF006B58),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Based on vitals, activity\n& sleep patterns',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF006B58).withOpacity(0.6),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.78,
                      backgroundColor:
                          const Color(0xFF006B58).withOpacity(0.1),
                      valueColor: const AlwaysStoppedAnimation(
                          Color(0xFF00C9A7)),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // VITALS ROW
  // ─────────────────────────────────────────────
  Widget _buildVitalsRow() {
    final vitals = [
      (Icons.favorite_rounded, '98', 'bpm', 'Heart',
          const Color(0xFFFF6B6B)),
      (Icons.water_drop_rounded, '2.1', 'L', 'Water',
          const Color(0xFF0EA5E9)),
      (Icons.bedtime_rounded, '7.2', 'hrs', 'Sleep',
          const Color(0xFF8B5CF6)),
    ];

    return _fadeSlide(
      2,
      Row(
        children: vitals.asMap().entries.map((entry) {
          final i = entry.key;
          final v = entry.value;
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: i < 2 ? 12 : 0),
              child: _glassContainer(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: v.$5.withOpacity(0.12),
                      ),
                      child:
                          Icon(v.$1, color: v.$5, size: 18),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: v.$2,
                            style: GoogleFonts.epilogue(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF006B58),
                            ),
                          ),
                          TextSpan(
                            text: ' ${v.$3}',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: const Color(0xFF006B58)
                                  .withOpacity(0.5),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      v.$4,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: const Color(0xFF006B58).withOpacity(0.55),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // AI INSIGHT CARD
  // ─────────────────────────────────────────────
  Widget _buildAiInsightCard() {
    return _fadeSlide(
      3,
      _glassContainer(
        padding: const EdgeInsets.all(18),
        borderRadius: 24,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00C9A7).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  color: Colors.white, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'AI Health Insight',
                        style: GoogleFonts.epilogue(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF006B58),
                        ),
                      ),
                      const Spacer(),
                      _glassContainer(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        child: Text(
                          'Today',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF006B58)
                                .withOpacity(0.6),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Sleep improved by 14% this week. Keep hydrating & continue yoga sessions.',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF006B58).withOpacity(0.65),
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // MEDICATION CARD
  // ─────────────────────────────────────────────
  Widget _buildMedicationCard() {
    return _fadeSlide(
      4,
      _glassContainer(
        padding: const EdgeInsets.all(18),
        borderRadius: 24,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFFB794F4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.medication_rounded,
                  color: Colors.white, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Medication Reminder',
                    style: GoogleFonts.epilogue(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF006B58),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Vitamin D supplement at 08:00 PM today',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF006B58).withOpacity(0.65),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFFB794F4)],
                ),
              ),
              child: Text(
                '8 PM',
                style: GoogleFonts.epilogue(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.epilogue(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF006B58),
          ),
        ),
        Text(
          'See All',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF00C9A7),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // QUICK ACTIONS GRID
  // ─────────────────────────────────────────────
  Widget _buildQuickActionsGrid() {
    final actions = [
      (Icons.psychology_rounded, 'AI Doctor', const Color(0xFF006B58),
          const Color(0xFF00C9A7)),
      (Icons.document_scanner_rounded, 'Scan Report',
          const Color(0xFF0EA5E9), const Color(0xFF38BDF8)),
      (Icons.video_call_rounded, 'Consult', const Color(0xFF8B5CF6),
          const Color(0xFFB794F4)),
      (Icons.restaurant_rounded, 'Diet Plan', const Color(0xFFFF9F43),
          const Color(0xFFFFBE76)),
      (Icons.self_improvement_rounded, 'Yoga', const Color(0xFF10B981),
          const Color(0xFF34D399)),
      (Icons.water_drop_rounded, 'Water', const Color(0xFF3B82F6),
          const Color(0xFF60A5FA)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.9,
      ),
      itemCount: actions.length,
      itemBuilder: (context, i) {
        final a = actions[i];
        return GestureDetector(
          onTap: () {},
          child: _glassContainer(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      colors: [a.$3, a.$4],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: a.$3.withOpacity(0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(a.$1, color: Colors.white, size: 22),
                ),
                const SizedBox(height: 10),
                Text(
                  a.$2,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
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
  // UPCOMING CARD
  // ─────────────────────────────────────────────
  Widget _buildUpcomingCard() {
    return _glassContainer(
      padding: const EdgeInsets.all(18),
      borderRadius: 24,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                colors: [Color(0xFF0EA5E9), Color(0xFF38BDF8)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0EA5E9).withOpacity(0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.calendar_today_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr. Priya Sharma',
                  style: GoogleFonts.epilogue(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006B58),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Cardiologist • Tomorrow 10:30 AM',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF006B58).withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
              ),
            ),
            child: Text(
              'Join',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SOS BUTTON
  // ─────────────────────────────────────────────
  Widget _buildSOSButton() {
    return AnimatedBuilder(
      animation: _sosScale,
      builder: (context, _) {
        return Transform.scale(
          scale: _sosScale.value,
          child: GestureDetector(
            onTap: () {
              HapticFeedback.heavyImpact();
              Get.to(() => const EmergencySOSScreen(),
                  transition: Transition.zoom);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF4444), Color(0xFFFF6B6B)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF4444).withOpacity(0.45),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                  const BoxShadow(
                    color: Colors.white24,
                    blurRadius: 8,
                    offset: Offset(-4, -4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // 3D top highlight
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 24,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(24)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withOpacity(0.2),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: const Icon(
                          Icons.emergency_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Emergency SOS',
                              style: GoogleFonts.epilogue(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Tap to alert emergency contacts',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  // BOTTOM NAV
  // ─────────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.favorite_rounded, 'Health'),
      (Icons.psychology_rounded, 'AI'),
      (Icons.calendar_month_rounded, 'Appts'),
      (Icons.person_rounded, 'Profile'),
    ];

    return Container(
      height: 78,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF006B58).withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final isActive = _selectedNav == i;

          return GestureDetector(
            onTap: () => setState(() => _selectedNav = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: isActive
                    ? const LinearGradient(
                        colors: [Color(0xFF006B58), Color(0xFF00C9A7)],
                      )
                    : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.$1,
                    color: isActive
                        ? Colors.white
                        : const Color(0xFF006B58).withOpacity(0.4),
                    size: 22,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.$2,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? Colors.white
                          : const Color(0xFF006B58).withOpacity(0.4),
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
  // FADE + SLIDE HELPER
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
        border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.2),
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
// EMERGENCY SOS SCREEN
// ─────────────────────────────────────────────
class EmergencySOSScreen extends StatelessWidget {
  const EmergencySOSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F5),
      body: Center(
        child: Text(
          'Emergency SOS',
          style: GoogleFonts.epilogue(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: const Color(0xFFFF4444),
          ),
        ),
      ),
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

class _ArcRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  const _ArcRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = progressColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ArcRingPainter old) => old.progress != progress;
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