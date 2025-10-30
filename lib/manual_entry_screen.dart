import 'package:flutter/material.dart';
import 'dart:math';
import 'user_manager_screen.dart';

class CropCoefficient {
  final String cropName;
  final double kcIni;
  final double kcMid;
  final double kcEnd;
  final int iniDays;
  final int devDays;
  final int midDays;
  final int lateDays;

  CropCoefficient({
    required this.cropName,
    required this.kcIni,
    required this.kcMid,
    required this.kcEnd,
    required this.iniDays,
    required this.devDays,
    required this.midDays,
    required this.lateDays,
  });

  int get totalDays => iniDays + devDays + midDays + lateDays;

  double getKcForStage(String stage) {
    switch (stage) {
      case 'Germination':
        return kcIni;
      case 'Vegetative':
        return kcIni + (kcMid - kcIni) * 0.5;
      case 'Flowering':
        return kcMid;
      case 'Fruiting':
        return kcMid;
      case 'Maturity':
        return kcEnd;
      default:
        return kcMid;
    }
  }
}

class ManualEntryScreen extends StatefulWidget {
  final Map<String, dynamic>? initialEvent;

  const ManualEntryScreen({super.key, this.initialEvent});

  @override
  ManualEntryScreenState createState() => ManualEntryScreenState();
}

class ManualEntryScreenState extends State<ManualEntryScreen> {
  double temperature = 75.0;
  String selectedCrop = 'Corn';
  String cropStage = 'Vegetative';
  double soilMoisture = 60.0;
  double waterNeeded = 0.0;
  double waterApplied = 0.0;
  bool hasIrrigated = false;
  String irrigationAdvice = '';
  TextEditingController searchController = TextEditingController();
  List<String> filteredCrops = [];
  final List<String> cropStages = [
    'Germination',
    'Vegetative',
    'Flowering',
    'Fruiting',
    'Maturity'
  ];

