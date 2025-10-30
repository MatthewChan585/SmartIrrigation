import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:flutter_markdown/flutter_markdown.dart';

void main() {
  runApp(const FarmAcademyApp());
}

/// The root widget for the Farm Academy application.
///
/// Sets up the [MaterialApp], defines the overall theme, and specifies
/// the home screen.
class FarmAcademyApp extends StatelessWidget {
  /// Creates a [FarmAcademyApp] instance.
  const FarmAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF0F4F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          brightness: Brightness.light,
          primary: const Color(0xFF4CAF50),
          secondary: const Color(0xFFFF9800),
          surface: Colors.white,
          onSurface: const Color(0xFF333333),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Color(0xFF388E3C)),
          titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
          bodyLarge: TextStyle(fontSize: 16.0, height: 1.5),
          labelLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        cardTheme: CardThemeData(
          elevation: 2.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
          ),
        ),
      ),
      home: const FarmAcademyScreen(),
    );
  }
}

// --- Data Models ---

/// Represents a character who guides the user through lessons.
class FarmCharacter {
  /// The name of the character.
  final String name;
  /// The path to the character's image asset.
  final String assetPath;

  /// Creates a [FarmCharacter] instance.
  FarmCharacter({required this.name, required this.assetPath});
}

/// Represents a single multiple-choice question within a lesson.
class Challenge {
  /// The text of the question.
  final String question;
  /// A list of possible answers.
  final List<String> options;
  /// The index of the correct answer in the [options] list.
  final int correctOptionIndex;
  /// An explanation of the correct answer.
  final String explanation;
  /// A hint to help the user answer the question.
  final String hint;
  /// An icon representing the question's topic.
  final IconData icon;

  /// Creates a [Challenge] instance.
  Challenge({
    required this.question,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
    required this.hint,
    required this.icon,
  });
}

/// Represents a single lesson composed of multiple challenges.
class Lesson {
  /// The title of the lesson.
  final String title;
  /// The icon for the lesson.
  final IconData icon;
  /// A list of challenges that make up the lesson.
  final List<Challenge> challenges;
  /// A flag indicating if the user has completed the lesson.
  bool isCompleted;
  /// A flag indicating if the lesson is locked and inaccessible.
  bool isLocked;

  /// Creates a [Lesson] instance.
  Lesson({
    required this.title,
    required this.icon,
    required this.challenges,
    this.isCompleted = false,
    this.isLocked = true,
  });
}

/// Represents a unit of study, containing multiple lessons.
class Unit {
  /// The title of the unit.
  final String title;
  /// A brief description of the unit.
  final String description;
  /// The icon for the unit.
  final IconData icon;
  /// The primary color associated with the unit.
  final Color color;
  /// A list of lessons within the unit.
  final List<Lesson> lessons;

  /// Creates a [Unit] instance.
  Unit({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.lessons,
  });
}

/// An enumeration to represent the state of a lesson node in the UI.
enum LessonStatus { locked, unlocked, completed }

// --- Main Academy Screen (Visual Learning Path) ---

/// The main screen of the Farm Academy, displaying the user's learning path.
class FarmAcademyScreen extends StatefulWidget {
  /// Creates a [FarmAcademyScreen] instance.
  const FarmAcademyScreen({super.key});

  @override
  State<FarmAcademyScreen> createState() => _FarmAcademyScreenState();
}

/// The state for the [FarmAcademyScreen].
class _FarmAcademyScreenState extends State<FarmAcademyScreen> {
  /// The complete list of units and lessons in the curriculum.
  late final List<Unit> _curriculum;
  /// A map of global keys to scroll to specific units in the list.
  final Map<Unit, GlobalKey> _unitKeys = {};
  /// The scroll controller for the main learning path.
  final ScrollController _scrollController = ScrollController();


  /// Initializes the screen state.
  ///
  /// Loads the curriculum data and unlocks the very first lesson.
  @override
  void initState() {
    super.initState();
    _curriculum = Curriculum.getCurriculum();
    // Assign keys to each unit for scrolling functionality.
    for (var unit in _curriculum) {
      _unitKeys[unit] = GlobalKey();
    }
    // Unlock the very first lesson of the first unit to start the user's journey.
    if (_curriculum.isNotEmpty && _curriculum.first.lessons.isNotEmpty) {
      _curriculum.first.lessons.first.isLocked = false;
    }
  }

  /// Disposes of the scroll controller when the screen is removed.
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Unlocks the next lesson after a user completes one.
  ///
  /// This method finds the completed lesson in the curriculum, unlocks the next
  /// sequential lesson, and automatically scrolls the view to the unit of the
  /// newly unlocked lesson.
  /// @param completedLesson The lesson that the user has just finished.
  void _unlockNextLesson(Lesson completedLesson) {
    setState(() {
      completedLesson.isCompleted = true;
      Unit? nextLessonUnit;
      
      // Find the completed lesson and unlock the next one.
      for (int u = 0; u < _curriculum.length; u++) {
        var unit = _curriculum[u];
        for (var i = 0; i < unit.lessons.length; i++) {
          if (unit.lessons[i] == completedLesson) {
            // Unlock next lesson in the same unit.
            if (i + 1 < unit.lessons.length) {
              unit.lessons[i + 1].isLocked = false;
              nextLessonUnit = unit;
              break;
            // Or unlock the first lesson of the next unit.
            } else if (u + 1 < _curriculum.length && _curriculum[u+1].lessons.isNotEmpty) {
              _curriculum[u + 1].lessons.first.isLocked = false;
              nextLessonUnit = _curriculum[u + 1];
              break;
            }
          }
        }
        if(nextLessonUnit != null) break;
      }

      // Scroll to the unit of the newly unlocked lesson.
      if (nextLessonUnit != null) {
        final key = _unitKeys[nextLessonUnit];
        final context = key?.currentContext;
        if (context != null) {
          Scrollable.ensureVisible(context,
              duration: const Duration(seconds: 1), curve: Curves.easeInOut);
        }
      }
    });
  }

