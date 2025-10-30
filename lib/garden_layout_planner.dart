import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class GardenPlannerScreen extends StatefulWidget {
  const GardenPlannerScreen({super.key});

  @override
  _GardenPlannerScreenState createState() => _GardenPlannerScreenState();
}

class CropPlot {
  String id;
  Offset position;
  Size size;
  String cropType;
  Color color;
  String? aiRecommendation;

  CropPlot({
    required this.id,
    required this.position,
    required this.size,
    this.cropType = 'Empty',
    required this.color,
    this.aiRecommendation,
  });

  // Method to convert a CropPlot instance to a JSON map
  Map<String, dynamic> toJson() => {
        'id': id,
        'position': {'dx': position.dx, 'dy': position.dy},
        'size': {'width': size.width, 'height': size.height},
        'cropType': cropType,
        'color': color.value,
        'aiRecommendation': aiRecommendation,
      };

  // Factory constructor to create a CropPlot from a JSON map
  factory CropPlot.fromJson(Map<String, dynamic> json) => CropPlot(
        id: json['id'],
        position: Offset(json['position']['dx'], json['position']['dy']),
        size: Size(json['size']['width'], json['size']['height']),
        cropType: json['cropType'],
        color: Color(json['color']),
        aiRecommendation: json['aiRecommendation'],
      );
}

class _GardenPlannerScreenState extends State<GardenPlannerScreen> {
  List<CropPlot> plots = [];
  String? selectedPlotId;
  
  // Plot creation variables
  bool isCreatingPlot = false;
  Offset? dragStart;
  Offset? dragCurrent;

  bool showAIPanel = false;
  String? currentAIRecommendation;
  bool isLoadingAI = false;
  final double gridSize = 50.0;
  String searchQuery = '';

  // Plot dragging variables
  CropPlot? plotBeingDragged;
  Offset? dragStartOffset;
  Offset? currentDragPosition;

  // Save/Load variables
  static const _savedGardensKey = 'savedGardenLayouts';
  final TextEditingController _saveGardenController = TextEditingController();

  final String geminiApiKey = 'AIzaSyBu2N46EPoDLaycjonSwD8SuKoTe_QNWHU'; 
  ///
  ///AIzaSyDdi3k6-Crd0gBx4nLrJeAeX7HY-xQdWPo

  final String geminiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  final List<Map<String, dynamic>> cropTypes = [
    {'name': 'Wheat', 'color': Colors.amber[300]!, 'season': 'Winter', 'companions': ['Beans', 'Peas']},
    {'name': 'Corn', 'color': Colors.yellow[600]!, 'season': 'Summer', 'companions': ['Beans', 'Squash']},
    {'name': 'Rice', 'color': Colors.lightGreen[300]!, 'season': 'Summer', 'companions': ['Fish farming']},
    {'name': 'Soybeans', 'color': Colors.green[400]!, 'season': 'Summer', 'companions': ['Corn', 'Wheat']},
    {'name': 'Potatoes', 'color': Colors.brown[300]!, 'season': 'Spring', 'companions': ['Beans', 'Cabbage']},
    {'name': 'Tomatoes', 'color': Colors.red[400]!, 'season': 'Summer', 'companions': ['Basil', 'Peppers']},
    {'name': 'Carrots', 'color': Colors.orange[400]!, 'season': 'Spring', 'companions': ['Onions', 'Chives']},
    {'name': 'Lettuce', 'color': Colors.lightGreen[200]!, 'season': 'Spring', 'companions': ['Carrots', 'Radishes']},
    {'name': 'Onions', 'color': Colors.purple[200]!, 'season': 'Spring', 'companions': ['Carrots', 'Tomatoes']},
    {'name': 'Peppers', 'color': Colors.red[300]!, 'season': 'Summer', 'companions': ['Tomatoes', 'Basil']},
  ];

  List<Map<String, dynamic>> get filteredCrops {
    if (searchQuery.isEmpty) return cropTypes;
    return cropTypes.where((crop) => 
      crop['name'].toLowerCase().contains(searchQuery.toLowerCase())
    ).toList();
  }
  