  final Map<String, CropCoefficient> cropCoefficients = {
    "Corn": CropCoefficient(
        cropName: 'Corn',
        kcIni: 0.3,
        kcMid: 1.2,
        kcEnd: 0.35,
        iniDays: 25,
        devDays: 40,
        midDays: 45,
        lateDays: 30),
    "Wheat": CropCoefficient(
        cropName: 'Wheat',
        kcIni: 0.3,
        kcMid: 1.15,
        kcEnd: 0.4,
        iniDays: 20,
        devDays: 30,
        midDays: 60,
        lateDays: 40),
    "Rice": CropCoefficient(
        cropName: 'Rice',
        kcIni: 1.05,
        kcMid: 1.2,
        kcEnd: 0.9,
        iniDays: 30,
        devDays: 30,
        midDays: 60,
        lateDays: 30),
    "Soybean": CropCoefficient(
        cropName: 'Soybean',
        kcIni: 0.4,
        kcMid: 1.15,
        kcEnd: 0.5,
        iniDays: 20,
        devDays: 30,
        midDays: 60,
        lateDays: 30),
    "Tomato": CropCoefficient(
        cropName: 'Tomato',
        kcIni: 0.6,
        kcMid: 1.15,
        kcEnd: 0.8,
        iniDays: 30,
        devDays: 40,
        midDays: 45,
        lateDays: 30),
    "Potatoes": CropCoefficient(
        cropName: 'Potatoes',
        kcIni: 0.5,
        kcMid: 1.15,
        kcEnd: 0.75,
        iniDays: 25,
        devDays: 30,
        midDays: 45,
        lateDays: 30),
    "Cotton": CropCoefficient(
        cropName: 'Cotton',
        kcIni: 0.35,
        kcMid: 1.2,
        kcEnd: 0.7,
        iniDays: 30,
        devDays: 50,
        midDays: 60,
        lateDays: 55),
    "Barley": CropCoefficient(
        cropName: 'Barley',
        kcIni: 0.3,
        kcMid: 1.15,
        kcEnd: 0.25,
        iniDays: 15,
        devDays: 25,
        midDays: 50,
        lateDays: 30),
    "Beans": CropCoefficient(
        cropName: 'Beans',
        kcIni: 0.4,
        kcMid: 1.15,
        kcEnd: 0.35,
        iniDays: 20,
        devDays: 30,
        midDays: 40,
        lateDays: 20),
    "Peas": CropCoefficient(
        cropName: 'Peas',
        kcIni: 0.5,
        kcMid: 1.15,
        kcEnd: 1.0,
        iniDays: 15,
        devDays: 25,
        midDays: 35,
        lateDays: 15),
    "Onion": CropCoefficient(
        cropName: 'Onion',
        kcIni: 0.7,
        kcMid: 1.05,
        kcEnd: 0.75,
        iniDays: 15,
        devDays: 25,
        midDays: 70,
        lateDays: 40),
    "Cabbage": CropCoefficient(
        cropName: 'Cabbage',
        kcIni: 0.7,
        kcMid: 1.05,
        kcEnd: 0.95,
        iniDays: 40,
        devDays: 60,
        midDays: 50,
        lateDays: 15),
    "Carrot": CropCoefficient(
        cropName: 'Carrot',
        kcIni: 0.7,
        kcMid: 1.05,
        kcEnd: 0.95,
        iniDays: 20,
        devDays: 30,
        midDays: 50,
        lateDays: 30),
    "Cucumber": CropCoefficient(
        cropName: 'Cucumber',
        kcIni: 0.6,
        kcMid: 1.0,
        kcEnd: 0.75,
        iniDays: 20,
        devDays: 30,
        midDays: 40,
        lateDays: 15),
    "Lettuce": CropCoefficient(
        cropName: 'Lettuce',
        kcIni: 0.7,
        kcMid: 1.0,
        kcEnd: 0.95,
        iniDays: 20,
        devDays: 30,
        midDays: 15,
        lateDays: 10),
    "Sunflower": CropCoefficient(
        cropName: 'Sunflower',
        kcIni: 0.35,
        kcMid: 1.0,
        kcEnd: 0.35,
        iniDays: 25,
        devDays: 35,
        midDays: 45,
        lateDays: 25),
    "Peanut": CropCoefficient(
        cropName: 'Peanut',
        kcIni: 0.4,
        kcMid: 1.15,
        kcEnd: 0.6,
        iniDays: 25,
        devDays: 35,
        midDays: 45,
        lateDays: 25),
    "Apple": CropCoefficient(
        cropName: 'Apple',
        kcIni: 0.6,
        kcMid: 0.95,
        kcEnd: 0.75,
        iniDays: 20,
        devDays: 70,
        midDays: 120,
        lateDays: 60),
    "Grapes": CropCoefficient(
        cropName: 'Grapes',
        kcIni: 0.3,
        kcMid: 0.85,
        kcEnd: 0.45,
        iniDays: 20,
        devDays: 40,
        midDays: 120,
        lateDays: 60),
    "Citrus": CropCoefficient(
        cropName: 'Citrus',
        kcIni: 0.7,
        kcMid: 0.65,
        kcEnd: 0.7,
        iniDays: 60,
        devDays: 90,
        midDays: 120,
        lateDays: 95),
    "Oats": CropCoefficient(
        cropName: 'Oats',
        kcIni: 0.3,
        kcMid: 1.15,
        kcEnd: 0.25,
        iniDays: 15,
        devDays: 25,
        midDays: 50,
        lateDays: 30),
    "Sorghum": CropCoefficient(
        cropName: 'Sorghum',
        kcIni: 0.3,
        kcMid: 1.0,
        kcEnd: 0.55,
        iniDays: 20,
        devDays: 35,
        midDays: 50,
        lateDays: 30),
    "Sugarcane": CropCoefficient(
        cropName: 'Sugarcane',
        kcIni: 0.4,
        kcMid: 1.25,
        kcEnd: 0.75,
        iniDays: 30,
        devDays: 120,
        midDays: 150,
        lateDays: 60),
    "Canola": CropCoefficient(
        cropName: 'Canola',
        kcIni: 0.35,
        kcMid: 1.1,
        kcEnd: 0.3,
        iniDays: 20,
        devDays: 30,
        midDays: 80,
        lateDays: 70),
    "Pumpkin": CropCoefficient(
        cropName: 'Pumpkin',
        kcIni: 0.5,
        kcMid: 1.0,
        kcEnd: 0.8,
        iniDays: 20,
        devDays: 30,
        midDays: 30,
        lateDays: 20),
    "Zucchini": CropCoefficient(
        cropName: 'Zucchini',
        kcIni: 0.5,
        kcMid: 0.95,
        kcEnd: 0.75,
        iniDays: 20,
        devDays: 30,
        midDays: 25,
        lateDays: 15),
  };

