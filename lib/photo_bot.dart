import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

// This is the main screen for the Plant Health Analyzer feature.
class PlantAnalysisScreen extends StatefulWidget {
  const PlantAnalysisScreen({super.key});

  @override
  State<PlantAnalysisScreen> createState() => _PlantAnalysisScreenState();
}

class _PlantAnalysisScreenState extends State<PlantAnalysisScreen> {
  // Use Uint8List for cross-platform compatibility (web, mobile, desktop).
  Uint8List? _imageBytes;
  Map<String, dynamic>? _analysisResult;
  bool _isLoading = false;
  String? _errorMessage;
  String? _imageName;

  /// Handles picking an image from the device gallery.
  Future<void> _pickImage() async {
    // Reset state before picking a new image.
    setState(() {
      _imageBytes = null;
      _analysisResult = null;
      _errorMessage = null;
      _imageName = null;
    });

    try {
      final ImagePicker picker = ImagePicker();
      // Use pickImage which is a unified method for all platforms.
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200, // Constrain image size for performance
        maxHeight: 1200,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() {
          _imageBytes = bytes;
          _imageName = pickedFile.name;
        });
      }
    } catch (e) {
      setState(() => _errorMessage = "Error picking image: ${e.toString()}");
    }
  }

  /// Sends the selected image to the analysis service.
  Future<void> _analyzeImage() async {
    if (_imageBytes == null || _imageBytes!.isEmpty) {
        setState(() => _errorMessage = "Please select an image first.");
        return;
    }

    setState(() {
      _isLoading = true;
      _analysisResult = null;
      _errorMessage = null;
    });

    try {
      final result = await PlantAnalysisService().analyzePlantImage(_imageBytes!);
      setState(() => _analysisResult = result);
    } catch (e) {
      setState(() => _analysisResult = {'error': e.toString()});
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plant Health Analyzer')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Display error messages if any
            if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(12.0),
                margin: const EdgeInsets.only(bottom: 16.0),
                decoration: BoxDecoration(
                  color: Colors.red[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _errorMessage!,
                  style: TextStyle(color: Colors.red[800], fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            
            // Image preview container
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: _imageBytes == null
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.photo_library_outlined, size: 60, color: Colors.grey),
                          SizedBox(height: 10),
                          Text('Select an image to begin', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    )
                  // Use Image.memory for Uint8List
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(_imageBytes!, fit: BoxFit.contain)
                  ),
            ),
            
            const SizedBox(height: 20),
            
            // Image selection button
            ElevatedButton.icon(
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(_imageName ?? 'Select Image'),
              onPressed: _isLoading ? null : _pickImage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Analyze button
            if (_imageBytes != null)
              ElevatedButton(
                onPressed: _isLoading ? null : _analyzeImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                      )
                    : const Text('Analyze Plant'),
              ),
            
            const SizedBox(height: 30),
            
            // Display analysis results
            if (_analysisResult != null) _buildAnalysisResult(),
          ],
        ),
      ),
    );
  }

  /// Builds the widget to display the analysis results in a structured card.
  Widget _buildAnalysisResult() {
    if (_analysisResult == null) return const SizedBox.shrink();

    // Handle API or parsing errors first
    if (_analysisResult!.containsKey('error')) {
      return Card(
        color: Colors.red[50],
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Error: ${_analysisResult!['error']}',
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }
    
    // Handle case where no plant is detected
    if (_analysisResult!['plant_detected'] == false) {
      return Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: ListTile(
            leading: Icon(Icons.error_outline, color: Colors.orange, size: 32),
            title: Text('No Plant Detected', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            subtitle: Text('Could not find a plant in the provided image. Please try another one.'),
          )
        ),
      );
    }

    // Safely access nested data
    final plantInfo = _analysisResult!['plant_info'] as Map<String, dynamic>? ?? {};
    final healthAssessment = _analysisResult!['health_assessment'] as Map<String, dynamic>? ?? {};
    final issues = healthAssessment['issues'] as List<dynamic>? ?? [];
    final recommendations = _analysisResult!['care_recommendations'] as List<dynamic>? ?? [];
    
    return Card(
      elevation: 4,
      shadowColor: Colors.green.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant identification
            ListTile(
              leading: Icon(Icons.local_florist, color: Colors.green[600], size: 32),
              title: Text(plantInfo['common_name'] ?? 'Unknown Plant', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              subtitle: Text(plantInfo['scientific_name'] ?? 'N/A', style: const TextStyle(fontStyle: FontStyle.italic)),
            ),
            
            // Maturity stage
            ListTile(
              leading: Icon(Icons.timeline, color: Colors.blue[600]),
              title: const Text('Growth Stage'),
              subtitle: Text(plantInfo['maturity_stage'] ?? 'N/A', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            
            const Divider(height: 20),
            
            // Health status
            ListTile(
              leading: Icon(
                Icons.health_and_safety, 
                color: _getStatusColor(healthAssessment['status'] as String? ?? ''),
                size: 32,
              ),
              title: const Text('Health Status', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                healthAssessment['status'] ?? 'Unknown', 
                style: TextStyle(
                  color: _getStatusColor(healthAssessment['status'] as String? ?? ''),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            
            // Health issues list
            if (issues.isNotEmpty)
              ...issues.map<Widget>((issue) {
                  final issueMap = issue as Map<String, dynamic>;
                  return ListTile(
                    leading: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                    title: Text(issueMap['issue_type'] ?? 'Issue'),
                    subtitle: Text(issueMap['description'] ?? 'No details.'),
                    trailing: Chip(
                      label: Text(issueMap['confidence'] ?? 'N/A'),
                      backgroundColor: _getConfidenceColor(issueMap['confidence'] as String? ?? ''),
                      labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  );
                },
              ),
            
            const Divider(height: 20),
            
            // Care recommendations
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Text(
                'Care Recommendations:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
              ),
            ),
            if (recommendations.isNotEmpty)
              ...recommendations.map<Widget>((rec) => ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Colors.green[700]),
                  title: Text(rec as String? ?? 'No recommendation.'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Returns a color based on the plant's health status.
  Color _getStatusColor(String status) {
    status = status.toLowerCase();
    if (status.contains('healthy')) return Colors.green;
    if (status.contains('stressed')) return Colors.orange;
    return Colors.red;
  }

  /// Returns a color based on the confidence level of a diagnosis.
  Color _getConfidenceColor(String confidence) {
    confidence = confidence.toLowerCase();
    if (confidence.contains('high')) return Colors.red[100]!;
    if (confidence.contains('medium')) return Colors.orange[100]!;
    return Colors.green[100]!;
  }
}

class PlantAnalysisService {

  static const String _apiKey = 'AIzaSyBu2N46EPoDLaycjonSwD8SuKoTe_QNWHU';
  ///
  ///AIzaSyDdi3k6-Crd0gBx4nLrJeAeX7HY-xQdWPo
  static const String _apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey';

  /// Analyzes the plant image by sending it to the Gemini API.
  Future<Map<String, dynamic>> analyzePlantImage(Uint8List imageBytes) async {
 
    if (_apiKey == 'YOUR_API_KEY_HERE') {
      return {'error': 'API Key not set. Please replace "YOUR_API_KEY_HERE" in the code.'};
    }
    
    try {
      final base64Image = base64Encode(imageBytes);

      // This prompt guides the AI to provide a structured JSON response.
      const String prompt = """
      **Agricultural Image Analysis Instructions**

      1. **Image Verification**:
        - If no plant is visible, return: {"plant_detected": false}

      2. **Plant Identification**:
        - Identify common and scientific names.
        - Determine growth stage: Seedling, Vegetative, Flowering, Fruiting, Mature.

      3. **Health Assessment**:
        - Check for color abnormalities (yellowing, browning, spotting).
        - Examine leaf structure (wilting, curling, holes).
        - Identify signs of pests or diseases.
        - Note any growth abnormalities.
        - Provide an overall status: Healthy, Stressed, or Unhealthy.

      4. **Care Recommendations**:
        - Provide 3-5 actionable care steps.
        - Focus on water, sunlight, nutrients, and pest control.

      **Output Format (JSON ONLY)**:
      {
        "plant_detected": true,
        "plant_info": {
          "common_name": "Tomato",
          "scientific_name": "Solanum lycopersicum",
          "maturity_stage": "Fruiting"
        },
        "health_assessment": {
          "status": "Stressed",
          "issues": [
            {
              "issue_type": "Nutrient Deficiency",
              "description": "Yellowing lower leaves indicate nitrogen deficiency.",
              "confidence": "High"
            }
          ]
        },
        "care_recommendations": [
          "Apply a balanced fertilizer with higher nitrogen content.",
          "Inspect leaves for pests and apply neem oil if needed.",
          "Ensure consistent soil moisture."
        ]
      }
      """;

      final payload = {
        "contents": [
          {
            "parts": [
              {"text": prompt},
              {
                "inline_data": {
                  // Use a general mime type that works for most images.
                  "mime_type": "image/jpeg",
                  "data": base64Image
                }
              }
            ]
          }
        ],
        "generationConfig": {
          "temperature": 0.4,
          "maxOutputTokens": 2048,
          // Crucial for getting a JSON object back.
          "response_mime_type": "application/json"
        }
      };

      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(payload),
      );

      return _parseResponse(response);

    } catch (e) {
      // Catch network errors or other exceptions during the request.
      return {'error': 'Analysis request failed: ${e.toString()}'};
    }
  }

  /// Parses the HTTP response from the Gemini API.
  Map<String, dynamic> _parseResponse(http.Response response) {
    if (response.statusCode != 200) {
      return {'error': 'API Error ${response.statusCode}: ${response.body}'};
    }

    try {
      final responseBody = json.decode(response.body);
      
      // Navigate through the Gemini API's response structure.
      final content = responseBody['candidates'][0]['content']['parts'][0]['text'];
      
      // The actual result is a JSON string within the 'text' field.
      return json.decode(content);
    } catch (e) {
      // This catches errors if the response is not valid JSON
      // or doesn't have the expected structure.
      return {'error': 'Failed to parse API response: $e'};
    }
  }
}