  @override
  void dispose() {
    _saveGardenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Garden Layout Planner'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.green[600],
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _showSaveDialog,
            tooltip: 'Save Garden',
          ),
          IconButton(
            icon: const Icon(Icons.folder_open),
            onPressed: _showLoadDialog,
            tooltip: 'Load Garden',
          ),
          IconButton(
            icon: const Icon(Icons.psychology),
            onPressed: () {
              setState(() {
                showAIPanel = !showAIPanel;
              });
            },
            tooltip: 'AI Recommendations',
          ),
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: () {
              setState(() {
                plots.clear();
                selectedPlotId = null;
              });
            },
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              // Side panel for crop selection
              Container(
                width: min(300, constraints.maxWidth * 0.3),
                color: Colors.grey[100],
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        decoration: const InputDecoration(
                          labelText: 'Search crops...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) => setState(() => searchQuery = value),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Drag on grid to create plots. Tap a plot, then a crop to assign it.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredCrops.length,
                        itemBuilder: (context, index) {
                          final crop = filteredCrops[index];
                          return ListTile(
                            leading: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: crop['color'],
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: Colors.grey),
                              ),
                            ),
                            title: Text(crop['name']),
                            subtitle: Text('${crop['season']}'),
                            onTap: () {
                              if (selectedPlotId != null) {
                                setState(() {
                                  final plot = plots.firstWhere((p) => p.id == selectedPlotId);
                                  plot.cropType = crop['name'];
                                  plot.color = crop['color'];
                                });
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // Main planning area
              Expanded(
                child: Stack(
                  children: [
                    CustomPaint(
                      painter: GridPainter(gridSize: gridSize),
                      size: Size.infinite,
                    ),
                    GestureDetector(
                      onPanStart: (details) {
                        final plot = _getPlotAt(details.localPosition);
                        if (plot != null) return;
                        if (plotBeingDragged == null) {
                          setState(() {
                            isCreatingPlot = true;
                            dragStart = _snapToGrid(details.localPosition);
                            dragCurrent = dragStart;
                          });
                        }
                      },
                      onPanUpdate: (details) {
                        if (isCreatingPlot) {
                          setState(() => dragCurrent = details.localPosition);
                        }
                      },
                      onPanEnd: (details) {
                        if (isCreatingPlot && dragStart != null && dragCurrent != null) {
                          final rect = Rect.fromPoints(dragStart!, _snapToGrid(dragCurrent!));
                          if (rect.width.abs() >= gridSize && rect.height.abs() >= gridSize) {
                            _createPlot(rect);
                          }
                          setState(() {
                            isCreatingPlot = false;
                            dragStart = null;
                            dragCurrent = null;
                          });
                        }
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            ...plots.where((plot) => plot.id != plotBeingDragged?.id).map(_buildPlot),
                            if (isCreatingPlot) _buildCreatingPlot(),
                            if (plotBeingDragged != null) _buildDraggingPlot(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // AI Recommendations panel
              if (showAIPanel)
                Container(
                  width: min(300, constraints.maxWidth * 0.3),
                  color: Colors.blue[50],
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          border: Border(bottom: BorderSide(color: Colors.blue[200]!)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.psychology, color: Colors.blue[800]),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'AI Recommendations',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue[800],
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Spacer(),
                            ElevatedButton.icon(
                              icon: const Icon(Icons.grass, size: 16),
                              label: const Text('Analyze'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green[700],
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _getFullGardenAIRecommendation,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: isLoadingAI
                              ? const Center(child: CircularProgressIndicator())
                              : currentAIRecommendation != null
                                  ? SingleChildScrollView(child: Text(currentAIRecommendation!))
                                  : Text(
                                      'Use "Analyze" to get garden recommendations.',
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );
        }
      ),
    );
  }

  Offset _snapToGrid(Offset position) {
    return Offset(
      (position.dx / gridSize).roundToDouble() * gridSize,
      (position.dy / gridSize).roundToDouble() * gridSize,
    );
  }

  CropPlot? _getPlotAt(Offset position) {
    for (final plot in plots.reversed) {
      final rect = Rect.fromLTWH(plot.position.dx, plot.position.dy, plot.size.width, plot.size.height);
      if (rect.contains(position)) return plot;
    }
    return null;
  }
  
  Widget _buildPlot(CropPlot plot) {
    final isSelected = plot.id == selectedPlotId;
    
    return Positioned(
      left: plot.position.dx,
      top: plot.position.dy,
      child: GestureDetector(
        onTap: () => setState(() => selectedPlotId = plot.id),
        onPanStart: (details) {
          setState(() {
            selectedPlotId = plot.id;
            plotBeingDragged = plot;
            dragStartOffset = details.localPosition;
            currentDragPosition = plot.position;
          });
        },
        onPanUpdate: (details) {
          if (plotBeingDragged != null && plot.id == plotBeingDragged!.id) {
            setState(() => currentDragPosition = currentDragPosition! + details.delta);
          }
        },
        onPanEnd: (details) {
          if (plotBeingDragged != null && plot.id == plotBeingDragged!.id) {
            setState(() {
              plot.position = _snapToGrid(currentDragPosition!);
              plotBeingDragged = null;
              dragStartOffset = null;
              currentDragPosition = null;
            });
          }
        },
        child: Stack(
          clipBehavior: Clip.none, // Allow delete button to render outside bounds
          children: [
            Container(
              width: plot.size.width,
              height: plot.size.height,
              decoration: BoxDecoration(
                color: plot.color.withOpacity(0.7),
                border: Border.all(
                  color: isSelected ? Colors.blue : Colors.black54,
                  width: isSelected ? 3 : 1.5,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  plot.cropType,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                top: -10,
                right: -10,
                child: GestureDetector(
                  onTap: () => _deletePlotById(plot.id),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5)
                    ),
                    child: const Icon(Icons.close, size: 16, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDraggingPlot() {
    if (plotBeingDragged == null || currentDragPosition == null) return Container();
    
    return Positioned(
      left: currentDragPosition!.dx,
      top: currentDragPosition!.dy,
      child: IgnorePointer(
        child: Transform.scale(
          scale: 1.05,
          child: Container(
            width: plotBeingDragged!.size.width,
            height: plotBeingDragged!.size.height,
            decoration: BoxDecoration(
              color: plotBeingDragged!.color.withOpacity(0.8),
              borderRadius: BorderRadius.circular(4),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)],
            ),
            child: Center(
              child: Text(
                plotBeingDragged!.cropType,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCreatingPlot() {
    if (dragStart == null || dragCurrent == null) return Container();
    final rect = Rect.fromPoints(dragStart!, dragCurrent!);
    
    return Positioned(
      left: rect.left,
      top: rect.top,
      child: Container(
        width: rect.width,
        height: rect.height,
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.3),
          border: Border.all(color: Colors.green, style: BorderStyle.solid, width: 2),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  void _createPlot(Rect rect) {
    final normalizedRect = Rect.fromLTRB(
      min(rect.left, rect.right), min(rect.top, rect.bottom),
      max(rect.left, rect.right), max(rect.top, rect.bottom),
    );

    final plot = CropPlot(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      position: normalizedRect.topLeft,
      size: normalizedRect.size,
      color: Colors.grey[300]!,
    );
    
    setState(() {
      plots.add(plot);
      selectedPlotId = plot.id;
    });
  }

  void _deletePlotById(String plotId) {
    setState(() {
      plots.removeWhere((plot) => plot.id == plotId);
      if(selectedPlotId == plotId) {
        selectedPlotId = null;
      }
    });
  }
  
  Future<void> _showSaveDialog() async {
    _saveGardenController.text = 'My Garden ${DateTime.now().toShortDateString()}';
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Save Garden Layout'),
          content: TextField(
            controller: _saveGardenController,
            decoration: const InputDecoration(hintText: "Enter garden name"),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Save'),
              onPressed: () {
                _saveGardenLayout(_saveGardenController.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _saveGardenLayout(String gardenName) async {
    if (gardenName.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    
    final List<Map<String, dynamic>> plotsJson = plots.map((p) => p.toJson()).toList();
    final String plotsString = json.encode(plotsJson);
    
    final String newGardenEntry = json.encode({
      'name': gardenName,
      'plots': plotsString,
    });

    final List<String> savedGardens = prefs.getStringList(_savedGardensKey) ?? [];
    savedGardens.add(newGardenEntry);
    await prefs.setStringList(_savedGardensKey, savedGardens);
    
    if (mounted) {
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Garden "$gardenName" saved!')));
    }
  }

  Future<void> _showLoadDialog() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> savedGardensStrings = prefs.getStringList(_savedGardensKey) ?? [];
    
    if (savedGardensStrings.isEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No saved gardens found.')));
      return;
    }

    final List<Map<String, dynamic>> savedGardens = savedGardensStrings.map((g) => json.decode(g) as Map<String, dynamic>).toList();

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) {
          return SimpleDialog(
            title: const Text('Select a Garden to Load'),
            children: savedGardens.map((garden) {
              return SimpleDialogOption(
                onPressed: () {
                  _loadGardenLayout(garden['plots']);
                  Navigator.of(context).pop();
                },
                child: Text(garden['name']),
              );
            }).toList(),
          );
        },
      );
    }
  }
  
  void _loadGardenLayout(String plotsJsonString) {
    final List<dynamic> plotsJson = json.decode(plotsJsonString);
    final List<CropPlot> loadedPlots = plotsJson.map((p) => CropPlot.fromJson(p)).toList();
    
    setState(() {
      plots = loadedPlots;
      selectedPlotId = null;
    });
  }

  Future<void> _getFullGardenAIRecommendation() async {
    if (geminiApiKey == 'YOUR_API_KEY_HERE') {
      setState(() {
        currentAIRecommendation = 'Please add your Gemini API key to the code to use this feature.';
      });
      return;
    }

    setState(() {
      isLoadingAI = true;
      currentAIRecommendation = null;
    });

    try {
      final nonEmptyPlots = plots.where((plot) => plot.cropType != 'Empty').toList();
      if (nonEmptyPlots.isEmpty) {
        setState(() {
          currentAIRecommendation = "No crops placed yet. Add some crops to get garden analysis.";
        });
        return;
      }

      String gardenDescription = "The garden contains these crops:\n";
      for (final plot in nonEmptyPlots) {
        gardenDescription += "- ${plot.cropType}\n";
      }

      final prompt = '''
Analyze this garden layout:
$gardenDescription

Provide concise, actionable advice for improving this garden. Focus on companion planting benefits and conflicts.

IMPORTANT:
- Respond in bullet points.
- Respond in plain text only.
- Do NOT use markdown, lists, charts, or any special formatting.
- Keep the response under 150 words.
''';

      final response = await http.post(
        Uri.parse('$geminiUrl?key=$geminiApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{'parts': [{'text': prompt}]}],
          'generationConfig': {
            'temperature': 0.5,
            'topK': 1,
            'topP': 1,
            'maxOutputTokens': 1024, // Reduced for faster response
          }
        }),
      ).timeout(const Duration(seconds: 30)); // Added timeout

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final recommendation = data['candidates'][0]['content']['parts'][0]['text'];
        setState(() {
          currentAIRecommendation = recommendation;
        });
      } else {
        setState(() {
          currentAIRecommendation = 'Error: Received status ${response.statusCode} from AI service.';
        });
      }
    } on TimeoutException {
       setState(() {
        currentAIRecommendation = 'Error: The request to the AI service timed out.';
      });
    } catch (e) {
      setState(() {
        currentAIRecommendation = 'An unknown error occurred. Please check your connection and API Key.';
      });
    } finally {
       setState(() {
        isLoadingAI = false;
      });
    }
  }

  List<CropPlot> _getNearbyPlots(String plotId) {
    final selectedPlot = plots.firstWhere((p) => p.id == plotId);
    final selectedRect = Rect.fromLTWH(
        selectedPlot.position.dx, selectedPlot.position.dy, 
        selectedPlot.size.width, selectedPlot.size.height
    ).inflate(gridSize);

    return plots.where((plot) {
      if (plot.id == plotId || plot.cropType == 'Empty') return false;
      
      final plotRect = Rect.fromLTWH(
        plot.position.dx, plot.position.dy, 
        plot.size.width, plot.size.height
      );
      
      return selectedRect.overlaps(plotRect);
    }).toList();
  }
}

class GridPainter extends CustomPainter {
  final double gridSize;
  GridPainter({required this.gridSize});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey.withOpacity(0.3)..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

extension ShortDate on DateTime {
  String toShortDateString() {
    return "${month}/${day}/${year}";
  }
}
