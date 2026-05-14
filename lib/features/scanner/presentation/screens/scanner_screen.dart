import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/scanner_controller.dart';

// ══════════════════════════════════
//  THEME CONSTANTS
// ══════════════════════════════════
const kTeal      = Color(0xFF1DB8A0);
const kTealDark  = Color(0xFF0D8C78);
const kTealLight = Color(0xFFE6F9F5);
const kBg        = Color(0xFFEDF8F5);
const kTextDark  = Color(0xFF0D2B24);
const kTextGrey  = Color(0xFF8FA8A2);
const kBlue      = Color(0xFF3B82F6);
const kRed       = Color(0xFFFF3B30);

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> 
    with SingleTickerProviderStateMixin {
  
  late final ScannerController ctrl;
  late AnimationController _scanAnimCtrl;
  late Animation<double> _scanLineAnim;

  @override
  void initState() {
    super.initState();
    
    // Safe controller initialization
    if (!Get.isRegistered<ScannerController>()) {
      Get.put(ScannerController());
    }
    ctrl = Get.find<ScannerController>();
    
    _scanAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
    
    _scanLineAnim = Tween<double>(begin: -100.0, end: 280.0).animate(
      CurvedAnimation(parent: _scanAnimCtrl, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _scanAnimCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leadingWidth: 56,
        leading: Container(
          margin: const EdgeInsets.only(left: 12),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: kTextDark, size: 24),
            onPressed: () => Get.back(),
          ),
        ),
        title: const Text(
          'Document Scanner',
          style: TextStyle(
            color: kTextDark, 
            fontWeight: FontWeight.w700, 
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(Icons.history_rounded, color: kTextGrey, size: 24),
          )
        ],
      ),

      body: Obx(() => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            
            // Scanner Viewfinder
            _buildScannerViewfinder(),

            const SizedBox(height: 28),

            // Status Card
            _buildStatusCard(ctrl),

            // ✅ FIX #1: controller → ctrl (Typo fixed!)
            // Action Button
            if (!ctrl.isScanning.value && ctrl.scannedResult.value.isEmpty) ...[
              const SizedBox(height: 20),
              _buildScanButton(),
            ],

            // Scanning Progress
            if (ctrl.isScanning.value) ...[
              const SizedBox(height: 16),
              _buildProgressWidget(),
            ],

            // ✅ FIX #2: controller → ctrl (Typo fixed!)
            // Result Display
            if (ctrl.scannedResult.value.isNotEmpty && !ctrl.isScanning.value) ...[
              const SizedBox(height: 12),
              _buildResultCard(ctrl),
            ],

            // History Section
            const SizedBox(height: 32),
            _buildHistorySection(),

          ],
        ),
      )),
    );
  }

  // ══════════════════════════════════
  //  SCANNER VIEWFINDER
  // ══════════════════════════════════
  Widget _buildScannerViewfinder() {
    return Container(
      width: double.infinity,
      height: 320,
      decoration: BoxDecoration(
        color: const Color(0xFF0D2B24),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: kBlue.withOpacity(0.15),
            blurRadius: 40,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: const Color(0xFF0D2B24).withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          alignment: Alignment.center,
          children: [
            
            // Background Grid Pattern
            CustomPaint(
              size: const Size(double.infinity, double.infinity),
              painter: _ScannerGridPainter(),
            ),

            // Animated Scan Line
            AnimatedBuilder(
              animation: _scanLineAnim,
              builder: (_, __) {
                return Positioned(
                  top: _scanLineAnim.value,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          kTeal.withOpacity(0.8),
                          kTeal,
                          kTeal.withOpacity(0.8),
                          Colors.transparent,
                        ],
                        stops: const [0, 0.25, 0.5, 0.75, 1],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: kTeal.withOpacity(0.4),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Corner Brackets
            const Positioned(top: 18, left: 18, child: _CornerBracket(topLeft: true)),
            const Positioned(top: 18, right: 18, child: _CornerBracket(topRight: true)),
            const Positioned(bottom: 18, left: 18, child: _CornerBracket(bottomLeft: true)),
            const Positioned(bottom: 18, right: 18, child: _CornerBracket(bottomRight: true)),

            // Center Content
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  ctrl.isScanning.value 
                    ? Icons.scanner_outlined 
                    : Icons.document_scanner_outlined,
                  color: kTeal.withOpacity(0.7),
                  size: 48,
                ),
                const SizedBox(height: 14),
                Text(
                  ctrl.isScanning.value 
                    ? 'Analyzing Document...' 
                    : 'Place Document Here',
                  style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedBuilder(
                  animation: _scanAnimCtrl,
                  builder: (_, __) {
                    final dots = '.' * (((_scanAnimCtrl.value * 10).floor() % 3) + 1);
                    return Text(
                      dots, 
                      style: TextStyle(color: kTeal.withOpacity(0.5), fontSize: 20)
                    );
                  }
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════
  //  STATUS CARD
  // ══════════════════════════════════
  Widget _buildStatusCard(ScannerController c) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kBlue.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: kBlue.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.auto_awesome, color: kBlue, size: 20),
                const SizedBox(height: 6),
                const Text('AI Analysis', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kTextDark)),
                const SizedBox(height: 2), 
                Text('Extracts text & finds patterns', style: const TextStyle(fontSize: 11, color: kTextGrey))
              ]
            ),
          )
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kTealLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: kTeal.withOpacity(0.15)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.security, color: kTeal, size: 20),
                const SizedBox(height: 6),
                const Text('Secure', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kTextDark)),
                const SizedBox(height: 2), 
                Text('Local processing only', style: const TextStyle(fontSize: 11, color: kTextGrey))
              ]
            ),
          )
        )
      ],
    );
  }

  // ══════════════════════════════════
  //  SCAN BUTTON
  // ══════════════════════════════════
  Widget _buildScanButton() {
    return GestureDetector(
      onTapDown: (_) {},
      onTapUp: (_) => ctrl.startScan(),
      child: Container(
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [kBlue, Color(0xFF2563EB)],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: kBlue.withOpacity(0.35),
              blurRadius: 16, 
              offset: const Offset(0, 6)
            ),
            BoxShadow(
              color: kBlue.withOpacity(0.1),
              blurRadius: 4, 
              offset: const Offset(0, 2)
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt_rounded, color: Colors.white, size: 24),
            SizedBox(width: 10),
            Text(
              'Start Scanning', 
              style: TextStyle(
                color: Colors.white, 
                fontWeight: FontWeight.w700, 
                fontSize: 17, 
                letterSpacing: -0.3
              )
            )
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════
  //  PROGRESS WIDGET
  // ══════════════════════════════════
  Widget _buildProgressWidget() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kBg, 
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kTeal.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 22, 
            height: 22, 
            child: CircularProgressIndicator(
              strokeWidth: 2.5, 
              valueColor: AlwaysStoppedAnimation<Color>(kTeal)
            )
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Processing document...', style: TextStyle(fontWeight: FontWeight.w600, color: kTextDark, fontSize: 13)),
                const SizedBox(height: 2), 
                Text('${(ctrl.scanProgress.value * 100).toInt()}% complete', style: TextStyle(fontSize: 11, color: kTeal))
              ]
            )
          )
        ]
      ),
    );
  }

  // ══════════════════════════════════
  //  RESULT CARD
  // ══════════════════════════════════
  Widget _buildResultCard(ScannerController c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12, 
            offset: const Offset(0, 4)
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1FAE5), 
                  shape: BoxShape.circle
                ),
                child: const Icon(Icons.check_circle_rounded, color: kTeal, size: 20)
              ),
              const SizedBox(width: 10), 
              const Text('Scan Complete', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kTextDark))
            ]
          ),
          const SizedBox(height: 14), 
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kBg, 
              borderRadius: BorderRadius.circular(12)
            ),
            child: Text(c.scannedResult.value, style: TextStyle(fontSize: 13, color: kTextGrey, height: 1.5))
          ),
          const SizedBox(height: 16), 
          SizedBox(
            width: double.infinity, 
            height: 48, 
            child: ElevatedButton.icon(
              onPressed: () => c.resetScan(), 
              icon: const Icon(Icons.refresh_rounded, size: 18), 
              label: const Text('Scan New Document', style: TextStyle(fontWeight: FontWeight.w600)), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, 
                foregroundColor: kTeal, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), 
                side: const BorderSide(color: kTeal)
              )
            )
          )
        ]
      ),
    );
  }

  // ══════════════════════════════════
  //  HISTORY SECTION
  // ══════════════════════════════════
  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recent Scans', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kTextDark)),
        const SizedBox(height: 12),
        
        // History Item 1
        _buildHistoryItem(0, Icons.description, 'Lab_Report.pdf', true),
        
        // History Item 2
        _buildHistoryItem(1, Icons.image, 'XRay_Scan.jpg', false),
        
        // History Item 3
        _buildHistoryItem(2, Icons.picture_as_pdf, 'Prescription.png', false),
      ],
    );
  }
  
  Widget _buildHistoryItem(int index, IconData iconData, String title, bool isHighlighted) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.08))
      ),
      child: Row(
        children: [
          Container(
            width: 42, 
            height: 42, 
            decoration: BoxDecoration(
              color: isHighlighted ? kTealLight : kBg, 
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isHighlighted ? kTeal : Colors.transparent, 
                width: 1
              )
            ),
            child: Center(child: Icon(iconData, color: isHighlighted ? kTeal : kTextGrey, size: 20))
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: kTextDark)),
              const SizedBox(height: 2), 
              Text('${DateTime.now().day}/${DateTime.now().month}', style: const TextStyle(fontSize: 11, color: kTextGrey))
            ]
          )),
          const Icon(Icons.chevron_right_rounded, color: kTextGrey)
        ]
      ),
    );
  }
}