  double _estimateReferenceETo(double tempFahrenheit) {
    double tempCelsius = (tempFahrenheit - 32) * 5 / 9;
    double tempRange = 10.0 + (tempCelsius / 15.0);
    double extraRadiation = 35.0;
    double etoMm =
        0.0023 * extraRadiation * (tempCelsius + 17.8) * sqrt(tempRange);
    return etoMm * 0.0394;
  }

  @override
  void initState() {
    super.initState();
    filteredCrops = cropCoefficients.keys.toList();
    searchController.addListener(() {
      _filterCrops(searchController.text);
    });
    
    // Pre-populate fields if editing an existing event
    if (widget.initialEvent != null) {
      selectedCrop = widget.initialEvent!['crop'] ?? 'Corn';
      cropStage = widget.initialEvent!['cropStage'] ?? 'Vegetative';
      temperature = widget.initialEvent!['temperature']?.toDouble() ?? 75.0;
      soilMoisture = widget.initialEvent!['soilMoisture']?.toDouble() ?? 60.0;
      waterNeeded = widget.initialEvent!['waterAmount']?.toDouble() ?? 0.0;
      irrigationAdvice = widget.initialEvent!['recommendation'] ?? '';
    }
  }

  Future<void> _calculateIrrigationNeeds() async {
    double referenceETo = _estimateReferenceETo(temperature);
    double cropCoefficient = 1.0;

    if (cropCoefficients.containsKey(selectedCrop)) {
      cropCoefficient =
          cropCoefficients[selectedCrop]!.getKcForStage(cropStage);
    } else {
      switch (cropStage) {
        case 'Germination':
          cropCoefficient = 0.4;
          break;
        case 'Vegetative':
          cropCoefficient = 0.7;
          break;
        case 'Flowering':
          cropCoefficient = 1.0;
          break;
        case 'Fruiting':
          cropCoefficient = 1.1;
          break;
        case 'Maturity':
          cropCoefficient = 0.6;
          break;
      }
    }

    double cropEt = referenceETo * cropCoefficient;
    double fieldCapacity = 85.0;
    double wiltingPoint = 20.0;
    double totalAvailableWater = fieldCapacity - wiltingPoint;
    double currentAvailableWater = soilMoisture - wiltingPoint;

    double depletionFraction = 0.5;
    if (cropCoefficients.containsKey(selectedCrop)) {
      if (['Lettuce', 'Strawberries', 'Beans', 'Celery', 'Spinach']
          .contains(selectedCrop)) {
        depletionFraction = 0.3;
      } else if (['Corn', 'Wheat', 'Soybean', 'Sunflower']
          .contains(selectedCrop)) {
        depletionFraction = 0.55;
      }
      depletionFraction =
          (depletionFraction + 0.04 * (5 - cropEt)).clamp(0.1, 0.8);
    }

    double readilyAvailableWater = totalAvailableWater * depletionFraction;
    double waterDeficit = readilyAvailableWater - currentAvailableWater;

    int daysUntilStress = (waterDeficit <= 0)
        ? ((currentAvailableWater / (cropEt * 100 * 0.01)).floor())
        : 0;

    double rootDepthFeet = 1.0;
    if (cropCoefficients.containsKey(selectedCrop)) {
      if (['Corn', 'Sunflower'].contains(selectedCrop)) {
        rootDepthFeet = 1.5;
      } else if (['Lettuce', 'Spinach', 'Radish'].contains(selectedCrop)) {
        rootDepthFeet = 0.5;
      }
    }

    waterNeeded =
        (waterDeficit > 0) ? (waterDeficit / 100.0) * rootDepthFeet : 0.0;

    if (waterDeficit <= 0) {
      irrigationAdvice =
          'No irrigation needed. Soil moisture is sufficient for approximately $daysUntilStress days.';
      waterNeeded = 0;
    } else if (waterDeficit < readilyAvailableWater * 0.5) {
      irrigationAdvice =
          'Light irrigation recommended: ${waterNeeded.toStringAsFixed(2)} inches (${(waterNeeded * 27154).toStringAsFixed(0)} gallons per acre).';
    } else {
      irrigationAdvice =
          'Irrigation required: ${waterNeeded.toStringAsFixed(2)} inches (${(waterNeeded * 27154).toStringAsFixed(0)} gallons per acre).';
    }

    if (cropCoefficients.containsKey(selectedCrop)) {
      CropCoefficient cropData = cropCoefficients[selectedCrop]!;
      irrigationAdvice +=
          '\n\nCrop coefficient (Kc) for $selectedCrop at $cropStage stage: ${cropCoefficient.toStringAsFixed(2)}';
      irrigationAdvice +=
          '\nDaily crop water use: ${(cropEt * 0.01 * 100).toStringAsFixed(2)} inches/day';
      irrigationAdvice +=
          '\nGrowing period: ${cropData.totalDays} days (Ini: ${cropData.iniDays}, Dev: ${cropData.devDays}, Mid: ${cropData.midDays}, Late: ${cropData.lateDays})';
    } else {
      irrigationAdvice +=
          '\n\nUsing estimated crop coefficient (Kc): ${cropCoefficient.toStringAsFixed(2)}';
      irrigationAdvice +=
          '\nFor more accurate recommendations, consider adding $selectedCrop to the crop coefficient database.';
    }

    waterApplied = 0.0;
    hasIrrigated = false;
    
    setState(() {});
  }