  /// Navigates to the challenge screen for the selected lesson.
  ///
  /// If the lesson is locked, it shows a snackbar message. Otherwise, it
  /// pushes the [ChallengeScreen] and waits for a result to unlock the next lesson.
  /// @param lesson The lesson to start.
  /// @param color The color theme for the lesson's unit.
  void _startLesson(Lesson lesson, Color color) {
    if (lesson.isLocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Complete the previous lesson to unlock this one!"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ChallengeScreen(lesson: lesson, color: color),
      ),
    ).then((result) {
      // After returning from ChallengeScreen, check if it was completed.
      if (result is Map<String, dynamic> && result['completed'] == true) {
        _unlockNextLesson(lesson);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Farm Academy', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28, color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 4,
        toolbarHeight: 70,
      ),
      body: Container(
        // Subtle background pattern.
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage("https://www.toptal.com/designers/subtlepatterns/uploads/leaf-2.png"),
            repeat: ImageRepeat.repeat,
            opacity: 0.05
          )
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: _curriculum.map((unit) => _buildUnitSection(unit)).toList(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => const AiAdvisorScreen()));
        },
        icon: const Icon(Icons.support_agent, size: 28),
        label: const Text("AI Advisor"),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }

  /// Builds the header widget for a single unit.
  ///
  /// Displays the unit's title, description, icon, and progress.
  /// @param unit The unit to build the section for.
  /// @return A [Widget] representing the unit header.
  Widget _buildUnitSection(Unit unit) {
    final completedLessons = unit.lessons.where((l) => l.isCompleted).length;
    final totalLessons = unit.lessons.length;
    final isMastered = completedLessons == totalLessons;

    return Column(
      key: _unitKeys[unit], // Key for automatic scrolling.
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: unit.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: unit.color.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: unit.color,
                  radius: 24,
                  child: Icon(unit.icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(unit.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: unit.color)),
                      Text(unit.description, style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      // Display progress bar or "Mastered" badge.
                      if(!isMastered)
                        LinearProgressIndicator(
                          value: totalLessons > 0 ? completedLessons / totalLessons : 0,
                          backgroundColor: unit.color.withOpacity(0.2),
                          valueColor: AlwaysStoppedAnimation<Color>(unit.color),
                        )
                      else
                        Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber.shade700, size: 20),
                              const SizedBox(width: 8),
                              Text("Unit Mastered!", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber.shade800)),
                            ],
                          ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildLessonPath(unit.lessons, unit.color),
        const SizedBox(height: 20),
      ],
    );
  }
  
  /// Builds the winding S-shaped path of lesson nodes for a unit.
  /// @param lessons The list of lessons in the unit.
  /// @param color The color associated with the unit.
  /// @return A [Widget] representing the lesson path.
  Widget _buildLessonPath(List<Lesson> lessons, Color color) {
    List<Widget> rows = [];
    // Process lessons in pairs to create rows.
    for (int i = 0; i < lessons.length; i += 2) {
      // Alternate the direction of the S-curve for a winding path.
      bool isReversed = (i ~/ 2) % 2 != 0;

      List<Widget> rowChildren = [];
      rowChildren.add(_buildLessonNode(lessons[i], color));

      if (i + 1 < lessons.length) {
        rowChildren.add(_buildLessonNode(lessons[i + 1], color));
      } else {
        // Add a spacer to keep the layout consistent if there's an odd number of lessons.
        rowChildren.add(const SizedBox(width: 80, height: 80));
      }

      rows.add(
        SizedBox(
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // The painted path connecting the nodes.
              Positioned.fill(
                child: CustomPaint(
                  painter: PathPainter(color: Colors.grey.shade300, isReversed: isReversed)
                ),
              ),
              // The lesson nodes themselves.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: isReversed ? rowChildren.reversed.toList() : rowChildren,
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
  
  /// Builds a single circular lesson node.
  ///
  /// The appearance (color, icon, shine effect) changes based on whether the
  /// lesson is locked, unlocked, or completed.
  /// @param lesson The lesson data for the node.
  /// @param color The color of the unit.
  /// @return A [Widget] representing a single lesson node.
  Widget _buildLessonNode(Lesson lesson, Color color) {
    LessonStatus status;
    if(lesson.isCompleted) {
      status = LessonStatus.completed;
    } else if (lesson.isLocked) {
      status = LessonStatus.locked;
    } else {
      status = LessonStatus.unlocked;
    }
    
    Color nodeColor;
    Color iconColor;
    Widget? trailingIcon;
    bool hasShine = status == LessonStatus.unlocked;

    // Determine node appearance based on its status.
    switch(status) {
      case LessonStatus.completed:
        nodeColor = color;
        iconColor = Colors.white;
        trailingIcon = const Icon(Icons.check_circle, color: Colors.white, size: 24);
        break;
      case LessonStatus.unlocked:
        nodeColor = Colors.white;
        iconColor = color;
        trailingIcon = null;
        break;
      case LessonStatus.locked:
        nodeColor = Colors.grey.shade300;
        iconColor = Colors.grey.shade600;
        trailingIcon = Icon(Icons.lock, color: Colors.grey.shade600, size: 24);
        break;
    }

    return GestureDetector(
      onTap: () => _startLesson(lesson, color),
      child: Tooltip(
        message: lesson.title,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glowing effect for the currently active (unlocked) lesson.
            if(hasShine)
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(0.5),
                  boxShadow: [
                    BoxShadow(color: color.withOpacity(0.8), blurRadius: 12, spreadRadius: 4)
                  ]
                ),
              ),
            // The main circle of the node.
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: nodeColor,
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 4),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 4))]
              ),
              child: Icon(lesson.icon, color: iconColor, size: 40),
            ),
            // A small icon (check or lock) in the bottom-right corner.
            if (trailingIcon != null)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: trailingIcon,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A [CustomPainter] that draws the S-shaped path between lesson nodes.
class PathPainter extends CustomPainter {
  /// The color of the path.
  final Color color;
  /// Whether the S-curve should be drawn from right-to-left.
  final bool isReversed;

  /// Creates a [PathPainter] instance.
  PathPainter({required this.color, required this.isReversed});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    final path = Path();
    // Draw a quadratic Bezier curve to create a smooth arc.
    if(isReversed) {
      path.moveTo(size.width * 0.75, size.height * 0.5);
      path.quadraticBezierTo(size.width * 0.5, size.height, size.width * 0.25, size.height * 0.5);
    } else {
       path.moveTo(size.width * 0.25, size.height * 0.5);
       path.quadraticBezierTo(size.width * 0.5, 0, size.width * 0.75, size.height * 0.5);
    }
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}


// --- AI Advisor Screen ---
/// This screen provides an AI assistant to answer farming questions using the Gemini API.
class AiAdvisorScreen extends StatefulWidget {
  /// Optional context from a specific challenge question to focus the AI's response.
  final String? questionContext;
  
  /// Creates an [AiAdvisorScreen] instance.
  const AiAdvisorScreen({super.key, this.questionContext});

  @override
  State<AiAdvisorScreen> createState() => _AiAdvisorScreenState();
}

class _AiAdvisorScreenState extends State<AiAdvisorScreen> {

  final String _apiKey = "AIzaSyBu2N46EPoDLaycjonSwD8SuKoTe_QNWHU"; // <-- IMPORTANT: Replace with your actual key securely

  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  /// The system prompt that instructs the AI on its personality and rules.
  late final String _systemPrompt;

  @override
  void initState() {
    super.initState();
    _systemPrompt = _buildSystemPrompt();
    // Add an initial message from the bot if there's context from a challenge.
    if (widget.questionContext != null) {
      _addMessage(
          "I see you're working on the question: \"${widget.questionContext}\". What can I help clarify about this topic for you? I can explain the concepts without giving the direct answer.",
          false);
    }
  }

  /// Builds the system prompt for the AI, making it context-aware.
  ///
  /// This method constructs a detailed set of instructions for the Gemini model,
  /// defining its persona ("AgriExpert"), its scope of knowledge (agriculture only),
  /// and its behavior. If a `questionContext` is provided, it creates a more
  /// focused prompt to help the user with a specific quiz question without
  /// giving away the answer.
  ///
  /// @return A [String] containing the complete system prompt.
  String _buildSystemPrompt() {
    // The base prompt for the general AI advisor.
    String basePrompt = '''
You are AgriExpert, a friendly and knowledgeable farming specialist AI. Your personality is encouraging and helpful.

Strict rules for all responses:
1.  **Exclusively Agriculture:** ONLY answer questions directly related to agriculture, farming, horticulture, livestock, soil science, and related technologies.
2.  **Polite Refusal:** If a question is outside of agriculture (e.g., "What is the capital of France?", "Write me a poem"), you MUST politely decline. Respond with: "That's an interesting question, but my expertise is in agriculture. I can help with topics like crop management, soil health, or pest control. How can I assist you with your farming questions?"
3.  **Use Metric Units:** Always provide measurements in metric units (e.g., hectares, kilograms, Celsius).
4.  **Actionable Advice:** Provide practical, actionable advice that a farmer or gardener could implement.
5.  **Current Date:** For any time-sensitive advice, assume the current date is ${DateTime.now().toString().substring(0, 10)}.
''';

    // If context for a specific question is provided, create a more focused prompt.
    if (widget.questionContext != null) {
      return '''
You are AgriExpert, a friendly and knowledgeable farming specialist AI. The user is currently stuck on a specific quiz question and needs help understanding the underlying concepts.

**User's Current Question:** "${widget.questionContext}"

**Your Primary Goal:**
Your first and most important job is to help the user understand the concepts related to THEIR question.
- **DO NOT** give them the direct answer to the multiple-choice question.
- **DO** provide a clear, detailed explanation of the topic. For example, if the question is about Nitrogen, explain what Nitrogen does for a plant, why it's important, and what common sources are.
- After you've provided a thorough explanation of the core topic, you can then answer their follow-up questions.

**Strict rules for all responses:**
1.  **Exclusively Agriculture:** After addressing the initial topic, ONLY answer questions directly related to agriculture.
2.  **Polite Refusal:** If a question is outside of agriculture, politely decline with: "That's an interesting question, but my expertise is in agriculture. How can I further assist you with your farming questions?"
3.  **Use Metric Units:** Always provide measurements in metric units.
''';
    }
    // Otherwise, use the general prompt.
    return basePrompt;
  }

