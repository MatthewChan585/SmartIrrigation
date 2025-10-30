import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Centralized manager for storing, retrieving, and logging user information.
class UserInfoManager {
  // Keys for SharedPreferences
  static const _sensorCropKey = 'sensor_crop';
  static const _sensorPlantingDateKey = 'sensor_planting_date';
  static const _sensorUseBluetoothKey = 'sensor_use_bluetooth';

  static const _manualCropKey = 'manual_crop';
  static const _manualCropStageKey = 'manual_crop_stage';
  static const _manualTemperatureKey = 'manual_temperature';
  static const _manualSoilMoistureKey = 'manual_soil_moisture';
  static const _manualWaterAmountKey = 'manual_water_amount';
  static const _manualRecommendationKey = 'manual_recommendation';
  static const _manualTimestampKey = 'manual_timestamp';

  static const _apiLatKey = 'api_lat';
  static const _apiLngKey = 'api_lng';
  static const _apiSelectedAddressKey = 'selected_address';
  static const _apiSelectedCropKey = 'selected_crop';
  static const _apiPlantingDateKey = 'planting_date';
  static const _apiWaterAmountKey = 'api_water_amount';
  static const _apiRecommendationKey = 'api_recommendation';
  static const _apiTimestampKey = 'api_timestamp'; // Added timestamp for API

  static const _historyKey = 'irrigation_history';

  static Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // --- SensorScreen Data ---
  static Future<void> saveSensorData({
    String? crop,
    DateTime? plantingDate,
    bool? useBluetooth,
  }) async {
    final prefs = await _prefs;
    if (crop != null) await prefs.setString(_sensorCropKey, crop);
    if (plantingDate != null) await prefs.setInt(_sensorPlantingDateKey, plantingDate.millisecondsSinceEpoch);
    if (useBluetooth != null) await prefs.setBool(_sensorUseBluetoothKey, useBluetooth);
  }

