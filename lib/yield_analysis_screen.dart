import 'package:flutter/material.dart';
import 'dart:math';
import 'user_manager_screen.dart';

class YieldAnalysisScreen extends StatefulWidget {
  const YieldAnalysisScreen({super.key});

  @override
  State<YieldAnalysisScreen> createState() => _YieldAnalysisScreenState();
}

class _YieldAnalysisScreenState extends State<YieldAnalysisScreen> {
  // --- State for Data Loading and Inputs ---
  List<Map<String, dynamic>> _historicalLogs = [];
  bool _isLoadingHistory = true;
  int? _selectedLogTimestamp;

  // --- State for User-Modifiable Inputs ---
  String? _selectedCrop;
  final TextEditingController _areaController = TextEditingController(text: "1");
  String _areaUnit = 'acres';
  
  final List<String> _selectedFertilizers = [];
  final List<String> _selectedPests = [];
  final List<String> _selectedDiseases = [];
  
  // State for calculation results
  Map<String, dynamic>? _yieldResult;
  
  // --- Data Lists for Dropdowns and Analysis ---
  final Map<String, Map<String, dynamic>> _cropBaselineYields = {
    'Corn': {'yield': 180, 'unit': 'bushels/acre'},
    'Wheat': {'yield': 60, 'unit': 'bushels/acre'},
    'Soybean': {'yield': 50, 'unit': 'bushels/acre'},
    'Tomato': {'yield': 40, 'unit': 'tons/acre'},
    'Potatoes': {'yield': 25, 'unit': 'tons/acre'},
    'Cotton': {'yield': 800, 'unit': 'lbs/acre'},
    'Rice': {'yield': 7500, 'unit': 'lbs/acre'},
    'Barley': {'yield': 70, 'unit': 'bushels/acre'},
  };

  final Map<String, double> _fertilizerAdjustments = {
    'Urea': 2.5, 'Ammonium Nitrate': 2.8, 'Anhydrous Ammonia': 3.0,
    'Diammonium Phosphate (DAP)': 2.2, 'Monoammonium Phosphate (MAP)': 2.1,
    'Potassium Chloride': 1.8, 'Potassium Sulfate': 1.9, 'Potassium Nitrate': 2.0,
    'Triple Superphosphate (TSP)': 1.5, 'Calcium Nitrate': 1.0, 
    'Magnesium Sulfate (Epsom Salt)': 0.8, 'Gypsum': 0.5, 'Lime': 0.6,
    'Compost': 1.5, 'Manure': 1.2, 'Fish Emulsion': 1.4, 'Blood Meal': 1.8, 'Bone Meal': 1.6,
    'Rock Phosphate': 1.0, 'Seaweed Extract': 1.1, 'Liquid Kelp': 1.1,
    'Zinc Sulfate': 0.5, 'Iron Sulfate': 0.5, 'Boron': 0.6, 'Copper Sulfate': 0.4, 'Manganese Sulfate': 0.4,
  };

  final Map<String, double> _pestAdjustments = {
    'Aphids': -9.0, 'Whiteflies': -8.0, 'Thrips': -7.0, 'Spider Mites': -10.0,
    'Mealybugs': -8.5, 'Scale Insects': -9.5, 'Stink Bugs': -7.5,
    'Corn Earworm': -12.0, 'Cutworms': -15.0, 'Armyworms': -11.0, 'Grasshoppers': -8.0,
    'Caterpillars': -9.0, 'Japanese Beetle': -10.0, 'Colorado Potato Beetle': -14.0,
    'Flea Beetles': -6.0, 'Codling Moth': -11.0, 'Squash Vine Borer': -16.0,
    'Cabbage Looper': -9.0, 'Tomato Hornworm': -10.0,
    'Slugs & Snails': -7.0, 'Nematodes (Root-Knot)': -18.0,
  };
  