  Future<void> _saveAndLogData() async {
    // First, make sure the recommendation is up-to-date
    _calculateIrrigationNeeds(); 

    // Check if we are editing an existing event or creating a new one
    if (widget.initialEvent != null) {
      // We are in "Edit Mode", so update the existing event
      final updatedEvent = {
        ...widget.initialEvent!,
        'crop': selectedCrop,
        'cropStage': cropStage,
        'temperature': temperature,
        'soilMoisture': soilMoisture,
        'waterAmount': waterNeeded,
        'recommendation': irrigationAdvice,
      };
      await UserInfoManager.updateIrrigationEvent(widget.initialEvent!['timestamp'], updatedEvent);
    } else {
      // We are in "New Entry Mode", so log a new event
      await UserInfoManager.logIrrigationEvent(
        source: 'Manual',
        crop: selectedCrop,
        cropStage: cropStage,
        temperature: temperature,
        soilMoisture: soilMoisture,
        waterAmount: waterNeeded,
        recommendation: irrigationAdvice,
      );
    }
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.initialEvent != null ? 'Event Updated!' : 'Recommendation Saved!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  void _applyIrrigation(double amount) {
    setState(() {
      waterApplied = amount;
      hasIrrigated = true;
      soilMoisture += (amount / 0.01);
      if (soilMoisture > 100) soilMoisture = 100;
      _calculateIrrigationNeeds();
    });
  }

