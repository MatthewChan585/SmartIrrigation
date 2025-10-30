import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';

import 'user_manager_screen.dart'; 
import 'api_screen.dart';
import 'sensor_screen.dart';
import 'manual_entry_screen.dart';
import 'agriculture_bot_screen.dart';
import 'farm_academy_screen.dart';
import 'photo_bot.dart';
import 'yield_analysis_screen.dart';
import 'garden_layout_planner.dart';
import 'farm_database_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Farm Irrigation',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          primary: Colors.green.shade700,
          secondary: Colors.lightGreen,
          error: Colors.red.shade700,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.notoSansTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),
        //Added a theme for the NavigationRail for consistent styling.
        navigationRailTheme: NavigationRailThemeData(
          backgroundColor: Colors.grey[50],
          selectedIconTheme: IconThemeData(color: Colors.green.shade800, size: 30),
          unselectedIconTheme: IconThemeData(color: Colors.grey.shade600, size: 30),
          // Using a smaller font size to ensure labels with two lines fit well.
          selectedLabelTextStyle: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold, fontSize: 11),
          unselectedLabelTextStyle: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          indicatorColor: Colors.green.shade100,
          //Set labelType to 'all' to ensure captions are always visible under icons.
          labelType: NavigationRailLabelType.all,
        )
      ),
      home: const SplashScreen(),
    );
  }
}

// --- Splash Screen ---

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward().then((_) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const OpeningScreen()),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(scale: _scaleAnimation.value, child: child);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const MascotWidget(isAnimated: true, size: 120),
              const SizedBox(height: 20),
              Text(
                'Smart Farm Irrigation',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Mascot Widget & Tip Logic---
class SpeechBubble extends StatelessWidget {
  final String tip;
  const SpeechBubble({super.key, required this.tip});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: SpeechBubblePainter(),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 200),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Text(
          tip,
          style: const TextStyle(color: Colors.black87, fontSize: 14),
          textAlign: TextAlign.center,
          softWrap: true,
        ),
      ),
    );
  }
}

class SpeechBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final path = Path();
    
    final rrect = RRect.fromLTRBAndCorners(
      0, 0, size.width, size.height - 15,
      topLeft: const Radius.circular(12),
      topRight: const Radius.circular(12),
      bottomLeft: const Radius.circular(12),
      bottomRight: const Radius.circular(12),
    );

    path.addRRect(rrect);
    
    path.moveTo(size.width - 40, size.height - 15);
    path.quadraticBezierTo(
      size.width - 20, size.height - 5,
      size.width - 15, size.height + 5
    );
    path.quadraticBezierTo(
      size.width - 25, size.height - 5,
      size.width - 30, size.height - 15
    );
    
    canvas.drawShadow(path, Colors.black.withOpacity(0.3), 5.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MascotWidget extends StatefulWidget {
  final bool isAnimated;
  final double size;

  const MascotWidget({super.key, this.isAnimated = false, this.size = 60});

  @override
  State<MascotWidget> createState() => _MascotWidgetState();
}

class _MascotWidgetState extends State<MascotWidget> with TickerProviderStateMixin {
  late AnimationController _jiggleController;
  late Animation<double> _jiggleAnimation;
  late AnimationController _blinkController;
  late Timer _animationTimer;

  @override
  void initState() {
    super.initState();
    _jiggleController = AnimationController(duration: const Duration(milliseconds: 400), vsync: this);
    _jiggleAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _jiggleController, curve: Curves.elasticOut));
    _blinkController = AnimationController(duration: const Duration(milliseconds: 150), vsync: this);
    
    if (widget.isAnimated) {
      _animationTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
        if (mounted) {
          _blinkController.forward().then((_) => _blinkController.reverse());
          Future.delayed(const Duration(milliseconds: 500), () {
            if(mounted) _jiggleController.forward().then((_) => _jiggleController.reverse());
          });
        }
      });
    }
  }
  
  @override
  void dispose() {
    _jiggleController.dispose();
    _blinkController.dispose();
    if (widget.isAnimated) {
      _animationTimer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_jiggleController, _blinkController]),
      builder: (context, child) {
        final jiggleValue = sin(_jiggleAnimation.value * pi) * widget.size * 0.05;
        return Transform.translate(
          offset: Offset(0, -jiggleValue),
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: DeweyInAJarPainter(blinkProgress: _blinkController.value),
          ),
        );
      },
    );
  }
}