  final Map<String, double> _diseaseAdjustments = {
    'Powdery Mildew': -10.0, 'Downy Mildew': -11.0, 'Rust': -12.0,
    'Blight (Early/Late)': -15.0, 'Fusarium Wilt': -18.0, 'Root Rot': -20.0,
    'Verticillium Wilt': -17.0, 'Anthracnose': -13.0, 'Clubroot': -16.0,
    'Botrytis (Gray Mold)': -12.0, 'Scab (Apple/Potato)': -10.0, 'Damping Off': -25.0,
    'Black Spot': -9.0, 'Leaf Curl': -11.0,
    'Bacterial Spot': -9.0, 'Bacterial Canker': -14.0, 'Fire Blight': -19.0,
    'Mosaic Virus': -16.0, 'Spotted Wilt Virus': -18.0,
  };

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    final logs = await UserInfoManager.getIrrigationHistory();
    // Sort by most recent first
    logs.sort((a, b) => (b['timestamp'] as int).compareTo(a['timestamp'] as int));
    if (mounted) {
      setState(() {
        _historicalLogs = logs;
        _isLoadingHistory = false;
      });
    }
  }

  /// Loads data from a specific historical log into the input fields.
  void _loadDataFromLog(int? timestamp) {
    if (timestamp == null) return;
    
    final log = _historicalLogs.firstWhere((log) => log['timestamp'] == timestamp);
    
    setState(() {
      _selectedLogTimestamp = timestamp;
      _selectedCrop = log['crop'];
      _areaController.text = log['area']?.toString() ?? '1';
      _areaUnit = log['areaUnit'] ?? 'acres';

      _selectedFertilizers.clear();
      if (log['fertilizers'] is List) {
        _selectedFertilizers.addAll(List<String>.from(log['fertilizers']));
      }

      _selectedPests.clear();
      if (log['pests'] is List) {
        _selectedPests.addAll(List<String>.from(log['pests']));
      }
      
      _selectedDiseases.clear();
      if (log['diseases'] is List) {
        _selectedDiseases.addAll(List<String>.from(log['diseases']));
      }

      _yieldResult = null;
    });
  }

  /// Performs the yield calculation based on the selected historical log and any user modifications.
  void _calculateYield() {
    if (_selectedLogTimestamp == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a historical log first.')));
      return;
    }
    
    final originalLog = _historicalLogs.firstWhere((log) => log['timestamp'] == _selectedLogTimestamp);
    final crop = originalLog['crop'];

    if (crop == null) return;

    final area = double.tryParse(_areaController.text) ?? 1.0;
    final baseline = _cropBaselineYields[crop];
    if (baseline == null) {
      setState(() => _yieldResult = {'error': 'No baseline data for $crop'});
      return;
    }

    final double baselineYieldPerAcre = (baseline['yield'] as num).toDouble();
    final String yieldUnit = baseline['unit'];
    double totalPotentialYield = baselineYieldPerAcre * area;
    double currentEstimatedYield = totalPotentialYield;
    double totalAdjustment = 0;

    // --- Adjustments from the original log's environmental conditions ---
    final recommendation = (originalLog['recommendation'] as String?)?.toLowerCase() ?? '';
    if (recommendation.contains('urgent') || recommendation.contains('deficit')) totalAdjustment -= 5;
    if (recommendation.contains('excessive')) totalAdjustment -= 4;

    final temp = (originalLog['temperature'] as num?)?.toDouble();
    if (temp != null) {
        if (temp > 88.0) totalAdjustment -= 3; // Heat stress
        if (temp < 60.0) totalAdjustment -= 2; // Cold stress
    }
    
    // --- Adjustments from the (potentially modified) input fields ---
    for (var item in _selectedFertilizers) { totalAdjustment += _fertilizerAdjustments[item] ?? 0; }
    for (var item in _selectedPests) { totalAdjustment += _pestAdjustments[item] ?? 0; }
    for (var item in _selectedDiseases) { totalAdjustment += _diseaseAdjustments[item] ?? 0; }

    currentEstimatedYield *= (1 + (totalAdjustment / 100.0));

    setState(() {
      _yieldResult = {
        'baselineYield': totalPotentialYield,
        'estimatedYield': currentEstimatedYield.clamp(0, double.infinity),
        'unit': yieldUnit.replaceAll('/acre', ''),
        'area': area,
        'areaUnit': _areaUnit,
        'positives': List<String>.from(_selectedFertilizers),
        'negatives': [..._selectedPests, ..._selectedDiseases],
      };
    });
  }
  
  @override
  void dispose() {
    _areaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historical Yield Analysis')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildInputCard(),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.calculate),
              label: const Text('Analyze Selected Log'),
              onPressed: _calculateYield,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            if (_yieldResult != null)
              _buildYieldCard(_selectedCrop!, _yieldResult!),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Log Selection Dropdown ---
            if (_isLoadingHistory)
              const Center(child: CircularProgressIndicator())
            else if (_historicalLogs.isEmpty)
              const Center(child: Text("No historical data found."))
            else
              DropdownButtonFormField<int>(
                value: _selectedLogTimestamp,
                hint: const Text('Select a historical log to analyze...'),
                isExpanded: true,
                items: _historicalLogs.map<DropdownMenuItem<int>>((log) {
                  final date = DateTime.fromMillisecondsSinceEpoch(log['timestamp']);
                  final displayText = "${log['crop']} (${log['source']}) - ${date.month}/${date.day}/${date.year}";
                  return DropdownMenuItem<int>(value: log['timestamp'], child: Text(displayText, overflow: TextOverflow.ellipsis));
                }).toList(),
                onChanged: _loadDataFromLog,
                decoration: const InputDecoration(labelText: 'Log Entry', border: OutlineInputBorder()),
              ),
            
            // --- Display/Edit loaded data ---
            if (_selectedLogTimestamp != null) ...[
              const Divider(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _areaController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(labelText: 'Area', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: _areaUnit,
                    items: ['acres', 'hectares'].map((unit) => DropdownMenuItem(value: unit, child: Text(unit))).toList(),
                    onChanged: (value) => setState(() => _areaUnit = value ?? 'acres'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSearchableMultiSelect("Fertilizers", _fertilizerAdjustments.keys.toList(), _selectedFertilizers, Icons.add_circle_outline, Colors.green),
              const SizedBox(height: 16),
              _buildSearchableMultiSelect("Pests", _pestAdjustments.keys.toList(), _selectedPests, Icons.bug_report, Colors.orange),
              const SizedBox(height: 16),
              _buildSearchableMultiSelect("Diseases", _diseaseAdjustments.keys.toList(), _selectedDiseases, Icons.local_florist, Colors.red),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSearchableMultiSelect(String title, List<String> allItems, List<String> selectedItems, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: selectedItems.map((item) => Chip(
            label: Text(item),
            onDeleted: () => setState(() {
              selectedItems.remove(item);
              _yieldResult = null;
            }),
          )).toList(),
        ),
        Autocomplete<String>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text == '') return const Iterable<String>.empty();
            return allItems.where((option) => option.toLowerCase().contains(textEditingValue.text.toLowerCase()) && !selectedItems.contains(option));
          },
          onSelected: (String selection) {
            setState(() {
              selectedItems.add(selection);
              _yieldResult = null;
            });
          },
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(hintText: 'Search for $title...', prefixIcon: Icon(icon, color: color), border: const OutlineInputBorder()),
              onEditingComplete: () {
                controller.clear();
                focusNode.unfocus();
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildYieldCard(String cropName, Map<String, dynamic> data) {
    if (data['error'] != null) {
      return Card(child: ListTile(title: Text(cropName), subtitle: Text(data['error'])));
    }
    final double baseline = data['baselineYield'];
    final double estimated = data['estimatedYield'];
    final String unit = data['unit'];
    final double area = data['area'];
    final String areaUnit = data['areaUnit'];
    final percentage = (baseline > 0) ? (estimated / baseline * 100) : 0;
    final Color scoreColor = percentage >= 90 ? Colors.green : percentage > 70 ? Colors.orange : Colors.red;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Analysis for $cropName ($area $areaUnit)', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildYieldStat("Baseline Potential", baseline, unit),
                _buildYieldStat("Estimated Yield", estimated, unit, isPrimary: true),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: percentage.clamp(0, 100) / 100,
              minHeight: 12,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(scoreColor),
            ),
            Center(child: Text('${percentage.toStringAsFixed(1)}% of Potential', style: TextStyle(color: scoreColor, fontWeight: FontWeight.bold))),
            const Divider(height: 32),
            if (data['positives'].isNotEmpty) ...[
              Text('Positive Influences:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.green[800])),
              ...data['positives'].map<Widget>((p) => ListTile(dense: true, leading: const Icon(Icons.add_circle_outline, color: Colors.green), title: Text(p))).toList(),
            ],
            if (data['negatives'].isNotEmpty) ...[
              Text('Negative Influences:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.red[800])),
              ...data['negatives'].map<Widget>((n) => ListTile(dense: true, leading: const Icon(Icons.remove_circle_outline, color: Colors.red), title: Text(n))).toList(),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildYieldStat(String label, double value, String unit, {bool isPrimary = false}) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: isPrimary ? 14 : 12)),
        Text(
          '${value.toStringAsFixed(1)} $unit',
          style: TextStyle(fontSize: isPrimary ? 24 : 18, fontWeight: FontWeight.bold, color: isPrimary ? Colors.black87 : Colors.grey.shade800),
        ),
      ],
    );
  }
}
