import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:permission_handler/permission_handler.dart';
import 'user_manager_screen.dart';

class SensorScreen extends StatefulWidget {
  final Map<String, dynamic>? initialEvent;
  
  const SensorScreen({super.key, this.initialEvent});

  @override
  SensorScreenState createState() => SensorScreenState();
}

class SensorScreenState extends State<SensorScreen> {
  // A flag to determine if the app is running on a supported mobile platform.
  final bool _isMobilePlatform = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Current soil moisture percentage. Defaults to 30.0%.
  double _soilMoisture = 30.0;

  /// Current temperature in Fahrenheit. Defaults to 72.0°F.
  double _temperature = 72.0;

  /// Flag indicating if a sensor (simulated or Bluetooth) is currently connected.
  bool _isConnected = false;

  /// Flag indicating if a Bluetooth sensor is specifically connected.
  bool _isBluetoothConnected = false;

  /// The name of the crop currently selected by the user.
  String? _selectedCrop;

  /// The date when the selected crop was planted.
  DateTime? _plantingDate;

  /// The calculated irrigation recommendation message.
  String? _irrigationRecommendation;

  /// Timer for periodically updating simulated sensor data.
  Timer? _simulationTimer;

  /// Random number generator for simulating sensor data.
  final Random _random = Random();

  /// Controller for the crop search text field.
  final TextEditingController _searchController = TextEditingController();

  /// List of crops filtered based on the search query.
  List<String> _filteredCrops = [];

  /// The current state of the device's Bluetooth adapter.
  BluetoothState _bluetoothState = BluetoothState.UNKNOWN;

  /// A list of discovered Bluetooth devices.
  final List<BluetoothDevice> _devicesList = [];

  /// The Bluetooth device that is currently connected.
  BluetoothDevice? _connectedDevice;

  /// The active Bluetooth connection.
  BluetoothConnection? _bluetoothConnection;

  /// Flag indicating if the app is currently attempting to connect to a Bluetooth device.
  bool _isConnectingToBluetooth = false;

  /// Flag indicating if the app is currently scanning for Bluetooth devices.
  bool _isScanningBluetooth = false;

  /// A human-readable status of the Bluetooth connection.
  String _bluetoothConnectionStatus = 'Disconnected';

  /// Determines whether to use Bluetooth or the automated (simulated) sensor.
  bool _useBluetooth = false;

  /// A comprehensive list of supported agricultural crops.
  static const List<String> _supportedCrops = [
    "Corn", "Wheat", "Soybeans", "Rice", "Cotton", "Tomatoes", "Potatoes",
    "Lettuce", "Carrots", "Barley", "Peas", "Onion", "Cabbage", "Cucumber",
    "Sunflower", "Peanut", "Apple", "Grapes", "Citrus", "Oats", "Sorghum",
    "Sugarcane", "Canola", "Pumpkin", "Zucchini", "Strawberries", "Broccoli",
    "Spinach", "Celery", "Peppers", "Radish", "Garlic", "Blueberries",
    "Raspberries", "Asparagus", "Artichoke", "Basil", "Cilantro", "Parsley",
    "Mint", "Thyme", "Rosemary", "Sage", "Oregano", "Eggplant", "Kale",
    "Swiss Chard", "Bok Choy", "Brussels Sprouts", "Cauliflower", "Beets",
    "Turnips", "Radicchio", "Arugula", "Collards", "Okra", "Sweet Potatoes",
    "Watermelon", "Cantaloupe", "Honeydew", "Squash", "Paprika", "Ginger",
    "Peach", "Pear", "Cherry", "Almond", "Walnut", "Pecan", "Cashew",
    "Pistachio", "Macadamia", "Quinoa", "Lentils", "Chickpeas", "Flax",
    "Hemp", "Mustard", "Saffron", "Vanilla", "Cinnamon", "Coffee", "Tea",
    "Cocoa", "Sesame", "Millet", "Buckwheat", "Avocado", "Mango", "Pineapple",
    "Papaya", "Kiwi", "Fig", "Pomegranate", "Olive", "Date Palm", "Coconut",
    "Cardamom", "Cloves", "Nutmeg", "Turmeric", "Lemongrass", "Star Anise"
  ];