  void _filterCrops(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredCrops = cropCoefficients.keys.toList();
      } else {
        filteredCrops = cropCoefficients.keys
            .where((crop) => crop.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Irrigation Calculator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Enter Crop Information',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    labelText: 'Search Crops',
                    hintText: 'Type to search...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                if (searchController.text.isNotEmpty)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredCrops.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(filteredCrops[index]),
                          dense: true,
                          onTap: () {
                            setState(() {
                              selectedCrop = filteredCrops[index];
                              searchController.clear();
                              FocusScope.of(context).unfocus();
                            });
                            _calculateIrrigationNeeds();
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: cropStage,
              decoration: const InputDecoration(
                labelText: 'Growth Stage',
                border: OutlineInputBorder(),
              ),
              items: cropStages.map((String stage) {
                return DropdownMenuItem<String>(
                  value: stage,
                  child: Text(stage),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  cropStage = value!;
                  _calculateIrrigationNeeds();
                });
              },
            ),
            const SizedBox(height: 16),

            Text('Temperature (°F): ${temperature.toStringAsFixed(1)}°F'),
            Slider(
              value: temperature,
              min: 32.0,
              max: 100.0,
              divisions: 68,
              label: temperature.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  temperature = value;
                  _calculateIrrigationNeeds();
                });
              },
            ),
            const SizedBox(height: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Soil Moisture: ${soilMoisture.toStringAsFixed(1)}%'),
                Slider(
                  value: soilMoisture,
                  min: 20.0,
                  max: 100.0,
                  divisions: 80,
                  label: soilMoisture.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() {
                      soilMoisture = value;
                      _calculateIrrigationNeeds();
                    });
                  },
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Dry (Wilting Point)', style: TextStyle(fontSize: 12)),
                    Text('Field Capacity', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _calculateIrrigationNeeds,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Calculate Irrigation Needs'),
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Irrigation Recommendation',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(irrigationAdvice),
                  const SizedBox(height: 16),
                  if (waterNeeded > 0 && !hasIrrigated) ...[
                    Text(
                      'Apply Irrigation',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _applyIrrigation(waterNeeded),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                            child: Text('Apply ${waterNeeded.toStringAsFixed(2)} inches'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _applyIrrigation(waterNeeded * 0.5),
                            child: Text('Apply ${(waterNeeded * 0.5).toStringAsFixed(2)} inches'),
                          ),
                        ),
                      ],
                    ),
                  ] else if (hasIrrigated) ...[
                    Text(
                      'Irrigation Applied: ${waterApplied.toStringAsFixed(2)} inches',
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: Text(widget.initialEvent != null ? 'Update Log' : 'Save and Log Recommendation'),
              onPressed: _saveAndLogData,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            ExpansionTile(
              title: const Text('Crop Information'),
              children: [
                if (cropCoefficients.containsKey(selectedCrop)) ...[
                  ListTile(
                    title: const Text('Initial Stage Coefficient (Kc ini)'),
                    trailing: Text(cropCoefficients[selectedCrop]!.kcIni.toString()),
                  ),
                  ListTile(
                    title: const Text('Mid-Season Coefficient (Kc mid)'),
                    trailing: Text(cropCoefficients[selectedCrop]!.kcMid.toString()),
                  ),
                  ListTile(
                    title: const Text('End-Season Coefficient (Kc end)'),
                    trailing: Text(cropCoefficients[selectedCrop]!.kcEnd.toString()),
                  ),
                  ListTile(
                    title: const Text('Growing Period (days)'),
                    trailing: Text(cropCoefficients[selectedCrop]!.totalDays.toString()),
                  ),
                ] else
                  const ListTile(
                    title: Text('No detailed information available for this crop'),
                  ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Crop coefficients are based on FAO-56 guidelines. These values represent the ratio of crop evapotranspiration to reference evapotranspiration.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            ExpansionTile(
              title: const Text('About Water Management'),
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'This tool uses the FAO-56 Penman-Monteith method to estimate crop water requirements. '
                    'The calculations account for climate conditions, crop type, and growth stage to provide targeted irrigation recommendations.\n\n'
                    'Effective irrigation management can help conserve water while maintaining optimal crop yields.',
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Learn More About FAO-56'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}