// ══════════════════════════════════
//  CORNER BRACKET WIDGET
// ══════════════════════════════════
class _CornerBracket extends StatelessWidget {
  const _CornerBracket({
    this.topLeft = false, 
    this.topRight = false, 
    this.bottomLeft = false, 
    this.bottomRight = false
  });
  
  final bool topLeft, topRight, bottomLeft, bottomRight;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(24, 24), 
      painter: _CornerPainter(
        drawTopLeft: topLeft, 
        drawTopRight: topRight, 
        drawBottomLeft: bottomLeft, 
        drawBottomRight: bottomRight
      )
    );
  }
}

class _CornerPainter extends CustomPainter {
  _CornerPainter({
    required this.drawTopLeft, 
    required this.drawTopRight, 
    required this.drawBottomLeft, 
    required this.drawBottomRight
  });
  
  final bool drawTopLeft, drawTopRight, drawBottomLeft, drawBottomRight;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kTeal
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    
    const l = 16.0;
    
    if (drawTopLeft) { 
      canvas.drawLine(const Offset(0, l), Offset.zero, paint); 
      canvas.drawLine(const Offset(l, 0), Offset.zero, paint); 
    }
    if (drawTopRight) { 
      canvas.drawLine(Offset(size.width - l, 0), Offset(size.width, 0), paint); 
      canvas.drawLine(Offset(size.width, l), Offset(size.width, 0), paint); 
    }
    if (drawBottomLeft) { 
      canvas.drawLine(Offset(0, size.height - l), Offset(0, size.height), paint); 
      canvas.drawLine(Offset(l, size.height), Offset(0, size.height), paint); 
    }
    if (drawBottomRight) { 
      canvas.drawLine(Offset(size.width - l, size.height), Offset(size.width, size.height), paint); 
      canvas.drawLine(Offset(size.width, size.height - l), Offset(size.width, size.height), paint); 
    }
  }
  
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// ══════════════════════════════════
//  GRID PATTERN PAINTER
// ══════════════════════════════════
class _ScannerGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 1;
    
    for(double y = 0; y < size.height; y += 25) { 
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint); 
    }
    for(double x = 0; x < size.width; x += 25) { 
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint); 
    }
  }
  
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}