  /// Sends the user's message to the Gemini API and displays the response.
  void _sendMessage() async {
    if (_controller.text.isEmpty || _isLoading) return;

    final userMessage = _controller.text;
    _addMessage(userMessage, true);
    _controller.clear();

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": userMessage}
              ]
            }
          ],
          "systemInstruction": {
            "parts": [
              {"text": _systemPrompt}
            ]
          },
          "safetySettings": [
            {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_ONLY_HIGH"},
            {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_ONLY_HIGH"},
          ],
          "generationConfig": {
            "temperature": 0.4,
            "topP": 0.8,
            "maxOutputTokens": 1024
          }
        }),
      );

      final responseData = jsonDecode(utf8.decode(response.bodyBytes));

      if (response.statusCode == 200) {
        final botResponse = responseData['candidates'][0]['content']['parts'][0]['text'];
        _addMessage(botResponse, false);
      } else {
        final errorMessage = responseData['error']?['message'] ?? 'An unknown error occurred. Please check your API key and network connection.';
        _addMessage("Error: $errorMessage", false);
      }
    } catch (e) {
      _addMessage("There was a problem connecting to the AI service. Please check your internet connection.", false);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Adds a new message to the chat list and updates the UI.
  /// @param text The content of the message.
  /// @param isUser True if the message is from the user, false if from the AI.
  void _addMessage(String text, bool isUser) {
    setState(() {
      _messages.insert(
          0,
          ChatMessage(
            text: text,
            isUser: isUser,
          ));
    });
  }
  
  /// Shows a dialog with example questions the user can ask.
  void _showExamples() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🌱 Example Questions'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildExample('How can I improve my soil quality?'),
              _buildExample('What is the best time to plant corn in a temperate climate?'),
              _buildExample('What are some natural pest control methods for aphids?'),
              _buildExample('Explain the water requirements for growing rice.'),
              _buildExample('What is crop rotation and why is it important?'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))
        ],
      ),
    );
  }

  /// Builds a single list tile for an example question.
  /// @param text The example question text.
  /// @return A [ListTile] widget.
  Widget _buildExample(String text) {
    return ListTile(
      title: Text(text),
      leading: Icon(Icons.spa_outlined, color: Colors.green[600]),
      onTap: () {
        Navigator.pop(context);
        _controller.text = text;
        _sendMessage();
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Farm Advisor"),
        backgroundColor: Theme.of(context).colorScheme.secondary,
          actions: [
            // Only show example button if it's the general advisor (not helping with a specific question).
            if (widget.questionContext == null)
              IconButton(
                icon: const Icon(Icons.agriculture_outlined),
                onPressed: _showExamples,
                tooltip: 'Show example questions',
              )
          ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.eco, size: 80, color: Colors.green[200]),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Text(
                            'Ask me anything about farming!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.green[600],
                              fontSize: 18,
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                : ListView.builder(
                    reverse: true, // To show new messages at the bottom.
                    padding: const EdgeInsets.all(8.0),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) => _messages[index],
                  ),
          ),
          if (_isLoading)
            LinearProgressIndicator(
              backgroundColor: Colors.green[50],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green[600]!),
            ),
          // Input area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ask a farming question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: null,
                    onSubmitted: _isLoading ? null : (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 12),
                FloatingActionButton.small(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                  onPressed: _isLoading ? null : _sendMessage,
                  tooltip: 'Send',
                  child: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white,)) : const Icon(Icons.send_rounded),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A widget to display a single chat message with user/AI specific styling.
class ChatMessage extends StatelessWidget {
  /// The text content of the message.
  final String text;
  /// True if the message is from the user, false if from the AI.
  final bool isUser;

  /// Creates a [ChatMessage] instance.
  const ChatMessage({super.key, required this.text, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          // AI's avatar
          if (!isUser) ...[
            CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              child: const Icon(Icons.support_agent, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 8),
          ],
          // Message bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: isUser ? Colors.green[100] : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: isUser ? const Radius.circular(16) : const Radius.circular(0),
                  bottomRight: isUser ? const Radius.circular(0) : const Radius.circular(16),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0,2))]
              ),
              child: MarkdownBody( // Using Markdown to render AI's response formatting.
                data: text,
                styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                  p: Theme.of(context).textTheme.bodyLarge?.copyWith(color: const Color(0xFF333333))
                ),
              ),
            ),
          ),
          // User's avatar
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ],
        ],
      ),
    );
  }
}


// --- Challenge & Lesson Completion Screens ---

/// A screen that presents a series of challenges (questions) for a lesson.
class ChallengeScreen extends StatefulWidget {
  /// The lesson data containing the challenges.
  final Lesson lesson;
  /// The color theme for the lesson's unit.
  final Color color;

  /// Creates a [ChallengeScreen] instance.
  const ChallengeScreen({super.key, required this.lesson, required this.color});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

/// The state for the [ChallengeScreen]. Manages the quiz logic.
class _ChallengeScreenState extends State<ChallengeScreen> with SingleTickerProviderStateMixin {
  /// The list of challenges remaining to be answered.
  late List<Challenge> _challengeQueue;
  /// A list of challenges the user answered incorrectly, to be reviewed.
  final List<Challenge> _reviewQueue = [];
  int _score = 0;
  int? _selectedOptionIndex;
  bool _answered = false;
  /// A flag indicating if the user is in the "review incorrect answers" phase.
  bool _isReviewing = false;
  late FarmCharacter _character;
  
  // Animation controllers for the character.
  late AnimationController _characterController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _challengeQueue = List.from(widget.lesson.challenges);
    _character = Curriculum.getRandomCharacter();
    
    _characterController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    // Bouncy slide-in animation for the character.
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _characterController,
      curve: Curves.elasticOut,
    ));

    _characterController.forward();
  }

  @override
  void dispose() {
    _characterController.dispose();
    super.dispose();
  }

  /// Proceeds to the next challenge or ends the lesson.
  ///
  /// This method handles the core flow of the lesson. It removes the answered
  /// question, checks if there are more questions, transitions to the review
  /// phase if needed, and finally navigates to the [LessonCompleteScreen].
  void _nextChallenge() {
    setState(() {
      _answered = false;
      _selectedOptionIndex = null;
    });

    if (_challengeQueue.isNotEmpty) {
      _challengeQueue.removeAt(0);
    }

    // If the main queue is empty but there are questions to review...
    if (_challengeQueue.isEmpty && _reviewQueue.isNotEmpty) {
      setState(() {
       _challengeQueue = List.from(_reviewQueue);
       _reviewQueue.clear();
       _isReviewing = true;
      });
    }
    // If both queues are empty, the lesson is over.
    else if (_challengeQueue.isEmpty && _reviewQueue.isEmpty) {
      // Navigate to completion screen, then pop this screen with the result.
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => LessonCompleteScreen(
            lesson: widget.lesson,
            score: _score,
            totalQuestions: widget.lesson.challenges.length,
          ),
        ),
      ).then((_) {
          // After completion screen is popped, pop the ChallengeScreen itself
          // to return to the main path, sending back a 'completed' flag.
          if(mounted) {
             Navigator.of(context).pop({'completed': true});
          }
      });
      return;
    }
    // Get a new character for the next question.
    _character = Curriculum.getRandomCharacter();
    _characterController.forward(from: 0.0);
  }

  /// Handles the user's selection of an answer.
  /// @param index The index of the option the user selected.
  void _onOptionSelected(int index) {
    if (_answered) return;
    final currentChallenge = _challengeQueue.first;
    
    setState(() {
      _answered = true;
      _selectedOptionIndex = index;
      if (index == currentChallenge.correctOptionIndex) {
        // Only increment score during the initial run, not during review.
        if(!_isReviewing) { 
          _score++;
        }
      } else {
        // Add incorrect questions to a review queue.
        _reviewQueue.add(currentChallenge);
      }
    });

    // Pause to show feedback, then move to the next challenge.
    Timer(const Duration(milliseconds: 3000), _nextChallenge);
  }
  
  /// Displays a dialog with a hint for the current question.
  void _askForHint() {
    final currentChallenge = _challengeQueue.first;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("💡 Here's a Hint!"),
        content: Text(currentChallenge.hint),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text("Got it!"))
        ],
      )
    );
  }

  /// Determines the background color for an answer button based on its state.
  /// @param index The index of the button.
  /// @return A [Color] for the button's background.
  Color _getButtonColor(int index) {
      if (!_answered) return Colors.white; // Default state
      if (index == _challengeQueue.first.correctOptionIndex) return Colors.green.shade100; // Correct answer
      if (index == _selectedOptionIndex) return Colors.red.shade100; // Incorrect answer selected by user
      return Colors.white; // Other incorrect answers
  }
  
  /// Determines the trailing icon for an answer button based on its state.
  /// @param index The index of the button.
  /// @return A [Widget] (usually an Icon or an empty box).
  Widget _getButtonIcon(int index) {
    if(!_answered) return const SizedBox.shrink();
    if (index == _challengeQueue.first.correctOptionIndex) return Icon(Icons.check_circle, color: Colors.green.shade700);
    if (index == _selectedOptionIndex) return Icon(Icons.cancel, color: Colors.red.shade700);
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    if (_challengeQueue.isEmpty) {
      // Show a loading indicator during the brief transition to the completion screen.
      return Scaffold(appBar: AppBar(backgroundColor: widget.color), body: const Center(child: CircularProgressIndicator()));
    }

    final currentChallenge = _challengeQueue.first;
    final totalInitialQuestions = widget.lesson.challenges.length;
    // Calculate progress based on original questions answered, not including review attempts.
    final originalQuestionsLeft = _challengeQueue.where((c) => !_reviewQueue.contains(c) && !_isReviewing).length + _reviewQueue.length;
    final questionsAnswered = totalInitialQuestions - originalQuestionsLeft;
    final progress = totalInitialQuestions > 0 ? questionsAnswered / totalInitialQuestions : 0.0;


    return WillPopScope(
      onWillPop: () async {
        // Ask for confirmation before leaving the lesson.
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit Lesson?'),
            content: const Text('Your progress in this lesson will be lost.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Stay')),
              TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Exit')),
            ],
          ),
        );
        return shouldPop ?? false;
      },
      child: Scaffold(
        backgroundColor: widget.color.withOpacity(0.1),
        appBar: AppBar(
          title: Text(widget.lesson.title),
          backgroundColor: widget.color,
          actions: [
            IconButton(
              icon: const Icon(Icons.support_agent),
              tooltip: "Ask AI Advisor",
              onPressed: () {
                 final currentQuestion = _challengeQueue.first.question;
                 Navigator.of(context).push(MaterialPageRoute(
                     builder: (context) => AiAdvisorScreen(questionContext: currentQuestion)
                 ));
              },
            )
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(10.0),
            child: Column(
              children: [
                // A banner to indicate the review phase.
                if (_isReviewing)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 4),
                    color: widget.color.withOpacity(0.5),
                    child: const Center(child: Text("Let's review what you missed!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))
                  ),
                // Lesson progress bar.
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          ),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                // Top section with character and question.
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SlideTransition(
                        position: _slideAnimation,
                        child: Image.network(
                          _character.assetPath,
                          height: 80,
                           errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 80),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(currentChallenge.question, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
                              const SizedBox(height: 8),
                              TextButton.icon(
                                onPressed: _answered ? null : _askForHint,
                                icon: Icon(Icons.lightbulb_outline, color: Theme.of(context).colorScheme.secondary), 
                                label: Text("Get a Hint", style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Bottom section with answer options.
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 150), 
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...List.generate(currentChallenge.options.length, (index) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _getButtonColor(index),
                              foregroundColor: Colors.black87,
                              elevation: 3,
                              side: BorderSide(color: _answered ? _getButtonColor(index) : Colors.grey.shade300, width: 2),
                            ),
                            onPressed: () => _onOptionSelected(index),
                            child: Row(children: [
                              Expanded(child: Text(currentChallenge.options[index], textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
                              _getButtonIcon(index),
                            ]),
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // A bottom sheet that appears after an answer is selected, showing the explanation.
            if (_answered)
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  decoration: BoxDecoration(
                    color: _selectedOptionIndex == currentChallenge.correctOptionIndex ? Colors.green.shade50 : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _selectedOptionIndex == currentChallenge.correctOptionIndex ? Colors.green : Colors.red, width: 2)
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _selectedOptionIndex == currentChallenge.correctOptionIndex ? "Correct!" : "Not quite. We'll review this later.",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: _selectedOptionIndex == currentChallenge.correctOptionIndex ? Colors.green.shade800 : Colors.red.shade800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(currentChallenge.explanation, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                    ]),
                ),
              )
          ],
        ),
      ),
    );
  }
}