  static Future<Map<String, dynamic>> loadSensorData() async {
    final prefs = await _prefs;
    return {
      'crop': prefs.getString(_sensorCropKey),
      'plantingDate': prefs.getInt(_sensorPlantingDateKey) != null
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt(_sensorPlantingDateKey)!)
          : null,
      'useBluetooth': prefs.getBool(_sensorUseBluetoothKey),
    };
  }
  
  // --- ManualEntryScreen Data ---
  static Future<void> saveManualData({
    String? crop,
    String? cropStage,
    double? temperature,
    double? soilMoisture,
    double? waterAmount,
    String? recommendation,
  }) async {
    final prefs = await _prefs;
    if (crop != null) await prefs.setString(_manualCropKey, crop);
    if (cropStage != null) await prefs.setString(_manualCropStageKey, cropStage);
    if (temperature != null) await prefs.setDouble(_manualTemperatureKey, temperature);
    if (soilMoisture != null) await prefs.setDouble(_manualSoilMoistureKey, soilMoisture);
    if (waterAmount != null) await prefs.setDouble(_manualWaterAmountKey, waterAmount);
    if (recommendation != null) await prefs.setString(_manualRecommendationKey, recommendation);
    await prefs.setInt(_manualTimestampKey, DateTime.now().millisecondsSinceEpoch);
  }

  static Future<Map<String, dynamic>> loadManualData() async {
    final prefs = await _prefs;
    return {
      'crop': prefs.getString(_manualCropKey),
      'cropStage': prefs.getString(_manualCropStageKey),
      'temperature': prefs.getDouble(_manualTemperatureKey),
      'soilMoisture': prefs.getDouble(_manualSoilMoistureKey),
      'waterAmount': prefs.getDouble(_manualWaterAmountKey),
      'recommendation': prefs.getString(_manualRecommendationKey),
      'timestamp': prefs.getInt(_manualTimestampKey) != null
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt(_manualTimestampKey)!)
          : null,
    };
  }

  // --- ApiScreen Data ---
  static Future<void> saveApiData({
    LatLng? location,
    String? address,
    String? crop,
    DateTime? plantingDate,
    double? waterAmount,
    String? recommendation,
  }) async {
    final prefs = await _prefs;
    if (location != null) {
      await prefs.setDouble(_apiLatKey, location.latitude);
      await prefs.setDouble(_apiLngKey, location.longitude);
    }
    if (address != null) await prefs.setString(_apiSelectedAddressKey, address);
    if (crop != null) await prefs.setString(_apiSelectedCropKey, crop);
    if (plantingDate != null) await prefs.setInt(_apiPlantingDateKey, plantingDate.millisecondsSinceEpoch);
    if (waterAmount != null) await prefs.setDouble(_apiWaterAmountKey, waterAmount);
    if (recommendation != null) await prefs.setString(_apiRecommendationKey, recommendation);
    await prefs.setInt(_apiTimestampKey, DateTime.now().millisecondsSinceEpoch);
  }

  static Future<Map<String, dynamic>> loadApiData() async {
    final prefs = await _prefs;
    final lat = prefs.getDouble(_apiLatKey);
    final lng = prefs.getDouble(_apiLngKey);
    return {
      'location': (lat != null && lng != null) ? LatLng(lat, lng) : null,
      'address': prefs.getString(_apiSelectedAddressKey),
      'crop': prefs.getString(_apiSelectedCropKey),
      'plantingDate': prefs.getInt(_apiPlantingDateKey) != null
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt(_apiPlantingDateKey)!)
          : null,
      'waterAmount': prefs.getDouble(_apiWaterAmountKey),
      'recommendation': prefs.getString(_apiRecommendationKey),
      'timestamp': prefs.getInt(_apiTimestampKey) != null
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt(_apiTimestampKey)!)
          : null,
    };
  }

  // --- History Management ---
  static Future<void> logIrrigationEvent({
    required String source,
    required String? crop,
    String? cropStage,
    double? temperature,
    double? soilMoisture,
    double? waterAmount,
    String? recommendation,
    String? location,
    int? plantingDate, // This line is added
  }) async {
    final prefs = await _prefs;
    final history = prefs.getStringList(_historyKey) ?? [];

    final event = {
      'source': source,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'crop': crop,
      'cropStage': cropStage,
      'temperature': temperature,
      'soilMoisture': soilMoisture,
      'waterAmount': waterAmount,
      'recommendation': recommendation,
      'location': location,
      'plantingDate': plantingDate, // This line is added
    };
    
    event.removeWhere((key, value) => value == null);

    history.add(json.encode(event));
    await prefs.setStringList(_historyKey, history);
  }
  
  // Deletes a specific event from history based on its timestamp
  static Future<void> deleteIrrigationEvent(int timestamp) async {
    final prefs = await _prefs;
    final history = prefs.getStringList(_historyKey) ?? [];
    history.removeWhere((eventString) {
      try {
        final Map<String, dynamic> event = json.decode(eventString);
        return event['timestamp'] == timestamp;
      } catch (e) {
        return false;
      }
    });
    await prefs.setStringList(_historyKey, history);
  }
  
  // Updates a specific event in the history
  static Future<void> updateIrrigationEvent(int oldTimestamp, Map<String, dynamic> updatedEvent) async {
    final prefs = await _prefs;
    final history = prefs.getStringList(_historyKey) ?? [];
    final eventIndex = history.indexWhere((eventString) {
       try {
        final Map<String, dynamic> event = json.decode(eventString);
        return event['timestamp'] == oldTimestamp;
      } catch (e) {
        return false;
      }
    });

    if (eventIndex != -1) {
      history[eventIndex] = json.encode(updatedEvent);
      await prefs.setStringList(_historyKey, history);
    }
  }

  /// Retrieves the entire irrigation history.
  static Future<List<Map<String, dynamic>>> getIrrigationHistory() async {
    final prefs = await _prefs;
    final history = prefs.getStringList(_historyKey) ?? [];
    return history.map((e) {
      try {
        return json.decode(e) as Map<String, dynamic>;
      } catch (_) {
        return {'error': 'Invalid history entry'};
      }
    }).toList();
  }

  /// Clears all user data from SharedPreferences.
  static Future<void> clearAllData() async {
    final prefs = await _prefs;
    await prefs.clear();
  }
}