class DeweyInAJarPainter extends CustomPainter {
  final double blinkProgress;
  DeweyInAJarPainter({this.blinkProgress = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final jarPaint = Paint()..color = Colors.blue.shade50.withOpacity(0.5);
    final jarRimPaint = Paint()..color = Colors.blueGrey.shade200..style = PaintingStyle.stroke..strokeWidth = w * 0.05;
    final waterPaint = Paint()..color = Colors.lightBlue.withOpacity(0.3);

    final jarRect = Rect.fromPoints(Offset(w * 0.1, h * 0.2), Offset(w * 0.9, h * 0.9));
    canvas.drawRRect(RRect.fromRectAndRadius(jarRect, const Radius.circular(12)), jarPaint);
    canvas.drawRect(Rect.fromLTRB(w * 0.1, h * 0.4, w * 0.9, h*0.9), waterPaint);
    canvas.drawRect(Rect.fromLTRB(w * 0.05, h * 0.15, w * 0.95, h*0.25), jarPaint);
    canvas.drawRect(Rect.fromLTRB(w * 0.05, h * 0.15, w * 0.95, h*0.25), jarRimPaint);

    final deweySize = w * 0.5;
    final deweyLeft = w * 0.25;
    final deweyTop = h * 0.4;
    final deweyPaint = Paint()..style = PaintingStyle.fill;
    
    deweyPaint.color = Colors.lightBlue.shade300;
    canvas.drawCircle(Offset(deweyLeft + deweySize / 2, deweyTop + deweySize / 2), deweySize / 2, deweyPaint);

    final eyePaint = Paint()..color = Colors.white;
    final pupilPaint = Paint()..color = Colors.black;
    final eyeVerticalScale = 1.0 - blinkProgress;
    final eyeHeight = deweySize * 0.2 * eyeVerticalScale;

    canvas.drawOval(Rect.fromCenter(center: Offset(deweyLeft + deweySize * 0.35, deweyTop + deweySize * 0.45), width: deweySize * 0.2, height: eyeHeight), eyePaint);
    if(eyeVerticalScale > 0.1) canvas.drawCircle(Offset(deweyLeft + deweySize * 0.35, deweyTop + deweySize * 0.45), deweySize * 0.05, pupilPaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(deweyLeft + deweySize * 0.65, deweyTop + deweySize * 0.45), width: deweySize * 0.2, height: eyeHeight), eyePaint);
    if(eyeVerticalScale > 0.1) canvas.drawCircle(Offset(deweyLeft + deweySize * 0.65, deweyTop + deweySize * 0.45), deweySize * 0.05, pupilPaint);

    final smilePaint = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = deweySize * 0.04..strokeCap = StrokeCap.round;
    final smilePath = Path();
    smilePath.moveTo(deweyLeft + deweySize * 0.4, deweyTop + deweySize * 0.65);
    smilePath.quadraticBezierTo(deweyLeft + deweySize * 0.5, deweyTop + deweySize * 0.75, deweyLeft + deweySize * 0.6, deweyTop + deweySize * 0.65);
    canvas.drawPath(smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(covariant DeweyInAJarPainter oldDelegate) {
    return oldDelegate.blinkProgress != blinkProgress;
  }
}

enum UrgencyLevel { none, low, medium, high }

// --- Main Dashboard Screen  --- 

class OpeningScreen extends StatefulWidget {
  const OpeningScreen({super.key});

  @override
  OpeningScreenState createState() => OpeningScreenState();
}

class OpeningScreenState extends State<OpeningScreen> {
  // --- Statistic System Logic ---
  bool _isLoading = true;
  Map<String, dynamic>? _mostUrgentEvent;
  String _priorityMessage = "Welcome! Check your farm's status.";
  UrgencyLevel _urgencyLevel = UrgencyLevel.none;
  String? _speechBubbleTip;
  Timer? _speechBubbleTimer;
  bool _firstTimeVisit = true;

  @override
  void initState() {
    super.initState();
    _loadAndEvaluateHistory();
    _showIntroduction();
  }
  
  @override
  void dispose() {
    _speechBubbleTimer?.cancel();
    super.dispose();
  }

  void _showIntroduction() async {
    final prefs = await SharedPreferences.getInstance();
    final firstTime = prefs.getBool('first_time') ?? true;
    
    if (firstTime) {
      if (!mounted) return;
      setState(() {
        _speechBubbleTip = "Hi! I'm Dewey, your irrigation assistant. Let's get started!";
        _firstTimeVisit = true;
      });
      
      _speechBubbleTimer = Timer(const Duration(seconds: 6), () {
        if (mounted) setState(() => _speechBubbleTip = null);
        prefs.setBool('first_time', false);
      });
    }
  }

  void _handleMascotTap() {
    final List<String> tips = [
      "Watering early in the morning reduces evaporation!",
      "Check your soil moisture before watering to avoid over-saturating.",
      "Healthy soil means happy plants! Consider adding compost.",
    ];
    if (!mounted) return;
    setState(() {
      _speechBubbleTip = tips[Random().nextInt(tips.length)];
    });

    _speechBubbleTimer?.cancel();
    _speechBubbleTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _speechBubbleTip = null);
    });
  }

  Future<void> _loadAndEvaluateHistory() async {
    if(!mounted) return;
    setState(() => _isLoading = true);
    final allEvents = await UserInfoManager.getIrrigationHistory();
    _findMostUrgentEvent(allEvents);
    if (mounted) setState(() => _isLoading = false);
  }

  void _findMostUrgentEvent(List<Map<String, dynamic>> events) {
    if (events.isEmpty) {
      if(mounted) {
        setState(() {
          _mostUrgentEvent = null;
          _priorityMessage = "No irrigation data found. Add an event to begin.";
          _urgencyLevel = UrgencyLevel.low;
        });
      }
      return;
    }
    List<Map<String, dynamic>> scoredEvents = events.map((event) => {...event, 'urgencyScore': _getUrgencyScoreForEvent(event)}).toList();
    scoredEvents.sort((a, b) => (b['urgencyScore'] as int).compareTo(a['urgencyScore'] as int));
    final highestUrgencyEvent = scoredEvents.first;
    final score = highestUrgencyEvent['urgencyScore'] as int;
    if(mounted) {
      setState(() {
        _mostUrgentEvent = highestUrgencyEvent;
        if (score >= 80) {
          _urgencyLevel = UrgencyLevel.high;
        } else if (score >= 40) _urgencyLevel = UrgencyLevel.medium;
        else if (score > 0) _urgencyLevel = UrgencyLevel.low;
        else _urgencyLevel = UrgencyLevel.none;
        _priorityMessage = _generatePriorityMessage(highestUrgencyEvent, _urgencyLevel);
      });
    }
  }

  String _generatePriorityMessage(Map<String, dynamic> event, UrgencyLevel level) {
      final crop = event['crop'] ?? 'an entry';
      final source = event['source'] ?? 'data';
      final recommendation = (event['recommendation'] as String? ?? "").split('\n').first;
      if (level == UrgencyLevel.high) return "Critical action for $crop (from $source): $recommendation";
      if (level == UrgencyLevel.medium) return "Warning for $crop (from $source): $recommendation";
      if (level == UrgencyLevel.low) return "FYI for $crop (from $source): $recommendation";
      return "All systems normal. Most recent data is for $crop.";
  }

  int _getUrgencyScoreForEvent(Map<String, dynamic> event) {
    int score = 0;
    final recommendation = (event['recommendation'] as String? ?? "").toLowerCase();
    final moisture = (event['soilMoisture'] as num?)?.toDouble();
    final waterAmount = (event['waterAmount'] as num?)?.toDouble();
    if (moisture != null) {
      if (moisture < 30) {
        score += 70;
      } else if (moisture < 50) score += 40; else if (moisture > 90) score += 50;
    }
    if (recommendation.contains('urgent') || recommendation.contains('critically')) {
      score += 50;
    } else if (recommendation.contains('required') || recommendation.contains('alert')) score += 30;
    else if (recommendation.contains('recommended')) score += 10;
    if (waterAmount != null) {
        if (waterAmount > 1.0) {
          score += 20;
        } else if (waterAmount > 0.5) score += 10;
    }
    final eventTime = DateTime.fromMillisecondsSinceEpoch(event['timestamp'] ?? 0);
    if (DateTime.now().difference(eventTime).inHours < 24) score += 5;
    return score;
  }
  
  double? get _primaryWaterAmount => (_mostUrgentEvent?['waterAmount'] as num?)?.toDouble();
  double? get _primarySoilMoisture => (_mostUrgentEvent?['soilMoisture'] as num?)?.toDouble();
  double? get _primaryTemperature => (_mostUrgentEvent?['temperature'] as num?)?.toDouble();
  
  Color _getUrgencyColor(UrgencyLevel level) {
    switch(level) {
      case UrgencyLevel.high: return Colors.red.shade400;
      case UrgencyLevel.medium: return Colors.orange.shade400;
      case UrgencyLevel.low: return Colors.blue.shade400;
      case UrgencyLevel.none: default: return Colors.green.shade400;
    }
  }

  IconData _getUrgencyIcon(UrgencyLevel level) {
      switch(level) {
      case UrgencyLevel.high: return Icons.error_outline;
      case UrgencyLevel.medium: return Icons.warning_amber_rounded;
      case UrgencyLevel.low: return Icons.info_outline;
      case UrgencyLevel.none: default: return Icons.check_circle_outline;
    }
  }
  // --- END of Statistic System Logic ---


  @override
  Widget build(BuildContext context) {
    ///List of screens to navigate to. These are the actual widget instances.
    final List<Widget> screens = [
      const ManualEntryScreen(),
      const AgricultureAIBot(),
      const SensorScreen(),
      const ApiScreen(),
      const FarmAcademyScreen(),
      const PlantAnalysisScreen(),
      const HistoryScreen(), // This is your original, full-page HistoryScreen.
      const YieldAnalysisScreen(),
      const GardenPlannerScreen(),
      const FarmDatabaseScreen(),
    ];

    // List of destinations for the sidebar.

    final List<NavigationRailDestination> destinations = [
        const NavigationRailDestination(icon: Icon(Icons.edit_note_outlined), selectedIcon: Icon(Icons.edit_note), label: Text('Manual\nEntry', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy), label: Text('AI\nAssistant', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.sensors), selectedIcon: Icon(Icons.sensors), label: Text('Sensor\nData', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.cloud_queue), selectedIcon: Icon(Icons.cloud), label: Text('Weather\nAPI', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: Text('Farm\nAcademy', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.grass), selectedIcon: Icon(Icons.grass), label: Text('Plant\nHealth', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.history_edu_outlined), selectedIcon: Icon(Icons.history), label: Text('History\nLog', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.analytics_outlined), selectedIcon: Icon(Icons.analytics), label: Text('Yield\nAnalysis', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.grid_view_rounded), selectedIcon: Icon(Icons.grid_on), label: Text('Garden\nPlanner', textAlign: TextAlign.center)),
        const NavigationRailDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: Text('Farm\nDatabase', textAlign: TextAlign.center)),
    ];
    
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Smart Farm Dashboard'),
      ),
      // The body is now a Row containing the sidebar and the dashboard content.
      body: Row(
        children: [
          // This is the permanent, scrollable sidebar.
          // It's wrapped in a SingleChildScrollView to prevent overflow if there are many items.
          SingleChildScrollView(
            child: ConstrainedBox(
              // Ensures the rail's background stretches to the bottom of the screen.
              constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height - kToolbarHeight),
              child: IntrinsicHeight(
                child: NavigationRail(
                  selectedIndex: null, // No item is "selected" on the dashboard itself, as this rail only navigates.
                  onDestinationSelected: (int index) {
                    // Navigate to the selected screen using Navigator.push.
                    // This presents each screen as a full page, which is safer for your existing code.
                    Navigator.push(context, MaterialPageRoute(builder: (context) => screens[index]))
                      // This `then` block runs after you navigate back from a screen.
                      // It refreshes the dashboard data to show any changes you made.
                      .then((_) => _loadAndEvaluateHistory()); 
                  },
                  destinations: destinations,
                ),
              ),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),

          // This is your main dashboard view, now wrapped in an Expanded widget.
          Expanded(
            child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _loadAndEvaluateHistory,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildWelcomeCard(),
                        const SizedBox(height: 20),
                        _buildPriorityCard(),
                        const SizedBox(height: 20),
                        _buildMetricsCard(),
                      ],
                    ),
                  ),
                ),
          ),
        ],
      ),
    );
  }

  // --- Dashboard Card Widgets  ---
  Widget _buildWelcomeCard() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Welcome Back!", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text("Ready to check on your crops?", style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(width: 90), 
              ],
            ),
            Positioned(
              right: 0,
              top: -15,
              bottom: -15,
              child: GestureDetector(
                onTap: _handleMascotTap,
                child: const MascotWidget(size: 80, isAnimated: true),
              ),
            ),
            if (_speechBubbleTip != null)
              Positioned(
                right: 85,
                top: -10,
                child: SpeechBubble(tip: _speechBubbleTip!),
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPriorityCard() {
    final color = _getUrgencyColor(_urgencyLevel);
    final icon = _getUrgencyIcon(_urgencyLevel);
    final source = _mostUrgentEvent?['source'] as String? ?? 'System';
    final crop = _mostUrgentEvent?['crop'] as String? ?? 'Entry';

    return Card(
      color: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: color, width: 1.5)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("$source: $crop".toUpperCase(), style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              Text(_priorityMessage, style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color, fontSize: 15, fontWeight: FontWeight.w500)),
            ])),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsCard() {
    UrgencyLevel waterUrgency() {
      final amount = _primaryWaterAmount ?? 0;
      if (amount > 1.0) return UrgencyLevel.high; if (amount > 0.5) return UrgencyLevel.low; return UrgencyLevel.none;
    }
    UrgencyLevel moistureUrgency() {
      final amount = _primarySoilMoisture ?? 70;
      if (amount < 30) return UrgencyLevel.high; if (amount < 50 || amount > 90) return UrgencyLevel.medium; return UrgencyLevel.low;
    }
    UrgencyLevel tempUrgency() {
      final amount = _primaryTemperature ?? 75;
      if (amount > 95 || amount < 40) return UrgencyLevel.medium; return UrgencyLevel.low;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
        child: Column(children: [
          Text('Most Urgent Metrics', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _buildMetricCircle(label: 'Water\nNeeded', value: _primaryWaterAmount?.toStringAsFixed(2) ?? '--', unit: 'inches', level: waterUrgency()),
            _buildMetricCircle(label: 'Soil\nMoisture', value: _primarySoilMoisture?.toStringAsFixed(0) ?? '--', unit: '%', level: moistureUrgency()),
            _buildMetricCircle(label: 'Temperature', value: _primaryTemperature?.toStringAsFixed(0) ?? '--', unit: '°F', level: tempUrgency()),
          ]),
        ]),
      ),
    );
  }

  Widget _buildMetricCircle({required String label, required String value, required String unit, required UrgencyLevel level}) {
    final color = _getUrgencyColor(level);
    return SizedBox(width: 100, child: Column(children: [
      Container(width: 75, height: 75,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 4), color: color.withOpacity(0.05)),
        child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (value != '--') Text(unit, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ]))),
      const SizedBox(height: 12),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
    ]));
  }
}