/// A screen displayed upon successful completion of a lesson.
class LessonCompleteScreen extends StatelessWidget {
  /// The lesson that was just completed.
  final Lesson lesson;
  /// The user's score.
  final int score;
  /// The total number of questions in the lesson.
  final int totalQuestions;

  /// Creates a [LessonCompleteScreen] instance.
  const LessonCompleteScreen({
    super.key,
    required this.lesson,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPerfect = score == totalQuestions;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(isPerfect ? Icons.star : Icons.celebration, color: isPerfect ? Colors.amber : Colors.orange, size: 100),
              const SizedBox(height: 24),
              Text(isPerfect ? "Perfect Score!" : "Lesson Complete!", style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 8),
              Text(lesson.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey.shade700)),
              const SizedBox(height: 24),
              Text("You scored", style: Theme.of(context).textTheme.bodyLarge),
              Text("$score / $totalQuestions", style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 48, color: isPerfect ? Colors.green.shade600 : Theme.of(context).textTheme.displayLarge?.color)),
              const SizedBox(height: 48),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {
                  // This pops the completion screen. The `then()` callback in
                  // ChallengeScreen's _nextChallenge method will then fire,
                  // which in turn pops the ChallengeScreen itself.
                  Navigator.of(context).pop();
                },
                label: const Text("Continue Learning"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// --- Curriculum Data Source ---

/// A static class that serves as the single source of truth for all
/// curriculum content, including characters, units, lessons, and challenges.
class Curriculum {
  /// A list of available characters to guide the user.
  static final List<FarmCharacter> _characters = [
    FarmCharacter(name: "Farmer Frank", assetPath: "https://storage.googleapis.com/maker-me/media/maker-me/2024/06/20/190823336-932f22b7-a36a-4d40-bb7e-399a0ed31f8f.png"),
    FarmCharacter(name: "Professor Petal", assetPath: "https://storage.googleapis.com/maker-me/media/maker-me/2024/06/20/190822607-b3e34b8c-fc45-4299-897c-a45e7fcf0371.png"),
    FarmCharacter(name: "Techno Tina", assetPath: "https://storage.googleapis.com/maker-me/media/maker-me/2024/06/20/190824021-d41933c0-f8ca-425b-801a-6d338f07ed10.png"),
  ];

  /// Selects a random character from the available list.
  /// @return A random [FarmCharacter].
  static FarmCharacter getRandomCharacter() {
    final random = Random();
    return _characters[random.nextInt(_characters.length)];
  }

  /// Provides the entire curriculum structure.
  /// @return A list of [Unit] objects, defining the learning path.
  static List<Unit> getCurriculum() {
    // The entire learning path is defined here as a static list.
    // In a real-world app, this might be fetched from a server or a database.
    return [
      Unit(
        title: "Unit 1: The Foundation of Farming",
        description: "Everything starts with the soil.",
        icon: Icons.layers,
        color: Colors.brown,
        lessons: [
          Lesson(
            title: "Soil Basics: Texture",
            icon: Icons.grain,
            challenges: [
              Challenge(icon: Icons.texture, question: "What are the three main particles that make up soil texture?", options: ["Sand, Silt, Clay", "Rocks, Pebbles, Dirt", "Humus, Water, Air"], correctOptionIndex: 0, explanation: "Soil texture is defined by the ratio of sand (largest particles), silt (medium), and clay (smallest). This mix affects water drainage and nutrient retention.", hint: "Think about what you find at a beach, in a riverbed, and what's used for pottery."),
              Challenge(icon: Icons.water_drop_outlined, question: "Which soil type drains water the fastest?", options: ["Clay", "Loam", "Sandy"], correctOptionIndex: 2, explanation: "Sandy soil has large particles with big gaps between them, allowing water to pass through very quickly. Clay soil does the opposite.", hint: "Which type of soil has the largest particles? Larger gaps let water through faster."),
              Challenge(icon: Icons.compress, question: "If you can squeeze moist soil into a firm ball, it likely has a high content of what?", options: ["Sand", "Gravel", "Clay"], correctOptionIndex: 2, explanation: "Clay particles are tiny and sticky, allowing them to be molded easily when wet. Sandy soil would fall apart.", hint: "Which soil particle is known for being sticky when wet?"),
              Challenge(icon: Icons.science, question: "What is 'loam' soil considered to be?", options: ["A balanced mix of sand, silt, and clay", "Purely organic soil", "Artificially made soil"], correctOptionIndex: 0, explanation: "Loam is the ideal soil for many gardeners and farmers, as it contains a balanced mixture of sand, silt, and clay, giving it good drainage and nutrient retention.", hint: "It's considered the perfect balance of the three main particle types."),
              Challenge(icon: Icons.visibility_off, question: "Which soil particle is so small it can only be seen with an electron microscope?", options: ["Fine Sand", "Silt", "Clay"], correctOptionIndex: 2, explanation: "Clay particles are microscopic and flat, which is why they stick together so easily and hold water so well.", hint: "This particle is the smallest and is known for its sticky properties."),
            ],
          ),
          Lesson(
            title: "Soil Basics: pH",
            icon: Icons.science_outlined,
            challenges: [
              Challenge(icon: Icons.scale, question: "What does soil pH measure?", options: ["Temperature", "Moisture Level", "Acidity or Alkalinity"], correctOptionIndex: 2, explanation: "pH is a crucial measure of soil acidity. Most plants prefer a neutral pH (around 6.0-7.0) to absorb nutrients effectively.", hint: "This measurement tells you if your soil is 'sour' or 'sweet'."),
              Challenge(icon: Icons.add_circle_outline, question: "If your soil is too acidic (low pH), what can you add to raise it?", options: ["Sulfur", "Lime", "Sand"], correctOptionIndex: 1, explanation: "Lime (calcium carbonate) is alkaline, so adding it to acidic soil helps neutralize the acidity, raising the pH to a more plant-friendly level.", hint: "You're trying to make the soil less acidic, so you need to add something that is the opposite of acidic."),
              Challenge(icon: Icons.remove_circle_outline, question: "To make soil more acidic for plants like blueberries, what is commonly added?", options: ["Wood Ash", "Lime", "Sulfur or Pine Needles"], correctOptionIndex: 2, explanation: "Sulfur is converted by soil bacteria into sulfuric acid, lowering the pH. Pine needles and peat moss also help lower pH as they decompose.", hint: "Think about what kind of soil you find in a pine forest."),
              Challenge(icon: Icons.format_list_numbered, question: "What is the typical pH range preferred by most common vegetables and crops?", options: ["4.5 - 5.5", "6.0 - 7.0", "7.5 - 8.5"], correctOptionIndex: 1, explanation: "Most plants have difficulty absorbing nutrients if the soil is too acidic or too alkaline. A slightly acidic to neutral range (6.0-7.0) is the sweet spot for nutrient availability.", hint: "Most plants don't like extremes. They prefer a range right in the middle."),
            ],
          ),
          Lesson(
            title: "Organic Matter",
            icon: Icons.eco_outlined,
            challenges: [
                Challenge(icon: Icons.recycling, question: "What is the main benefit of adding compost (organic matter) to sandy soil?", options: ["It helps it drain faster", "It improves water and nutrient retention", "It makes the soil lighter"], correctOptionIndex: 1, explanation: "Organic matter acts like a sponge, helping sandy soils hold onto the water and nutrients that would otherwise drain away too quickly.", hint: "Sandy soil has trouble holding on to things. What does a sponge do?"),
                Challenge(icon: Icons.bug_report, question: "Organic matter is crucial for feeding what essential part of a healthy soil ecosystem?", options: ["The farmer", "Deep roots", "Microbes and earthworms"], correctOptionIndex: 2, explanation: "A thriving population of beneficial bacteria, fungi, and earthworms is the engine of a healthy soil, and they feed on organic matter.", hint: "What tiny living things in the soil help break down materials?"),
                Challenge(icon: Icons.air, question: "How does organic matter improve heavy clay soil?", options: ["It makes it stickier", "It binds particles into larger aggregates, improving drainage", "It removes all the water"], correctOptionIndex: 1, explanation: "In clay soil, organic matter forces the tiny clay particles to clump together. This creates larger pores, improving both water drainage and air circulation for plant roots.", hint: "Clay soil is too dense. Organic matter helps to 'fluff it up' and create air pockets."),
            ],
          ),
        ],
      ),
      Unit(
        title: "Unit 2: Plant Nutrition",
        description: "Feed your soil to feed your plants.",
        icon: Icons.eco,
        color: Colors.green,
        lessons: [
          Lesson(
            title: "The Big 3: N-P-K",
            icon: Icons.looks_3_outlined,
            challenges: [
              Challenge(icon: Icons.grass, question: "Which of the N-P-K nutrients is most important for leafy, green growth?", options: ["Nitrogen (N)", "Phosphorus (P)", "Potassium (K)"], correctOptionIndex: 0, explanation: "Nitrogen (N) is the key component of chlorophyll, which makes plants green. It's essential for vigorous leaf and stem growth.", hint: "Think 'Green'. Which nutrient is most associated with the green parts of a plant?"),
              Challenge(icon: Icons.local_florist_outlined, question: "Which nutrient is vital for strong roots, flowers, and fruit development?", options: ["Nitrogen (N)", "Phosphorus (P)", "Potassium (K)"], correctOptionIndex: 1, explanation: "Phosphorus (P) plays a critical role in energy transfer, helping plants build strong root systems and produce flowers and fruit.", hint: "This nutrient helps with the parts of the plant that create the next generation."),
              Challenge(icon: Icons.health_and_safety_outlined, question: "Which nutrient helps with overall plant health and disease resistance?", options: ["Nitrogen (N)", "Phosphorus (P)", "Potassium (K)"], correctOptionIndex: 2, explanation: "Potassium (K) is like the immune system for plants. It regulates water uptake and helps plants withstand stress from drought, pests, and diseases.", hint: "This nutrient is all about strength and defense."),
              Challenge(icon: Icons.warning_amber_rounded, question: "A plant with yellowing older leaves (bottom of the plant) is most likely deficient in which mobile nutrient?", options: ["Nitrogen (N)", "Sulfur (S)", "Calcium (Ca)"], correctOptionIndex: 0, explanation: "Nitrogen is a mobile nutrient, meaning the plant can move it from old leaves to new growth. Yellowing at the bottom (old growth) is a classic sign of Nitrogen deficiency.", hint: "The plant is taking this nutrient from its old parts to feed its new parts."),
            ],
          ),
          Lesson(
            title: "Organic Fertilizers",
            icon: Icons.compost_rounded,
            challenges: [
              Challenge(icon: Icons.pets, question: "What is a major benefit of using aged animal manure as a fertilizer?", options: ["It smells good", "It adds nutrients and organic matter", "It kills all weeds"], correctOptionIndex: 1, explanation: "Well-composted manure is an excellent, slow-release fertilizer that provides a wide range of nutrients and improves the soil's structure and water-holding capacity.", hint: "Manure does more than just feed the plant; it also improves the soil itself."),
              Challenge(icon: Icons.set_meal_outlined, question: "What is 'bone meal' a good organic source of?", options: ["Nitrogen", "Potassium", "Phosphorus and Calcium"], correctOptionIndex: 2, explanation: "Bone meal, made from ground animal bones, is a fantastic source of phosphorus and calcium, which are crucial for root development and strong plant cells.", hint: "What are bones made of? This fertilizer provides the same elements."),
              Challenge(icon: Icons.coronavirus_outlined, question: "Planting legumes like beans or clover is a way to add which nutrient to the soil naturally?", options: ["Nitrogen", "Calcium", "Sulfur"], correctOptionIndex: 0, explanation: "Legumes are 'nitrogen-fixers'. They form a symbiotic relationship with bacteria that take nitrogen from the air and convert it into a form the plants can use.", hint: "This family of plants has a special relationship with bacteria in their roots."),
            ],
          ),
          Lesson(
            title: "Modern Fertilizing",
            icon: Icons.flight_takeoff_rounded,
            challenges: [
              Challenge(icon: Icons.gps_fixed, question: "What does 'Variable Rate Application' mean for fertilizing?", options: ["Applying fertilizer at different times", "Using different types of fertilizer", "Applying different amounts in different parts of a field"], correctOptionIndex: 2, explanation: "Using GPS and soil sensor data, modern tractors can apply more fertilizer where it's needed and less where it isn't. This 'Variable Rate' technique saves money and is better for the environment.", hint: "The name implies that the 'rate' or amount 'varies' across the field."),
              Challenge(icon: Icons.water_drop, question: "What is 'fertigation'?", options: ["A type of organic fertilizer", "Applying fertilizer through the irrigation system", "Watering a field after fertilizing"], correctOptionIndex: 1, explanation: "Fertigation is an efficient method where dissolved fertilizer is injected directly into the irrigation water, delivering nutrients to the roots with every watering.", hint: "Look at the two parts of the word: 'fert-' and '-igation'."),
            ],
          ),
        ],
      ),
      Unit(title: "Unit 3: Protecting Your Harvest", description: "Managing pests, weeds, and diseases.", icon: Icons.shield_outlined, color: Colors.red, lessons: [
          Lesson(title: "Common Insect Pests", icon: Icons.bug_report, challenges: [
            Challenge(icon: Icons.filter_vintage, question: "Aphids are tiny insects that suck sap from plants. What is a common sign of an aphid infestation?", options: ["Holes chewed in leaves", "A sticky substance called 'honeydew'", "Tunnels in stems"], correctOptionIndex: 1, explanation: "Aphids excrete a sugary, sticky waste product called honeydew, which can attract other insects and lead to sooty mold growth.", hint: "These pests leave behind a sweet, sticky mess."),
            Challenge(icon: Icons.flare, question: "Spider mites are not actually spiders. What condition do they thrive in?", options: ["Cold and wet", "Hot and dry", "Shady and damp"], correctOptionIndex: 1, explanation: "Spider mites love hot, dusty, and dry conditions. Keeping plants well-watered and increasing humidity can help deter them.", hint: "Think of the opposite conditions of a damp spider web in a basement."),
          ]),
          Lesson(title: "Beneficial Insects", icon: Icons.hive_outlined, challenges: [
            Challenge(icon: Icons.volunteer_activism, question: "Which insect is a famous predator of aphids?", options: ["Grasshopper", "Ladybug", "Cabbage Moth"], correctOptionIndex: 1, explanation: "Ladybugs are a farmer's best friend! A single ladybug can eat up to 5,000 aphids in its lifetime, providing natural pest control.", hint: "This red and black insect is considered a sign of good luck."),
            Challenge(icon: Icons.flutter_dash, question: "Why are bees and other pollinators crucial for many crops?", options: ["They eat harmful pests", "They help plants reproduce by moving pollen", "They aerate the soil"], correctOptionIndex: 1, explanation: "Pollinators are essential for fruit production in crops like apples, almonds, and cucumbers. Without them, the plants cannot produce a harvest.", hint: "They don't eat other bugs, but they are essential for making fruits and vegetables grow."),
          ]),
          Lesson(title: "Weed Control Basics", icon: Icons.grass, challenges: [
            Challenge(icon: Icons.layers_clear, question: "What is the primary reason to control weeds in a crop field?", options: ["They look ugly", "They compete with crops for water, sunlight, and nutrients", "They attract pests"], correctOptionIndex: 1, explanation: "Weeds are aggressive competitors. If left unchecked, they can steal essential resources from your crops, significantly reducing your yield.", hint: "Think about what plants need to survive. Weeds steal those same things."),
            Challenge(icon: Icons.wb_iridescent_outlined, question: "Applying a thick layer of mulch (like straw or wood chips) helps suppress weeds by doing what?", options: ["Making the soil too hot", "Blocking sunlight from reaching weed seeds", "Poisoning the weeds"], correctOptionIndex: 1, explanation: "Most weed seeds need light to germinate. A thick layer of mulch effectively smothers them by creating a physical barrier that blocks sunlight.", hint: "What does every plant need to start growing? Mulch takes it away."),
          ]),
          Lesson(title: "Common Plant Diseases", icon: Icons.sick_outlined, challenges: [
            Challenge(icon: Icons.local_florist, question: "What does 'powdery mildew' look like on a plant?", options: ["Yellow spots", "Black, mushy stems", "White, dusty patches on leaves"], correctOptionIndex: 2, explanation: "Powdery mildew is a common fungal disease that appears as white, powder-like spots on the leaves and stems of plants, especially in humid conditions.", hint: "The name of this disease describes exactly what it looks like."),
            Challenge(icon: Icons.ac_unit, question: "The disease 'late blight', famous for the Irish Potato Famine, is what type of organism?", options: ["A virus", "A fungus-like water mold", "A bacteria"], correctOptionIndex: 1, explanation: "Late blight is caused by Phytophthora infestans, a water mold. It thrives in cool, damp weather and can destroy a tomato or potato crop very quickly.", hint: "This type of organism loves damp conditions, just like mold."),
          ]),
          Lesson(title: "Intro to IPM", icon: Icons.checklist_rtl, challenges: [
            Challenge(icon: Icons.rule, question: "In Integrated Pest Management (IPM), what is the 'action threshold'?", options: ["The point at which you must spray everything", "A specific level of pest population that requires action to prevent economic loss", "The time of day to check for pests"], correctOptionIndex: 1, explanation: "The action threshold is a key part of IPM. It means you don't take action for just one or two pests; you act when the pest numbers reach a level where they will actually cause significant harm to your crop.", hint: "This is the point where you decide it's time to take action."),
            Challenge(icon: Icons.search, question: "What is the very first step in any good IPM program?", options: ["Spraying pesticides", "Properly identifying the pest", "Harvesting the crop early"], correctOptionIndex: 1, explanation: "You can't control a problem if you don't know what it is! Correctly identifying the pest ensures you choose the most effective and least harmful control method.", hint: "Before you can solve a problem, you need to know exactly what it is."),
          ]),
        ]),
      Unit(title: "Unit 4: The Power of Planning", description: "Smart strategies for a better yield.", icon: Icons.map_outlined, color: Colors.purple, lessons: [
          Lesson(title: "Crop Rotation", icon: Icons.sync_alt, challenges: [
            Challenge(icon: Icons.coronavirus_outlined, question: "What is the main reason to practice crop rotation?", options: ["It makes the field look organized", "To break pest and disease cycles", "To use the same equipment every year"], correctOptionIndex: 1, explanation: "Many pests and soil-borne diseases are specific to one plant family. By planting a different family in that spot the next year, you starve the pests and diseases that were left behind.", hint: "Pests often look for the same meal in the same spot year after year. What if you change the menu?"),
            Challenge(icon: Icons.construction, question: "A good crop rotation plan alternates between 'heavy feeders' and 'heavy givers'. Which of these is a 'heavy giver' that adds nitrogen?", options: ["Corn", "Tomatoes", "Soybeans"], correctOptionIndex: 2, explanation: "Soybeans, like other legumes, are nitrogen-fixers, meaning they enrich the soil. Corn and tomatoes are 'heavy feeders' that use up a lot of nitrogen.", hint: "Which of these plants is a legume, known for putting nutrients back into the soil?"),
          ]),
          Lesson(title: "Companion Planting", icon: Icons.people_outline, challenges: [
            Challenge(icon: Icons.pest_control_rodent_outlined, question: "Planting marigolds around tomatoes is a classic example of companion planting. Why?", options: ["Marigolds repel certain pests like nematodes", "They provide shade for the tomatoes", "They both need the same fertilizer"], correctOptionIndex: 0, explanation: "The roots of French Marigolds release a substance that is toxic to root-knot nematodes, a common pest that attacks tomato roots.", hint: "Some plants act like bodyguards for their neighbors."),
            Challenge(icon: Icons.local_pizza_outlined, question: "The 'Three Sisters' is a Native American companion planting method. What are the three plants?", options: ["Tomato, Pepper, Onion", "Corn, Beans, Squash", "Wheat, Barley, Oats"], correctOptionIndex: 1, explanation: "The corn provides a stalk for the beans to climb, the beans add nitrogen to the soil, and the large squash leaves provide a living mulch that suppresses weeds and keeps the soil cool and moist.", hint: "These three plants work together like a team: one grows tall, one climbs, and one spreads out on the ground."),
          ]),
          Lesson(title: "Succession Planting", icon: Icons.low_priority, challenges: [
            Challenge(icon: Icons.date_range, question: "What is the goal of succession planting?", options: ["To plant everything at once", "To provide a continuous harvest over a longer period", "To plant only one type of crop"], correctOptionIndex: 1, explanation: "Succession planting involves staggering your plantings of a crop every 1-2 weeks. This ensures that you don't get all your lettuce or radishes at once, extending your harvest season.", hint: "This technique helps you avoid having your entire harvest ready on the same day."),
          ]),
          Lesson(title: "Cover Cropping", icon: Icons.eco_outlined, challenges: [
            Challenge(icon: Icons.shield_moon_outlined, question: "What is a major benefit of planting a cover crop over winter?", options: ["It keeps the field warm", "It prevents soil erosion from wind and rain", "It's easier to till in the spring"], correctOptionIndex: 1, explanation: "Bare soil is vulnerable to being washed or blown away. A cover crop acts like a protective blanket, holding the precious topsoil in place throughout the winter.", hint: "What happens to bare ground during a heavy storm? This practice prevents that."),
            Challenge(icon: Icons.grass, question: "Cover crops that are tilled back into the soil are often called what?", options: ["Cash Crops", "Green Manure", "Waste Crops"], correctOptionIndex: 1, explanation: "When a cover crop is tilled into the soil, it decomposes and adds valuable organic matter and nutrients, acting as a 'green manure' for the next crop.", hint: "It's like fertilizer, but it's made from green plants instead of animals."),
          ]),
        ]),
      Unit(title: "Unit 5: Farm Technology Today", description: "Using tech to farm smarter.", icon: Icons.smart_toy_outlined, color: Colors.teal, lessons: [
          Lesson(title: "GPS & Autosteer", icon: Icons.agriculture_outlined, challenges: [
              Challenge(icon: Icons.rule_folder_outlined, question: "What is a key benefit of using GPS autosteer on a tractor?", options: ["It lets the driver watch movies", "It reduces overlaps and gaps when planting or spraying", "It makes the tractor go faster"], correctOptionIndex: 1, explanation: "Autosteer allows for incredibly precise driving, reducing overlap. This means less wasted seed, fertilizer, and fuel, which saves significant money over thousands of acres.", hint: "Think about driving in perfectly straight lines without having to touch the steering wheel."),
          ]),
          Lesson(title: "Drones on the Farm", icon: Icons.flight_outlined, challenges: [
              Challenge(icon: Icons.camera_alt_outlined, question: "What kind of camera on a drone helps identify crop stress before it's visible to the human eye?", options: ["A normal camera", "A thermal camera", "A multispectral or NDVI camera"], correctOptionIndex: 2, explanation: "Multispectral cameras capture light that we can't see. Healthy plants reflect a lot of near-infrared light. By analyzing this, an 'NDVI' map can show stressed areas of a field days or weeks before they turn yellow.", hint: "This special camera can see light waves that are invisible to humans."),
              Challenge(icon: Icons.scatter_plot_outlined, question: "Besides scouting, what is another common use for agricultural drones?", options: ["Herding cattle", "Targeted spraying of pesticides or fertilizers", "Predicting the weather"], correctOptionIndex: 1, explanation: "Drones can be equipped with tanks to apply treatments to very specific areas of a field, such as a small patch of weeds, which is much more efficient and environmentally friendly than spraying the whole field.", hint: "These flying machines can carry a payload and apply it with pinpoint accuracy."),
          ]),
          Lesson(title: "Soil Moisture Sensors", icon: Icons.sensors, challenges: [
            Challenge(icon: Icons.water_damage_outlined, question: "How do soil moisture sensors help with irrigation?", options: ["They tell you when it's going to rain", "They measure the exact water content in the soil at different depths", "They spray water automatically"], correctOptionIndex: 1, explanation: "Instead of just guessing, these sensors give you real data on how much water is available to your crop's roots. This helps you decide exactly when and how much to water, preventing waste.", hint: "These tools give you a direct reading of how thirsty your soil is."),
          ]),
          Lesson(title: "Yield Mapping", icon: Icons.bar_chart_outlined, challenges: [
              Challenge(icon: Icons.map, question: "What does a yield map, created by a combine harvester's GPS, show a farmer?", options: ["A map of the best places to eat", "Which parts of the field produced the most and least grain", "A weather forecast for the field"], correctOptionIndex: 1, explanation: "A yield map is a powerful tool. It shows, color-coded, how the yield varied across the field. Farmers can then investigate the low-yielding areas to see if they have a soil, pest, or drainage problem.", hint: "This technology creates a color-coded map of your harvest's success."),
          ]),
          Lesson(title: "Farm Management Software", icon: Icons.calculate_outlined, challenges: [
            Challenge(icon: Icons.book_outlined, question: "What is a primary function of Farm Management Software (FMS)?", options: ["To play farming simulation games", "To keep detailed records of activities, inputs, and yields", "To automatically sell crops online"], correctOptionIndex: 1, explanation: "FMS helps farmers keep all their crucial information in one place – from planting dates and fertilizer rates to harvest yields and sales records. This data is essential for making smart business decisions.", hint: "Think of it as a digital notebook for your entire farm."),
          ]),
        ]),
      Unit(title: "Unit 6: Water Management", description: "Every drop counts.", icon: Icons.waves_outlined, color: Colors.lightBlue, lessons: [
          Lesson(title: "Irrigation Types", icon: Icons.waterfall_chart_outlined, challenges: [
            Challenge(icon: Icons.grid_on, question: "Which irrigation method loses the most water to evaporation?", options: ["Drip Irrigation", "Center-Pivot Sprinklers", "Flood Irrigation"], correctOptionIndex: 1, explanation: "Center-pivot sprinklers spray water high into the air, where wind and sun can cause significant evaporation before it even reaches the ground. Drip is the most efficient.", hint: "Which method throws water high into the air, where it can easily be blown away or dried up by the sun?"),
              Challenge(icon: Icons.water_drop, question: "Which irrigation method is the most water-efficient, delivering water directly to the plant's root zone?", options: ["Drip Irrigation", "Sprinkler Irrigation", "Furrow Irrigation"], correctOptionIndex: 0, explanation: "Drip irrigation is highly efficient because it applies water slowly and directly to the soil at the base of the plant, minimizing loss to evaporation and runoff.", hint: "This method delivers water one drop at a time."),
          ]),
          Lesson(title: "Drainage Solutions", icon: Icons.plumbing_outlined, challenges: [
            Challenge(icon: Icons.terrain, question: "What is 'subsurface drainage' or 'tile drainage'?", options: ["Digging open ditches", "Planting water-loving crops", "A network of perforated pipes installed underground"], correctOptionIndex: 2, explanation: "Tile drainage removes excess water from the soil profile through underground pipes. This prevents waterlogging and allows for earlier planting in the spring.", hint: "This solution for wet fields is hidden underground."),
          ]),
          Lesson(title: "Water Conservation", icon: Icons.savings_outlined, challenges: [
              Challenge(icon: Icons.wb_cloudy_outlined, question: "How does mulching help conserve water?", options: ["It attracts rain clouds", "It reduces evaporation from the soil surface", "It makes water wetter"], correctOptionIndex: 1, explanation: "A layer of mulch acts as a barrier between the sun and the soil, keeping the soil cooler and dramatically reducing the amount of water that is lost to evaporation.", hint: "This practice is like putting a lid on the soil to keep moisture from escaping."),
          ]),
          Lesson(title: "Drought Resilience", icon: Icons.flare_outlined, challenges: [
              Challenge(icon: Icons.grass, question: "Besides choosing drought-tolerant crops, what soil factor is most critical for drought resilience?", options: ["High pH", "High organic matter content", "Rocky texture"], correctOptionIndex: 1, explanation: "Soil with high organic matter acts like a sponge, holding much more water for longer periods. This provides a crucial reserve for plants to draw upon during dry spells.", hint: "Improving this makes your soil act like a giant sponge."),
          ]),
        ]),
      Unit(title: "Unit 7: Harvesting & Storage", description: "Bringing it all home.", icon: Icons.inventory_2_outlined, color: Colors.orange, lessons: [
          Lesson(title: "Determining Ripeness", icon: Icons.check_circle_outline, challenges: [
            Challenge(icon: Icons.colorize, question: "For many fruits like tomatoes and strawberries, what is the most obvious sign of ripeness?", options: ["Size", "Full color development", "Shape"], correctOptionIndex: 1, explanation: "While size is a factor, the development of the fruit's final, full color (e.g., a deep red for a strawberry) is the primary visual cue that it's ready for harvest.", hint: "You wouldn't want to eat a green strawberry!"),
          ]),
          Lesson(title: "Harvesting Equipment", icon: Icons.construction_outlined, challenges: [
            Challenge(icon: Icons.grain_outlined, question: "What three tasks does a modern combine harvester do in one pass?", options: ["Planting, Watering, Fertilizing", "Reaping, Threshing, Winnowing", "Tilling, Grading, Packing"], correctOptionIndex: 1, explanation: "A 'combine' does just that: it combines the actions of reaping (cutting the crop), threshing (separating the grain from the stalk), and winnowing (cleaning away the chaff).", hint: "The name of this machine is a big clue. It 'combines' multiple jobs."),
          ]),
          Lesson(title: "Post-Harvest Handling", icon: Icons.kitchen_outlined, challenges: [
            Challenge(icon: Icons.ac_unit, question: "For delicate produce like lettuce or berries, what is 'pre-cooling'?", options: ["Washing with cold water", "Rapidly removing field heat right after harvest", "Letting it sit in the shade"], correctOptionIndex: 1, explanation: "Field heat can cause produce to spoil quickly. Pre-cooling methods like hydro-cooling or forced-air cooling rapidly lower the temperature, dramatically extending shelf life.", hint: "The goal is to get the heat from the field out of the produce as fast as possible."),
          ]),
          Lesson(title: "Proper Grain Storage", icon: Icons.warehouse_outlined, challenges: [
            Challenge(icon: Icons.water_drop, question: "What is the most critical factor to control when storing grain to prevent spoilage and mold?", options: ["Temperature", "Moisture content", "Sunlight"], correctOptionIndex: 1, explanation: "Grain must be dried to a specific, low moisture level (e.g., around 15% for corn) before storage. High moisture is the primary cause of mold, insect infestation, and spoilage in a grain bin.", hint: "Mold loves damp places. How do you prevent that?"),
          ]),
        ]),
      Unit(title: "Unit 8: Sustainable Farming", description: "Farming for the future.", icon: Icons.energy_savings_leaf_outlined, color: Colors.lightGreen, lessons: [
          Lesson(title: "No-Till Farming", icon: Icons.do_not_touch_outlined, challenges: [
            Challenge(icon: Icons.compost, question: "A major benefit of no-till farming is the buildup of crop residue on the surface. What does this achieve?", options: ["It looks messy", "It increases organic matter and reduces erosion", "It makes planting harder"], correctOptionIndex: 1, explanation: "Leaving the residue from the previous crop on the field acts as a natural mulch, protecting the soil from erosion, conserving moisture, and building up valuable organic matter over time.", hint: "This practice leaves a protective 'armor' on the soil surface."),
          ]),
          Lesson(title: "Organic Certification", icon: Icons.verified_outlined, challenges: [
            Challenge(icon: Icons.block, question: "To be certified 'organic', a farm must generally avoid what?", options: ["Using tractors", "Most synthetic fertilizers and pesticides", "Selling to large grocery stores"], correctOptionIndex: 1, explanation: "Organic certification standards prohibit the use of most synthetic/chemical fertilizers, pesticides, and genetically modified organisms (GMOs).", hint: "This type of farming focuses on natural inputs."),
          ]),
          Lesson(title: "Agroforestry", icon: Icons.forest_outlined, challenges: [
            Challenge(icon: Icons.fence_outlined, question: "Planting rows of trees to create windbreaks around fields is a form of agroforestry. What is a key benefit?", options: ["It provides firewood", "It reduces wind erosion and can protect sensitive crops", "It blocks out all sunlight"], correctOptionIndex: 1, explanation: "Windbreaks slow down the wind, which reduces soil erosion and can protect high-value crops from physical damage, creating a more favorable microclimate.", hint: "Think about what a wall of trees can do on a windy day."),
          ]),
          Lesson(title: "Waterway Buffers", icon: Icons.landscape_outlined, challenges: [
            Challenge(icon: Icons.filter_alt_outlined, question: "What is the purpose of planting a 'buffer strip' of grass or trees along a stream?", options: ["To provide a nice picnic area", "To filter runoff water from the field", "To keep animals away from the water"], correctOptionIndex: 1, explanation: "Buffer strips act as natural filters. They trap sediment and absorb excess fertilizer and pesticides from field runoff, preventing these pollutants from entering the waterway and protecting water quality.", hint: "This strip of plants acts like a sponge and a filter between the field and the water."),
          ]),
        ]),
      Unit(title: "Unit 9: The Business of Farming", description: "From field to market.", icon: Icons.monetization_on_outlined, color: Colors.indigo, lessons: [
          Lesson(title: "Calculating Costs", icon: Icons.request_quote_outlined, challenges: [
            Challenge(icon: Icons.home, question: "A tractor payment or land rent is an example of what kind of cost?", options: ["Variable Cost", "Fixed Cost", "Unexpected Cost"], correctOptionIndex: 1, explanation: "Fixed costs are expenses that do not change regardless of how much you produce, such as rent, insurance, and equipment payments.", hint: "This is a cost you have to pay every month or year, no matter how much you grow."),
            Challenge(icon: Icons.local_gas_station_outlined, question: "The cost of seed, fertilizer, and fuel are examples of what?", options: ["Variable Costs", "Fixed Costs", "Capital Costs"], correctOptionIndex: 0, explanation: "Variable costs are expenses that change based on your level of production. If you plant more acres, you will spend more on seed, fertilizer, and the fuel to plant it.", hint: "The more you plant, the more of this stuff you have to buy."),
          ]),
          Lesson(title: "Marketing Your Crops", icon: Icons.storefront_outlined, challenges: [
            Challenge(icon: Icons.shopping_basket_outlined, question: "What does 'CSA' stand for in the context of farm marketing?", options: ["Crop Sales Agreement", "Community Supported Agriculture", "Corn and Soybean Association"], correctOptionIndex: 1, explanation: "In a CSA model, customers pay the farm upfront for a 'share' of the upcoming harvest, which they receive in weekly boxes. It's a great way for farms to get operating capital and build community.", hint: "This involves selling 'shares' of your harvest directly to customers."),
          ]),
          Lesson(title: "Commodity Markets", icon: Icons.trending_up_outlined, challenges: [
              Challenge(icon: Icons.receipt_long, question: "What is a 'futures contract' in agriculture?", options: ["A prediction of future weather", "An agreement to buy or sell a crop at a predetermined price on a future date", "A contract for new farm equipment"], correctOptionIndex: 1, explanation: "Farmers use futures contracts to lock in a price for their crop before it's even harvested. This helps manage the financial risk of a potential price drop at harvest time.", hint: "This is a way to sell your crop for a set price, even before you harvest it."),
          ]),
          Lesson(title: "Farm Insurance", icon: Icons.policy_outlined, challenges: [
            Challenge(icon: Icons.hail, question: "What is the most common type of farm insurance, which protects against losses from events like hail or drought?", options: ["Liability Insurance", "Crop Insurance", "Equipment Insurance"], correctOptionIndex: 1, explanation: "Crop insurance is a vital safety net that protects a farmer's income if their crop is damaged or destroyed by natural disasters, or if market prices fall dramatically.", hint: "This type of insurance protects the value of what you're growing in the field."),
          ]),
        ]),
      Unit(title: "Unit 10: Advanced Topics", description: "For the expert farmer.", icon: Icons.school_outlined, color: Colors.blueGrey, lessons: [
          Lesson(title: "Precision Agriculture", icon: Icons.gps_not_fixed_outlined, challenges: [
            Challenge(icon: Icons.hub, question: "Precision Agriculture is about managing variation within a field. What is its main goal?", options: ["To make every plant identical", "To apply inputs and manage practices at a very specific, localized level", "To use only one type of seed"], correctOptionIndex: 1, explanation: "The core idea is to move away from treating a whole field the same. Instead, technology is used to manage different zones within a field according to their specific needs, maximizing efficiency and yield.", hint: "This is about treating different parts of your field differently, based on data."),
          ]),
          Lesson(title: "Livestock Integration", icon: Icons.cruelty_free_outlined, challenges: [
            Challenge(icon: Icons.sync, question: "What is a key benefit of 'rotational grazing' for both livestock and pasture health?", options: ["It's more work for the farmer", "It gives pastures a rest period to regrow, preventing overgrazing", "It makes animals grow faster"], correctOptionIndex: 1, explanation: "By moving livestock between different paddocks, rotational grazing allows the grazed areas to recover fully. This leads to healthier pastures, reduces soil compaction, and distributes manure more evenly.", hint: "This practice involves moving animals frequently to prevent them from eating the grass too short."),
          ]),
          Lesson(title: "Genetic Engineering", icon: Icons.biotech_outlined, challenges: [
              Challenge(icon: Icons.shield, question: "A 'Bt' crop, like Bt-Corn, has been genetically engineered to do what?", options: ["Taste sweeter", "Grow taller", "Produce its own insecticide to resist certain pests"], correctOptionIndex: 2, explanation: "Bt crops contain a gene from the bacterium Bacillus thuringiensis, which produces a protein that is toxic to specific insect pests, like the European corn borer, reducing the need for sprayed insecticides.", hint: "This technology gives the plant its own built-in defense system."),
          ]),
          Lesson(title: "Carbon Sequestration", icon: Icons.public_outlined, challenges: [
              Challenge(icon: Icons.eco, question: "How can farming practices help in 'carbon sequestration'?", options: ["By releasing more carbon into the air", "By capturing and storing atmospheric carbon in the soil", "By burning crop residue"], correctOptionIndex: 1, explanation: "Practices like no-till farming and cover cropping increase the amount of organic matter in the soil. Since organic matter is carbon-based, this effectively pulls carbon dioxide from the atmosphere and stores it long-term in the ground.", hint: "This is the process of pulling a key greenhouse gas out of the air and locking it into the ground."),
          ]),
        ]),
    ];
  }
}

