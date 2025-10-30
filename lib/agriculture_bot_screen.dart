import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

/// Agriculture expert chatbot leveraging Gemini AI with subject specific constraints
///
/// Features:
/// - Strict farming topic enforcement
/// - Metric units requirement
/// - Time-aware responses
/// - Bulleted answers
/// - Example question suggestions
class AgricultureAIBot extends StatefulWidget {
  /// Creates an [AgricultureAIBot] widget.
  ///
  /// @param {Key} key - The widget's key.
  const AgricultureAIBot({super.key});

  @override
  _AgricultureAIBotState createState() => _AgricultureAIBotState();
}

class _AgricultureAIBotState extends State<AgricultureAIBot> {
  /// Controller for the text input field where the user types messages.
  final TextEditingController _controller = TextEditingController();

  /// A list to store all chat messages (user and bot).
  final List<ChatMessage> _messages = [];

  /// A boolean indicating whether an AI response is currently being loaded.
  bool _isLoading = false;

  // API configuration
  /// The API key for accessing the Gemini AI service.
final String _apiKey = 'AIzaSyBu2N46EPoDLaycjonSwD8SuKoTe_QNWHU'; 

  /// The base URL for the Gemini AI API endpoint.
  /// NOTE: Switched to the gemini-pro model as a stable alternative.
  final String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  /// Core system prompt shaping AI behavior.
  final String _systemPrompt =
      '''You are AgriExpert, a farming specialist AI. Strict rules:
1. ONLY answer questions about agriculture and farming
2. For non-farming questions, respond: "I specialize in agricultural topics. Please ask about farming, crops, soil, or livestock."
3. Use metric units
4. Current date: ${DateTime.now().toString().substring(0, 10)}
5. Provide practical, actionable advice
6. Example response to "How to grow wheat":
   "Wheat cultivation steps:
   - Plant in well-drained soil pH 6-7
   - Sow seeds 2-4cm deep
   - Maintain 15-20°C temperature
   - Harvest when grains are hard"''';

  /// Handles user message submission and AI response generation.
  ///
  /// Flow:
  /// 1. Validate non-empty input.
  /// 2. Add user message to history.
  /// 3. Make API call with safety filters and response shaping.
  /// 4. Handle success/error states.
  /// 5. Update chat history with response.
  ///
  /// @return A Future that completes when the message is sent and response is handled.
  void _sendMessage() async {
    if (_controller.text.isEmpty) return;

    final userMessage = _controller.text;
    _addMessage(userMessage, true);
    _controller.clear();

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl?key=$_apiKey'),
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
          // Apply system prompt to constrain AI behavior
          "systemInstruction": {
            "parts": [
              {"text": _systemPrompt}
            ]
          },
          // Safety filters to block harmful content
          "safetySettings": [
            {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_ONLY_HIGH"},
            {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_ONLY_HIGH"},
          ],
          // Response tuning parameters:
          // - Lower temperature = more focused responses
          // - topP = 0.7 balances creativity/relevance
          // - Token limit prevents verbose answers
          "generationConfig": {
            "temperature": 0.3,
            "topP": 0.7,
            "maxOutputTokens": 1024
          }
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final botResponse = responseData['candidates'][0]['content']['parts'][0]['text'];
        _addMessage(botResponse, false);
      } else {
        final errorMessage = responseData['error']?['message'] ?? 'Unknown error';
        _addMessage("Error: $errorMessage", false);
      }
    } catch (e) {
      _addMessage("Connection error", false);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Adds a message to the chat history with proper user/bot styling.
  ///
  /// @param {String} text - The content of the message.
  /// @param {bool} isUser - True if the message is from the user, false if from the bot.
  /// @return {void}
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AgriExpert'),
        backgroundColor: Colors.green[800],
        actions: [
          // Quick access to common farming questions
          IconButton(
            icon: const Icon(Icons.agriculture),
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
                        Text(
                          'Ask about farming!',
                          style: TextStyle(
                            color: Colors.green[600],
                            fontSize: 18,
                          ),
                        )
                      ],
                    ),
                  )
                : ListView.builder(
                    reverse: true, // New messages at bottom
                    itemCount: _messages.length,
                    itemBuilder: (context, index) => _messages[index],
                  ),
          ),
          // Loading indicator with themed colors
          if (_isLoading)
            LinearProgressIndicator(
              backgroundColor: Colors.green[50],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green[600]!),
            ),
          // Input area with elevation shadow
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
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
                      hintText: 'Ask farming question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.green[50],
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                    ),
                    maxLines: null, // Support multi-line input
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 12),
                FloatingActionButton.small(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                  onPressed: _sendMessage,
                  child: const Icon(Icons.send_rounded),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Shows a dialog with common farming question examples.
  ///
  /// @return {void}
  void _showExamples() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🌱 Example Questions'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildExample('How to improve soil quality?'),
              _buildExample('Best time to plant corn?'),
              _buildExample('Natural pest control methods?'),
              _buildExample('Water requirements for rice?'),
            ],
          ),
        ),
      ),
    );
  }

  /// @param {String} text - The text of the example question.
  /// @return {Widget} A ListTile widget representing the example question.
  Widget _buildExample(String text) {
    return ListTile(
      title: Text(text),
      leading: Icon(Icons.spa, color: Colors.green[600]),
      onTap: () {
        Navigator.pop(context);
        _controller.text = text;
        _sendMessage();
      },
    );
  }
}

/// Custom chat message bubble with markdown support.
///
/// Implements:
/// - Different styling for user/bot messages
/// - Avatar indicators
/// - Markdown formatting for lists and emphasis
/// - Responsive layout for various message lengths
class ChatMessage extends StatelessWidget {
  /// The text content of the chat message.
  final String text;

  /// A boolean indicating whether the message is from the user (true) or the bot (false).
  final bool isUser;

  /// Creates a [ChatMessage] widget.
  ///
  /// @param {Key} key - The widget's key.
  /// @param {String} text - The text content of the message.
  /// @param {bool} isUser - True if the message is from the user, false otherwise.
  const ChatMessage({
    super.key,
    required this.text,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            CircleAvatar(
              backgroundColor: Colors.green[600],
              child: const Icon(Icons.eco, color: Colors.white),
            ),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Colors.blue[50] : Colors.green[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: MarkdownBody(
                data: text,
                styleSheet: MarkdownStyleSheet(
                  p: TextStyle(
                    color: Colors.grey[800],
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          if (isUser)
            const CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white),
            ),
        ],
      ),
    );
  }
}