// --- History Screen --- 
// This is the original HistoryScreen widget with its own Scaffold and AppBar.
// Keeping it as a separate, full-page screen is crucial to prevent the app from crashing.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  HistoryScreenState createState() => HistoryScreenState();
}

class HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    if (!mounted) return;
    setState(() { _isLoading = true; });
    final history = await UserInfoManager.getIrrigationHistory();
    history.sort((a, b) {
      final urgencyA = _getUrgencyScoreForEvent(a);
      final urgencyB = _getUrgencyScoreForEvent(b);
      final timestampA = a['timestamp'] as int;
      final timestampB = b['timestamp'] as int;
      if (urgencyB.compareTo(urgencyA) != 0) return urgencyB.compareTo(urgencyA);
      return timestampB.compareTo(timestampA);
    });

    if (mounted) {
      setState(() {
        _history = history;
        _isLoading = false;
      });
    }
  }
  
  int _getUrgencyScoreForEvent(Map<String, dynamic> event) {
    int score = 0;
    final recommendation = (event['recommendation'] as String? ?? "").toLowerCase();
    final moisture = (event['soilMoisture'] as num?)?.toDouble();
    if (moisture != null) {
      if (moisture < 30) {
        score += 70;
      } else if (moisture < 50) score += 40;
    }
    if (recommendation.contains('urgent') || recommendation.contains('critically')) {
      score += 50;
    } else if (recommendation.contains('required') || recommendation.contains('alert')) score += 30;
    else if (recommendation.contains('recommended')) score += 10;
    return score;
  }
  
  Color _getUrgencyColorForHistory(int urgencyScore) {
    if (urgencyScore >= 80) return Colors.red.shade300;
    if (urgencyScore >= 40) return Colors.orange.shade300;
    if (urgencyScore > 10) return Colors.blue.shade200;
    return Colors.transparent;
  }

  Future<void> _deleteEvent(int timestamp) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: const Text('Are you sure you want to delete this event?'),
        actions: <Widget>[
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    ) ?? false;

    if (confirmed) {
      await UserInfoManager.deleteIrrigationEvent(timestamp);
      _loadHistory();
    }
  }
  
  void _navigateToEditScreen(Map<String, dynamic> event) {
    Widget? targetScreen;
    final source = event['source'];
    switch(source) {
      case 'Manual': targetScreen = ManualEntryScreen(initialEvent: event); break;
      case 'API': targetScreen = ApiScreen(initialEvent: event); break;
      case 'Sensor': targetScreen = SensorScreen(initialEvent: event); break;
    }

    if (targetScreen != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => targetScreen!))
          .then((_) => _loadHistory());
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cannot edit event from source: $source')));
    }
  }
  
  String _getSimplifiedRecommendation(String? recommendation) {
    if (recommendation == null) return "No details.";
    return recommendation.split('\n').firstWhere((line) => line.trim().isNotEmpty, orElse: () => recommendation.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Irrigation History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: const Text('Confirm Clear All'),
                  content: const Text('Are you sure you want to delete all irrigation history? This cannot be undone.'),
                  actions: <Widget>[
                    TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Clear All', style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirmed == true) {
                await UserInfoManager.clearAllData();
                _loadHistory();
              }
            },
            tooltip: 'Clear All History',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _history.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history_toggle_off, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('No irrigation history found.', style: TextStyle(fontSize: 18, color: Colors.grey)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: _history.length,
                  itemBuilder: (context, index) {
                    final event = _history[index];
                    final date = DateTime.fromMillisecondsSinceEpoch(event['timestamp']);
                    final source = event['source'] ?? 'Unknown';
                    final crop = event['crop'] ?? 'N/A';
                    final urgencyScore = _getUrgencyScoreForEvent(event);
                    final urgencyColor = _getUrgencyColorForHistory(urgencyScore);
                    IconData sourceIcon; Color sourceColor;
                    switch (source) {
                      case 'API': sourceIcon = Icons.cloud_queue; sourceColor = Colors.orange; break;
                      case 'Sensor': sourceIcon = Icons.sensors; sourceColor = Colors.green; break;
                      case 'Manual': sourceIcon = Icons.edit_note; sourceColor = Colors.blue; break;
                      default: sourceIcon = Icons.help_outline; sourceColor = Colors.grey;
                    }

                    return Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: urgencyColor, width: 2.0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(backgroundColor: sourceColor.withAlpha(25), child: Icon(sourceIcon, color: sourceColor)),
                            title: Text('$source: $crop', style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(date.toLocal().toString().split('.')[0], style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(_getSimplifiedRecommendation(event['recommendation']), style: const TextStyle(fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                          ),
                          const Divider(height: 20, indent: 16, endIndent: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              TextButton.icon(icon: const Icon(Icons.edit, size: 18), label: const Text('Edit'), onPressed: () => _navigateToEditScreen(event)),
                              TextButton.icon(icon: const Icon(Icons.delete, size: 18, color: Colors.redAccent), label: const Text('Delete', style: TextStyle(color: Colors.redAccent)), onPressed: () => _deleteEvent(event['timestamp'])),
                            ],
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