  /// Water needs parameters for various crops.
  final Map<String, Map<String, dynamic>> cropWaterNeeds = {
  "Corn": {
    "initialStage": 0.7, "developmentStage": 0.9, "midStage": 1.2, "lateStage": 0.9,
    "initialDays": 30, "developmentDays": 40, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 65.0
  },
  "Wheat": {
    "initialStage": 0.4, "developmentStage": 0.8, "midStage": 1.15, "lateStage": 0.7,
    "initialDays": 20, "developmentDays": 30, "midDays": 60, "lateDays": 40,
    "optimalMoisture": 60.0
  },
  "Soybeans": {
    "initialStage": 0.4, "developmentStage": 0.8, "midStage": 1.15, "lateStage": 0.6,
    "initialDays": 25, "developmentDays": 35, "midDays": 45, "lateDays": 25,
    "optimalMoisture": 62.0
  },
  "Rice": {
    "initialStage": 1.05, "developmentStage": 1.1, "midStage": 1.2, "lateStage": 0.9,
    "initialDays": 30, "developmentDays": 30, "midDays": 60, "lateDays": 30,
    "optimalMoisture": 70.0
  },
  "Cotton": {
    "initialStage": 0.35, "developmentStage": 0.8, "midStage": 1.2, "lateStage": 0.7,
    "initialDays": 30, "developmentDays": 50, "midDays": 60, "lateDays": 55,
    "optimalMoisture": 58.0
  },
  "Tomatoes": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.15, "lateStage": 0.8,
    "initialDays": 35, "developmentDays": 40, "midDays": 40, "lateDays": 25,
    "optimalMoisture": 68.0
  },
  "Potatoes": {
    "initialStage": 0.5, "developmentStage": 0.75, "midStage": 1.15, "lateStage": 0.75,
    "initialDays": 25, "developmentDays": 35, "midDays": 45, "lateDays": 20,
    "optimalMoisture": 58.0
  },
  "Lettuce": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 30, "midDays": 15, "lateDays": 10,
    "optimalMoisture": 72.0
  },
  "Carrots": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 30, "midDays": 60, "lateDays": 20,
    "optimalMoisture": 65.0
  },
  "Barley": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.4,
    "initialDays": 20, "developmentDays": 25, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Peas": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 1.1,
    "initialDays": 15, "developmentDays": 25, "midDays": 35, "lateDays": 15,
    "optimalMoisture": 63.0
  },
  "Onion": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.75,
    "initialDays": 15, "developmentDays": 25, "midDays": 70, "lateDays": 40,
    "optimalMoisture": 66.0
  },
  "Cabbage": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 35, "midDays": 40, "lateDays": 15,
    "optimalMoisture": 70.0
  },
  "Cucumber": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.75,
    "initialDays": 20, "developmentDays": 30, "midDays": 40, "lateDays": 15,
    "optimalMoisture": 69.0
  },
  "Sunflower": {
    "initialStage": 0.35, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.35,
    "initialDays": 25, "developmentDays": 35, "midDays": 45, "lateDays": 25,
    "optimalMoisture": 55.0
  },
  "Peanut": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.6,
    "initialDays": 25, "developmentDays": 35, "midDays": 45, "lateDays": 25,
    "optimalMoisture": 58.0
  },
  "Apple": {
    "initialStage": 0.45, "developmentStage": 0.6, "midStage": 0.95, "lateStage": 0.75,
    "initialDays": 20, "developmentDays": 50, "midDays": 120, "lateDays": 60,
    "optimalMoisture": 62.0
  },
  "Grapes": {
    "initialStage": 0.3, "developmentStage": 0.7, "midStage": 0.85, "lateStage": 0.45,
    "initialDays": 20, "developmentDays": 40, "midDays": 120, "lateDays": 60,
    "optimalMoisture": 60.0
  },
  "Citrus": {
    "initialStage": 0.7, "developmentStage": 0.65, "midStage": 0.7, "lateStage": 0.65,
    "initialDays": 60, "developmentDays": 90, "midDays": 120, "lateDays": 95,
    "optimalMoisture": 68.0
  },
  "Oats": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.4,
    "initialDays": 15, "developmentDays": 25, "midDays": 50, "lateDays": 25,
    "optimalMoisture": 58.0
  },
  "Sorghum": {
    "initialStage": 0.3, "developmentStage": 0.7, "midStage": 1.0, "lateStage": 0.55,
    "initialDays": 20, "developmentDays": 35, "midDays": 40, "lateDays": 30,
    "optimalMoisture": 52.0
  },
  "Sugarcane": {
    "initialStage": 0.4, "developmentStage": 0.8, "midStage": 1.25, "lateStage": 0.75,
    "initialDays": 35, "developmentDays": 60, "midDays": 180, "lateDays": 60,
    "optimalMoisture": 72.0
  },
  "Canola": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.35,
    "initialDays": 20, "developmentDays": 30, "midDays": 80, "lateDays": 70,
    "optimalMoisture": 60.0
  },
  "Pumpkin": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.8,
    "initialDays": 20, "developmentDays": 30, "midDays": 30, "lateDays": 20,
    "optimalMoisture": 66.0
  },
  "Zucchini": {
    "initialStage": 0.5, "developmentStage": 0.7, "midStage": 0.95, "lateStage": 0.75,
    "initialDays": 25, "developmentDays": 35, "midDays": 25, "lateDays": 15,
    "optimalMoisture": 68.0
  },
  "Strawberries": {
    "initialStage": 0.4, "developmentStage": 0.6, "midStage": 0.85, "lateStage": 0.75,
    "initialDays": 10, "developmentDays": 30, "midDays": 30, "lateDays": 30,
    "optimalMoisture": 70.0
  },
  "Broccoli": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 35, "developmentDays": 45, "midDays": 40, "lateDays": 15,
    "optimalMoisture": 72.0
  },
  "Spinach": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 20, "midDays": 25, "lateDays": 5,
    "optimalMoisture": 74.0
  },
  "Celery": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 1.0,
    "initialDays": 25, "developmentDays": 40, "midDays": 45, "lateDays": 15,
    "optimalMoisture": 78.0
  },
  "Peppers": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.9,
    "initialDays": 25, "developmentDays": 35, "midDays": 40, "lateDays": 20,
    "optimalMoisture": 65.0
  },
  "Radish": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 0.9, "lateStage": 0.85,
    "initialDays": 10, "developmentDays": 10, "midDays": 15, "lateDays": 10,
    "optimalMoisture": 68.0
  },
  "Garlic": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.7,
    "initialDays": 15, "developmentDays": 25, "midDays": 70, "lateDays": 40,
    "optimalMoisture": 64.0
  },
  "Blueberries": {
    "initialStage": 0.5, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 10, "developmentDays": 60, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 68.0
  },
  "Raspberries": {
    "initialStage": 0.5, "developmentStage": 0.6, "midStage": 0.9, "lateStage": 0.8,
    "initialDays": 10, "developmentDays": 30, "midDays": 35, "lateDays": 20,
    "optimalMoisture": 70.0
  },
  "Asparagus": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 30, "developmentDays": 40, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 72.0
  },
  "Artichoke": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.15, "lateStage": 0.95,
    "initialDays": 25, "developmentDays": 40, "midDays": 90, "lateDays": 25,
    "optimalMoisture": 70.0
  },
  "Basil": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.1, "lateStage": 1.0,
    "initialDays": 20, "developmentDays": 25, "midDays": 40, "lateDays": 15,
    "optimalMoisture": 72.0
  },
  "Cilantro": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 25, "midDays": 25, "lateDays": 5,
    "optimalMoisture": 70.0
  },
  "Parsley": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 25, "developmentDays": 35, "midDays": 30, "lateDays": 10,
    "optimalMoisture": 71.0
  },
  "Mint": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.15, "lateStage": 1.1,
    "initialDays": 15, "developmentDays": 20, "midDays": 35, "lateDays": 10,
    "optimalMoisture": 76.0
  },
  "Thyme": {
    "initialStage": 0.4, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.7,
    "initialDays": 15, "developmentDays": 25, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Rosemary": {
    "initialStage": 0.4, "developmentStage": 0.5, "midStage": 0.7, "lateStage": 0.6,
    "initialDays": 20, "developmentDays": 30, "midDays": 60, "lateDays": 40,
    "optimalMoisture": 55.0
  },
  "Sage": {
    "initialStage": 0.4, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.7,
    "initialDays": 20, "developmentDays": 30, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Oregano": {
    "initialStage": 0.4, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.7,
    "initialDays": 15, "developmentDays": 25, "midDays": 40, "lateDays": 20,
    "optimalMoisture": 60.0
  },
  "Eggplant": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.9,
    "initialDays": 30, "developmentDays": 40, "midDays": 40, "lateDays": 20,
    "optimalMoisture": 67.0
  },
  "Kale": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 35, "midDays": 50, "lateDays": 15,
    "optimalMoisture": 73.0
  },
  "Swiss Chard": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 25, "midDays": 35, "lateDays": 10,
    "optimalMoisture": 74.0
  },
  "Bok Choy": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 20, "developmentDays": 30, "midDays": 15, "lateDays": 5,
    "optimalMoisture": 75.0
  },
  "Brussels Sprouts": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 25, "developmentDays": 35, "midDays": 50, "lateDays": 20,
    "optimalMoisture": 71.0
  },
  "Cauliflower": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 35, "developmentDays": 50, "midDays": 40, "lateDays": 15,
    "optimalMoisture": 72.0
  },
  "Beets": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.9,
    "initialDays": 15, "developmentDays": 25, "midDays": 35, "lateDays": 15,
    "optimalMoisture": 66.0
  },
  "Turnips": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.9,
    "initialDays": 20, "developmentDays": 30, "midDays": 30, "lateDays": 15,
    "optimalMoisture": 68.0
  },
  "Radicchio": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 25, "developmentDays": 35, "midDays": 35, "lateDays": 15,
    "optimalMoisture": 70.0
  },
  "Arugula": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.95,
    "initialDays": 15, "developmentDays": 20, "midDays": 20, "lateDays": 5,
    "optimalMoisture": 72.0
  },
  "Collards": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.95,
    "initialDays": 25, "developmentDays": 35, "midDays": 50, "lateDays": 15,
    "optimalMoisture": 73.0
  },
  "Okra": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.8,
    "initialDays": 20, "developmentDays": 25, "midDays": 40, "lateDays": 25,
    "optimalMoisture": 64.0
  },
  "Sweet Potatoes": {
    "initialStage": 0.5, "developmentStage": 0.75, "midStage": 1.15, "lateStage": 0.65,
    "initialDays": 20, "developmentDays": 30, "midDays": 60, "lateDays": 40,
    "optimalMoisture": 60.0
  },
  "Watermelon": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.0, "lateStage": 0.8,
    "initialDays": 20, "developmentDays": 30, "midDays": 30, "lateDays": 20,
    "optimalMoisture": 62.0
  },
  "Cantaloupe": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.75,
    "initialDays": 25, "developmentDays": 35, "midDays": 35, "lateDays": 15,
    "optimalMoisture": 64.0
  },
  "Honeydew": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.75,
    "initialDays": 30, "developmentDays": 45, "midDays": 35, "lateDays": 15,
    "optimalMoisture": 64.0
  },
  "Squash": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 0.95, "lateStage": 0.75,
    "initialDays": 20, "developmentDays": 30, "midDays": 25, "lateDays": 15,
    "optimalMoisture": 66.0
  },
  "Paprika": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.05, "lateStage": 0.9,
    "initialDays": 30, "developmentDays": 40, "midDays": 40, "lateDays": 30,
    "optimalMoisture": 65.0
  },
  "Ginger": {
    "initialStage": 0.5, "developmentStage": 0.8, "midStage": 1.1, "lateStage": 0.9,
    "initialDays": 30, "developmentDays": 60, "midDays": 90, "lateDays": 60,
    "optimalMoisture": 70.0
  },
  "Peach": {
    "initialStage": 0.45, "developmentStage": 0.6, "midStage": 0.85, "lateStage": 0.65,
    "initialDays": 30, "developmentDays": 45, "midDays": 50, "lateDays": 25,
    "optimalMoisture": 62.0
  },
  "Pear": {
    "initialStage": 0.45, "developmentStage": 0.6, "midStage": 0.9, "lateStage": 0.7,
    "initialDays": 25, "developmentDays": 40, "midDays": 120, "lateDays": 60,
    "optimalMoisture": 64.0
  },
  "Cherry": {
    "initialStage": 0.45, "developmentStage": 0.6, "midStage": 0.85, "lateStage": 0.65,
    "initialDays": 20, "developmentDays": 30, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 63.0
  },
  "Almond": {
    "initialStage": 0.4, "developmentStage": 0.5, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 20, "developmentDays": 90, "midDays": 90, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Walnut": {
    "initialStage": 0.5, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 20, "developmentDays": 80, "midDays": 120, "lateDays": 60,
    "optimalMoisture": 60.0
  },
  "Pecan": {
    "initialStage": 0.5, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 25, "developmentDays": 80, "midDays": 130, "lateDays": 65,
    "optimalMoisture": 60.0
  },
  "Cashew": {
    "initialStage": 0.4, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 30, "developmentDays": 90, "midDays": 120, "lateDays": 60,
    "optimalMoisture": 58.0
  },
  "Pistachio": {
    "initialStage": 0.4, "developmentStage": 0.5, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 30, "developmentDays": 60, "midDays": 120, "lateDays": 90,
    "optimalMoisture": 56.0
  },
  "Macadamia": {
    "initialStage": 0.5, "developmentStage": 0.6, "midStage": 0.8, "lateStage": 0.6,
    "initialDays": 30, "developmentDays": 90, "midDays": 150, "lateDays": 60,
    "optimalMoisture": 62.0
  },
  "Quinoa": {
    "initialStage": 0.7, "developmentStage": 0.8, "midStage": 1.0, "lateStage": 0.4,
    "initialDays": 15, "developmentDays": 35, "midDays": 40, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Lentils": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.1, "lateStage": 0.3,
    "initialDays": 20, "developmentDays": 30, "midDays": 40, "lateDays": 20,
    "optimalMoisture": 60.0
  },
  "Chickpeas": {
    "initialStage": 0.4, "developmentStage": 0.7, "midStage": 1.15, "lateStage": 0.35,
    "initialDays": 20, "developmentDays": 30, "midDays": 50, "lateDays": 30,
    "optimalMoisture": 58.0
  },
  "Flax": {
    "initialStage": 0.5, "developmentStage": 0.7, "midStage": 1.1, "lateStage": 0.25,
    "initialDays": 50, "developmentDays": 40, "midDays": 40, "lateDays": 20,
    "optimalMoisture": 60.0
  },
  "Hemp": {
    "initialStage": 0.6, "developmentStage": 0.8, "midStage": 1.1, "lateStage": 0.8,
    "initialDays": 25, "developmentDays": 35, "midDays": 60, "lateDays": 30,
    "optimalMoisture": 62.0
  },
  };

  @override
  void initState() {
    super.initState();
    _filteredCrops = _supportedCrops;
    _searchController.addListener(_filterCrops);
    _loadInitialData(); // We will use a new method for loading
  }

  // ADD THIS NEW METHOD right below initState
  Future<void> _loadInitialData() async {
    if (widget.initialEvent != null) {
      // We are in "Edit Mode", so pre-fill the data from the event
      final event = widget.initialEvent!;
      setState(() {
        _selectedCrop = event['crop'];
        _plantingDate = event['plantingDate'] != null ? DateTime.fromMillisecondsSinceEpoch(event['plantingDate']) : null;
        _temperature = (event['temperature'] as num?)?.toDouble() ?? 72.0;
        _soilMoisture = (event['soilMoisture'] as num?)?.toDouble() ?? 30.0;
        _irrigationRecommendation = event['recommendation'];
        // When editing, we assume a sensor is "connected" to show the UI
        _isConnected = true; 
      });
    } else {
      // This is the original logic for a new entry
      await _loadSavedUserData();
      if (!_useBluetooth && _selectedCrop != null && _plantingDate != null) {
        _connectToSimulatedSensor();
      }
    }
  }

  @override
  void dispose() {
    _simulationTimer?.cancel();
    _bluetoothConnection?.dispose();
    _searchController.dispose();
    // Safely call dispose methods for the plugin
    if (_isMobilePlatform) {
      FlutterBluetoothSerial.instance.setPairingRequestHandler(null);
    }
    super.dispose();
  }

  /// Filters `_supportedCrops` based on the search query.
  void _filterCrops() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCrops = _supportedCrops
          .where((crop) => crop.toLowerCase().contains(query))
          .toList();
    });
  }

  /// Shows a SnackBar message.
  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  /// Loads saved user data from SharedPreferences.
  Future<void> _loadSavedUserData() async {
  final sensorData = await UserInfoManager.loadSensorData();
  setState(() {
    _selectedCrop = sensorData['crop'];
    _plantingDate = sensorData['plantingDate'];
    _useBluetooth = sensorData['useBluetooth'] ?? false;
  });
 }

  /// Saves user data to SharedPreferences.
  Future<void> _saveUserData() async {
  await UserInfoManager.saveSensorData(
    crop: _selectedCrop,
    plantingDate: _plantingDate,
    useBluetooth: _useBluetooth,
  );
}

  /// Saves sensor data log to SharedPreferences.
  Future<void> _saveSensorDataLog() async {
  if (!_isConnected || _selectedCrop == null || _plantingDate == null || _irrigationRecommendation == null) return;

  // --- THIS IS THE CORRECTED FUNCTION CALL ---
  // It now uses named arguments that match the definition in user_manager_screen.dart
  await UserInfoManager.logIrrigationEvent(
      source: 'Sensor',
      crop: _selectedCrop,
      cropStage: _getGrowthStage(DateTime.now().difference(_plantingDate!).inDays),
      temperature: _temperature,
      soilMoisture: _soilMoisture,
      waterAmount: _parseWaterAmountFromRecommendation(_irrigationRecommendation),
      recommendation: _irrigationRecommendation,
      location: null, // Sensor doesn't have location
  );
}

  // Add this helper method inside the SensorScreenState class
  double? _parseWaterAmountFromRecommendation(String? recommendation) {
    if (recommendation == null) return null;
    final match = RegExp(r'(\d+\.?\d*)\s*inches').firstMatch(recommendation);
    if (match != null) {
      return double.tryParse(match.group(1)!);
    }
    return null;
  }

  // Add this helper method inside the SensorScreenState class
  String _getGrowthStage(int daysSincePlanting) {
    if (_selectedCrop == null || !cropWaterNeeds.containsKey(_selectedCrop)) return "Unknown";
    
    final cropData = cropWaterNeeds[_selectedCrop]!;
    final int initialDays = cropData["initialDays"];
    final int developmentDays = cropData["developmentDays"];
    final int midDays = cropData["midDays"];
    final int lateDays = cropData["lateDays"];

    if (daysSincePlanting < initialDays) return "Initial";
    if (daysSincePlanting < initialDays + developmentDays) return "Development";
    if (daysSincePlanting < initialDays + developmentDays + midDays) return "Mid-season";
    if (daysSincePlanting < initialDays + developmentDays + midDays + lateDays) return "Late-season";
    return "Post-maturity";
  }

  /// Initializes Bluetooth services, only on mobile platforms.
  Future<void> _initializeBluetooth() async {
    if (!_isMobilePlatform) {
      setState(() {
        _bluetoothState = BluetoothState.STATE_OFF;
      });
      return;
    }
    try {
      _bluetoothState = await FlutterBluetoothSerial.instance.state;
      if (_bluetoothState == BluetoothState.STATE_ON) {
        await _requestBluetoothPermissions();
      }

      FlutterBluetoothSerial.instance
          .onStateChanged()
          .listen((BluetoothState state) {
        setState(() {
          _bluetoothState = state;
          if (state == BluetoothState.STATE_OFF) {
            _disconnectFromSensor();
          }
        });
      });
    } catch (e) {
      _showSnackBar('Bluetooth feature not available on this device.');
      setState(() {
        _bluetoothState = BluetoothState.STATE_OFF;
      });
    }
  }

  /// Requests necessary Bluetooth permissions.
  Future<void> _requestBluetoothPermissions() async {
    if (!_isMobilePlatform) return;
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetooth,
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
      Permission.locationWhenInUse,
    ].request();

    if (statuses.values
        .any((status) => status.isDenied || status.isPermanentlyDenied)) {
      _showSnackBar('Permissions are required for Bluetooth.');
    }
  }

  /// Enables Bluetooth, with a fallback for non-mobile platforms.
  Future<void> _enableBluetooth() async {
    if (!_isMobilePlatform) {
      _showSnackBar('Bluetooth is not available on this device.');
      return;
    }
    try {
      bool? enabled = await FlutterBluetoothSerial.instance.requestEnable();
      if (enabled ?? false) {
        _showSnackBar('Bluetooth enabled.');
      } else {
        _showSnackBar('Failed to enable Bluetooth or user denied.');
      }
    } catch (e) {
      _showSnackBar('Failed to enable Bluetooth.');
    }
  }

  /// Scans for Bluetooth devices or simulates scanning on desktop.
  Future<void> _scanForBluetoothDevices() async {
    // Simulate scanning on non-mobile platforms.
    if (!_isMobilePlatform) {
      setState(() {
        _isScanningBluetooth = true;
        _devicesList.clear();
      });

      // Simulate the time it takes to scan
      await Future.delayed(const Duration(seconds: 8));

      setState(() {
        _isScanningBluetooth = false;
      });
      _showSnackBar('No sensors found. Ensure the device is on and in range.');
      return; // IMPORTANT: Exit the function here
    }

    // Actual scanning logic for mobile
    if (_bluetoothState != BluetoothState.STATE_ON) {
      _showSnackBar('Please enable Bluetooth first.');
      await _enableBluetooth();
      return;
    }
    if (_isScanningBluetooth) return;

    setState(() {
      _isScanningBluetooth = true;
      _devicesList.clear();
    });

    try {
      List<BluetoothDevice> bondedDevices =
          await FlutterBluetoothSerial.instance.getBondedDevices();
      setState(() {
        _devicesList.addAll(bondedDevices);
      });

      FlutterBluetoothSerial.instance.startDiscovery().listen(
        (BluetoothDiscoveryResult r) {
          if (r.device.name != null && r.device.name!.isNotEmpty) {
            final existingDeviceIndex = _devicesList
                .indexWhere((device) => device.address == r.device.address);
            if (existingDeviceIndex == -1) {
              setState(() {
                _devicesList.add(r.device);
              });
            }
          }
        },
        onDone: () => setState(() => _isScanningBluetooth = false),
        onError: (error) {
          setState(() => _isScanningBluetooth = false);
          _showSnackBar('Device discovery error: $error');
        },
      );

      Future.delayed(const Duration(seconds: 15), () {
        if (_isScanningBluetooth) {
          FlutterBluetoothSerial.instance.cancelDiscovery();
        }
      });
    } catch (e) {
      setState(() => _isScanningBluetooth = false);
      _showSnackBar('Error scanning for devices: $e');
    }
  }

  /// Connects to a Bluetooth device.
  Future<void> _connectToBluetoothDevice(BluetoothDevice device) async {
    if (_isConnectingToBluetooth || !_isMobilePlatform) return;

    setState(() {
      _isConnectingToBluetooth = true;
      _bluetoothConnectionStatus =
          'Connecting to ${device.name ?? device.address}...';
    });

    try {
      _bluetoothConnection = await BluetoothConnection.toAddress(device.address);
      setState(() {
        _connectedDevice = device;
        _isConnectingToBluetooth = false;
        _bluetoothConnectionStatus =
            'Connected to ${device.name ?? device.address}';
        _isBluetoothConnected = true;
        _isConnected = true;
        _simulationTimer?.cancel();
      });

      _showSnackBar('Successfully connected.');
      _startListeningToBluetoothData();
      if (_selectedCrop != null && _plantingDate != null) {
        _calculateIrrigationNeeds();
      }
    } catch (e) {
      setState(() {
        _isConnectingToBluetooth = false;
        _bluetoothConnectionStatus = 'Failed to connect.';
        _isBluetoothConnected = false;
      });
      _showSnackBar('Connection failed: $e');
    }
  }

  /// Listens for data from the Bluetooth device.
  void _startListeningToBluetoothData() {
    _bluetoothConnection?.input?.listen((Uint8List data) {
      String receivedData = utf8.decode(data, allowMalformed: true).trim();
      _parseBluetoothData(receivedData);
    }, onDone: () {
      _disconnectFromSensor();
      _showSnackBar('Bluetooth connection lost.');
    }, onError: (error) {
      _disconnectFromSensor();
      _showSnackBar('Bluetooth error: $error');
    }, cancelOnError: true);
  }

  /// Parses data received from the Bluetooth sensor.
  void _parseBluetoothData(String data) {
    try {
      bool dataUpdated = false;
      data.split('\n').forEach((line) {
        line = line.trim();
        if (line.isEmpty) return;

        final parts = line.split(',');
        for (String part in parts) {
          final keyValue = part.split(':');
          if (keyValue.length == 2) {
            final key = keyValue[0].toUpperCase();
            final value = double.tryParse(keyValue[1]);

            if (value != null) {
              if (key.contains('MOIST') || key.contains('SOIL')) {
                if ((value - _soilMoisture).abs() > 0.1) {
                  setState(() => _soilMoisture = value.clamp(0.0, 100.0));
                  dataUpdated = true;
                }
              } else if (key.contains('TEMP')) {
                if ((value - _temperature).abs() > 0.1) {
                  setState(() => _temperature = value);
                  dataUpdated = true;
                }
              }
            }
          }
        }
      });

      if (dataUpdated && _selectedCrop != null && _plantingDate != null) {
        _calculateIrrigationNeeds();
      }
    } catch (e) {
      // Ignore parsing errors
    }
  }

  /// Disconnects from the Bluetooth device.
  Future<void> _disconnectFromBluetoothDevice() async {
    try {
      await _bluetoothConnection?.close();
    } catch (e) {
      // Ignore errors
    } finally {
      setState(() {
        _connectedDevice = null;
        _bluetoothConnectionStatus = 'Disconnected';
        _isBluetoothConnected = false;
        _isConnected = false;
      });
    }
  }

  /// Connects to the simulated sensor.
  void _connectToSimulatedSensor() {
    if (_selectedCrop == null || _plantingDate == null) {
      _showSnackBar("Please select a crop and planting date first.");
      return;
    }
    if (_isBluetoothConnected) {
      _showSnackBar("Disconnect from Bluetooth to use the automated sensor.");
      return;
    }
    setState(() {
      _isConnected = true;
      _isBluetoothConnected = false;
      _soilMoisture = 25.0 + _random.nextDouble() * 15.0;
      _temperature = 65.0 + _random.nextDouble() * 15.0;
    });

    _simulationTimer?.cancel();
    _simulationTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!_isConnected || _isBluetoothConnected) {
        timer.cancel();
        return;
      }
      setState(() {
        _soilMoisture =
            (_soilMoisture + (_random.nextDouble() * 4.0 - 2.0)).clamp(5.0, 95.0);
        _temperature = (_temperature + (_random.nextDouble() * 2.0 - 1.0))
            .clamp(32.0, 100.0);
        if (_selectedCrop != null && _plantingDate != null) {
          _calculateIrrigationNeeds();
        }
      });
    });

    _calculateIrrigationNeeds();
    _showSnackBar('Automated sensor connected.');
  }

  /// Disconnects from the current sensor.
  void _disconnectFromSensor() {
    if (_isBluetoothConnected) {
      _disconnectFromBluetoothDevice();
    }
    _simulationTimer?.cancel();
    setState(() {
      _isConnected = false;
      _irrigationRecommendation = null;
    });
    _showSnackBar('Sensor disconnected.');
  }

  /// Opens a date picker to select the planting date.
  Future<void> _selectPlantingDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _plantingDate ?? DateTime.now().subtract(const Duration(days: 30)),
      firstDate: DateTime(DateTime.now().year - 5),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null && pickedDate != _plantingDate) {
      setState(() => _plantingDate = pickedDate);
      await _saveUserData();
      if (_isConnected) {
        _calculateIrrigationNeeds();
      }
    }
  }

  /// Calculates irrigation needs.
  void _calculateIrrigationNeeds() {
    if (_selectedCrop == null || _plantingDate == null) {
      setState(() {
        _irrigationRecommendation = "Please select a crop and planting date.";
      });
      return;
    }

    final daysSincePlanting = DateTime.now().difference(_plantingDate!).inDays;
    if (daysSincePlanting < 0) {
      setState(() => _irrigationRecommendation = "Planting date cannot be in the future.");
      return;
    }

    final cropData = cropWaterNeeds[_selectedCrop]!;
    final String growthStage;
    final double cropCoefficient;

    final int initialDays = cropData["initialDays"];
    final int developmentDays = cropData["developmentDays"];
    final int midDays = cropData["midDays"];
    final int lateDays = cropData["lateDays"];

    if (daysSincePlanting < initialDays) {
      growthStage = "Initial";
      cropCoefficient = cropData["initialStage"];
    } else if (daysSincePlanting < initialDays + developmentDays) {
      growthStage = "Development";
      cropCoefficient = cropData["developmentStage"];
    } else if (daysSincePlanting < initialDays + developmentDays + midDays) {
      growthStage = "Mid-season";
      cropCoefficient = cropData["midStage"];
    } else if (daysSincePlanting <
        initialDays + developmentDays + midDays + lateDays) {
      growthStage = "Late-season";
      cropCoefficient = cropData["lateStage"];
    } else {
      growthStage = "Harvest-ready / Post-maturity";
      cropCoefficient = (cropData["lateStage"] as double) * 0.7;
    }

    final double optimalMoisture = cropData["optimalMoisture"];
    final double moistureDeficit = optimalMoisture - _soilMoisture;
    const double referenceEToInchesPerDay = 5.0 / 25.4;
    final double etcInchesPerDay = cropCoefficient * referenceEToInchesPerDay;

    String recommendationMessage;
    if (moistureDeficit > 15) {
      double waterAmountInches = (moistureDeficit / 100.0) * 2.0;
      waterAmountInches = (waterAmountInches + etcInchesPerDay).clamp(0.1, 3.0);
      recommendationMessage =
          "❗ Urgent irrigation needed: Apply approx. ${waterAmountInches.toStringAsFixed(1)} inches.";
    } else if (moistureDeficit > 5) {
      double waterAmountInches = (moistureDeficit / 100.0) * 1.0;
      waterAmountInches = (waterAmountInches + etcInchesPerDay).clamp(0.1, 2.0);
      recommendationMessage =
          "💧 Irrigation recommended: Apply approx. ${waterAmountInches.toStringAsFixed(1)} inches.";
    } else if (moistureDeficit > -10) {
      recommendationMessage =
          "✅ Soil moisture is adequate. Monitor daily ETc: ~${etcInchesPerDay.toStringAsFixed(2)} inches.";
    } else {
      recommendationMessage =
          "⚠️ Soil moisture is excessive. Ensure proper drainage. Avoid irrigation.";
    }

    final totalGrowthCycleDays =
        initialDays + developmentDays + midDays + lateDays;
    final int maturityPercentage = totalGrowthCycleDays > 0
        ? min(100, (daysSincePlanting / totalGrowthCycleDays * 100)).round()
        : 0;

    setState(() {
      _irrigationRecommendation = """
🌱 Growth Stage: $growthStage ($daysSincePlanting days)
📅 Maturity: $maturityPercentage%
💧 Optimal Moisture: ${optimalMoisture.toStringAsFixed(1)}%
🌡️ Current Moisture: ${_soilMoisture.toStringAsFixed(1)}%
      
$recommendationMessage
(Note: Daily water use (ETc) is approx. ${etcInchesPerDay.toStringAsFixed(2)} inches.)""";
    });
    // The _saveSensorDataLog() call is now gone from here.
  }

  // REPLACE the old _saveSensorDataLog method with this new one
  Future<void> _saveAndLogData() async {
    if (!_isConnected || _selectedCrop == null || _plantingDate == null) {
      _showSnackBar("Cannot log data. Ensure sensor is connected and crop info is set.");
      return;
    }
    // Make sure recommendation is current before saving
    _calculateIrrigationNeeds();

    final eventData = {
      'source': 'Sensor',
      'crop': _selectedCrop,
      'cropStage': _getGrowthStage(DateTime.now().difference(_plantingDate!).inDays),
      'temperature': _temperature,
      'soilMoisture': _soilMoisture,
      'waterAmount': _parseWaterAmountFromRecommendation(_irrigationRecommendation),
      'recommendation': _irrigationRecommendation,
      'location': null,
      'plantingDate': _plantingDate?.millisecondsSinceEpoch,
    };

    if (widget.initialEvent != null) {
      // If we're editing, update the existing event
      await UserInfoManager.updateIrrigationEvent(widget.initialEvent!['timestamp'], eventData);
    } else {
      // Otherwise, log a new event
      await UserInfoManager.logIrrigationEvent(
        source: 'Sensor',
        crop: _selectedCrop,
        cropStage: eventData['cropStage'] as String,
        temperature: _temperature,
        soilMoisture: _soilMoisture,
        waterAmount: eventData['waterAmount'] as double?,
        recommendation: _irrigationRecommendation,
        location: null,
        plantingDate: _plantingDate?.millisecondsSinceEpoch, // This line is added
      );
    }
    
    _showSnackBar("Sensor data saved and logged!");
    if(mounted) Navigator.of(context).pop();
  }

  /// Shows the Bluetooth connection dialog.
  void _showBluetoothConnectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        // Use a StatefulBuilder so the dialog can update its own state
        return StatefulBuilder(builder: (context, setDialogState) {
          // A local function to refresh the dialog's state
          void refreshDialog() {
            if (mounted) {
              setDialogState(() {});
            }
          }

          return AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.bluetooth, color: Colors.blueAccent),
                SizedBox(width: 10),
                Text('Bluetooth Devices'),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              height: 400,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_bluetoothState != BluetoothState.STATE_ON) ...[
                    const Text('Bluetooth is currently disabled.'),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.bluetooth_searching),
                      label: const Text('Enable Bluetooth'),
                      onPressed: () async {
                        await _enableBluetooth();
                        // Re-check the state after attempting to enable
                        if (_isMobilePlatform) {
                          _bluetoothState = await FlutterBluetoothSerial.instance.state;
                        }
                        refreshDialog();
                      },
                    ),
                  ] else ...[
                    ElevatedButton.icon(
                      icon: Icon(_isScanningBluetooth ? Icons.stop_circle_outlined : Icons.search),
                      label: Text(_isScanningBluetooth ? 'Stop Scan' : 'Scan for Devices'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isScanningBluetooth ? Colors.redAccent : Colors.blueAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _isConnectingToBluetooth
                          ? null
                          : () async {
                              await _scanForBluetoothDevices();
                              refreshDialog();
                            },
                    ),
                    if (_isScanningBluetooth)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: LinearProgressIndicator(),
                      ),
                    if (_isConnectingToBluetooth || _isBluetoothConnected)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          _bluetoothConnectionStatus,
                          style: TextStyle(
                              color: _isBluetoothConnected ? Colors.green : Colors.orange,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    Expanded(
                      child: _devicesList.isEmpty && !_isScanningBluetooth
                          ? const Center(child: Text('No devices found. Try scanning.'))
                          : ListView.builder(
                              itemCount: _devicesList.length,
                              itemBuilder: (context, index) {
                                final device = _devicesList[index];
                                final bool isThisDeviceConnected = _connectedDevice?.address == device.address;
                                return Card(
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.devices,
                                      color: isThisDeviceConnected ? Colors.green : Theme.of(context).colorScheme.secondary,
                                    ),
                                    title: Text(device.name ?? 'Unknown Device'),
                                    subtitle: Text(device.address),
                                    trailing: isThisDeviceConnected
                                        ? const Icon(Icons.check_circle, color: Colors.green)
                                        : null,
                                    onTap: (isThisDeviceConnected || _isConnectingToBluetooth)
                                        ? null
                                        : () {
                                            Navigator.of(dialogContext).pop();
                                            _connectToBluetoothDevice(device);
                                          },
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Close'),
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              if (_isBluetoothConnected)
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                  child: const Text('Disconnect Sensor'),
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _disconnectFromSensor();
                  },
                ),
            ],
          );
        });
      },
    ).then((_) {
      if (_isScanningBluetooth && _isMobilePlatform) {
        FlutterBluetoothSerial.instance.cancelDiscovery();
      }
      setState(() => _isScanningBluetooth = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Irrigation Sensor'),
        actions: [
          if (_isConnected)
            IconButton(
              icon: Icon(Icons.power_settings_new, color: Colors.redAccent[700]),
              onPressed: _disconnectFromSensor,
              tooltip: 'Disconnect Sensor',
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildCropSelectionSection(theme),
            const SizedBox(height: 20),
            _buildPlantingDateSection(theme),
            const SizedBox(height: 20),
            _buildSensorModeSwitch(theme),
            const SizedBox(height: 25),
            if (!_isConnected)
              _buildConnectionButtons(theme)
            else ...[
              _buildSensorDataDisplay(theme),
              const SizedBox(height: 20),
              _buildIrrigationRecommendationCard(theme),
              const SizedBox(height: 20), // ADD this spacer
              // ADD THIS NEW BUTTON
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(widget.initialEvent != null ? "Update Log" : "Save Current Log"),
                onPressed: _saveAndLogData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// Builds the sensor mode switch.
  Widget _buildSensorModeSwitch(ThemeData theme) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _useBluetooth ? 'Bluetooth Sensor' : 'Automated Sensor',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Switch(
              value: _useBluetooth,
              onChanged: (value) {
                setState(() {
                  _useBluetooth = value;
                  _disconnectFromSensor();
                  if (_useBluetooth) {
                    _initializeBluetooth();
                  } else {
                    if (_selectedCrop != null && _plantingDate != null) {
                      _connectToSimulatedSensor();
                    }
                  }
                });
                _saveUserData(); // Save the mode preference
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the crop selection UI.
  Widget _buildCropSelectionSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            labelText: 'Search from ${_supportedCrops.length}+ Crops',
            hintText: 'E.g., Corn, Tomato, Wheat...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      FocusScope.of(context).unfocus();
                    },
                  )
                : null,
          ),
        ),
        if (_searchController.text.isNotEmpty &&
            _filteredCrops.isNotEmpty) ...[
          const SizedBox(height: 8),
          Material(
            elevation: 4.0,
            borderRadius: BorderRadius.circular(10.0),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _filteredCrops.length,
                itemBuilder: (context, index) {
                  final crop = _filteredCrops[index];
                  final bool isSelected = _selectedCrop == crop;
                  return ListTile(
                    leading: Icon(Icons.eco_outlined,
                        color: isSelected ? theme.primaryColor : Colors.grey[600]),
                    title: Text(crop,
                        style: TextStyle(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal)),
                    tileColor:
                        isSelected ? theme.primaryColor.withOpacity(0.1) : null,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    trailing: isSelected
                        ? Icon(Icons.check_circle, color: theme.primaryColor)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedCrop = crop;
                        _searchController.clear();
                        FocusScope.of(context).unfocus();
                      });
                      _saveUserData();
                      if (_isConnected) {
                        _calculateIrrigationNeeds();
                      }
                    },
                  );
                },
              ),
            ),
          ),
        ] else if (_searchController.text.isNotEmpty &&
            _filteredCrops.isEmpty) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('No crops found for "${_searchController.text}".',
                textAlign: TextAlign.center),
          )
        ],
        if (_selectedCrop != null && _searchController.text.isEmpty) ...[
          const SizedBox(height: 12),
          Card(
            elevation: 1,
            color: theme.primaryColorLight.withOpacity(0.5),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  Icon(Icons.agriculture, color: theme.primaryColorDark),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Monitoring: $_selectedCrop",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.primaryColorDark,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.cancel_outlined,
                        color: theme.primaryColorDark.withOpacity(0.7)),
                    tooltip: "Clear selected crop",
                    onPressed: () {
                      setState(() {
                        _selectedCrop = null;
                        _irrigationRecommendation = null;
                      });
                      _saveUserData();
                    },
                  )
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Builds the planting date selection button.
  Widget _buildPlantingDateSection(ThemeData theme) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.calendar_today_outlined),
      label: Text(
        _plantingDate == null
            ? "Select Planting Date"
            : "Planted: ${_plantingDate!.toLocal().toString().split(' ')[0]}",
        style: theme.textTheme.labelLarge?.copyWith(fontSize: 16),
      ),
      style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          backgroundColor: theme.colorScheme.secondaryContainer,
          foregroundColor: theme.colorScheme.onSecondaryContainer,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600)),
      onPressed: () => _selectPlantingDate(context),
    );
  }

  /// Builds the connection buttons.
  Widget _buildConnectionButtons(ThemeData theme) {
    return Column(
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.sensors, size: 26),
          label: Text(_useBluetooth
              ? "CONNECT BLUETOOTH SENSOR"
              : "START AUTOMATED SENSOR"),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            if (_selectedCrop == null || _plantingDate == null) {
              _showSnackBar("Please select a crop and planting date first.");
              return;
            }
            if (_useBluetooth) {
              _showBluetoothConnectionDialog();
            } else {
              _connectToSimulatedSensor();
            }
          },
        ),
      ],
    );
  }

  /// Builds the sensor data display.
  Widget _buildSensorDataDisplay(ThemeData theme) {
    return Card(
      elevation: 2,
      color: _isBluetoothConnected ? Colors.blue[50] : Colors.green[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
            color: _isBluetoothConnected
                ? Colors.blue[200]!
                : Colors.green[200]!,
            width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isBluetoothConnected
                      ? Icons.bluetooth_audio_rounded
                      : Icons.online_prediction_rounded,
                  color: _isBluetoothConnected
                      ? theme.primaryColor
                      : Colors.green[700],
                  size: 28,
                ),
                const SizedBox(width: 10),
                Text(
                  _isBluetoothConnected
                      ? "BLUETOOTH SENSOR"
                      : "AUTOMATED SENSOR",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _isBluetoothConnected
                        ? theme.primaryColor
                        : Colors.green[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSensorValueItem(
                  theme,
                  icon: Icons.water_drop_outlined,
                  value: "${_soilMoisture.toStringAsFixed(1)}%",
                  label: "Soil Moisture",
                  color: Colors.blueAccent,
                ),
                _buildSensorValueItem(
                  theme,
                  icon: Icons.thermostat_outlined,
                  value: "${_temperature.toStringAsFixed(1)}°F",
                  label: "Temperature",
                  color: Colors.redAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Helper to build a single sensor value display item.
  Widget _buildSensorValueItem(ThemeData theme,
      {required IconData icon,
      required String value,
      required String label,
      required Color color}) {
    return Column(
      children: [
        Icon(icon, size: 36, color: color),
        const SizedBox(height: 8),
        Text(value,
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[700])),
      ],
    );
  }

  /// Builds the irrigation recommendation card.
  Widget _buildIrrigationRecommendationCard(ThemeData theme) {
    if (_irrigationRecommendation == null ||
        _irrigationRecommendation!.isEmpty) {
      if (_selectedCrop == null || _plantingDate == null) {
        return Card(
          color: Colors.amber[100],
          child: const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Please select a crop and planting date to see recommendations.",
              textAlign: TextAlign.center,
            ),
          ),
        );
      }
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 2,
      color: Colors.orange[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.orange[200]!, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded,
                    color: Colors.orange[800], size: 28),
                const SizedBox(width: 10),
                Text(
                  "IRRIGATION ADVICE",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange[900],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _irrigationRecommendation!,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}