import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:async';
import 'user_manager_screen.dart';

/// A screen that allows users to get irrigation recommendations based on weather data.
///
/// Users can select a location, crop type, and planting date to receive a calculated
/// irrigation recommendation from a weather API. It also supports editing existing
/// irrigation events.
class ApiScreen extends StatefulWidget {
  /// An optional map containing initial event data to pre-fill the screen for editing.
  final Map<String, dynamic>? initialEvent;

  /// Creates an instance of ApiScreen.
  ///
  /// The [initialEvent] is optional and used to populate the screen
  /// with existing data for an update operation.
  const ApiScreen({super.key, this.initialEvent});

  @override
  ApiScreenState createState() => ApiScreenState();
}

/// The state for the [ApiScreen] widget.
///
/// Manages all the logic for user input, API requests, state changes,
/// and building the UI.
class ApiScreenState extends State<ApiScreen> {
  // Map-related state variables
  GoogleMapController? _mapController;
  bool _isLoadingMap = true;
  bool _mapError = false;
  LatLng? _selectedLocation;

  // User input and data state variables
  String? _selectedAddress;
  String? _selectedCrop;
  DateTime? _plantingDate;
  final TextEditingController _addressController = TextEditingController();
  final Map<String, List<Map<String, dynamic>>> _searchCache = {};
  List<Map<String, dynamic>> _searchResults = [];

  // UI state variables
  bool _isLoading = false;
  bool _loadingCrops = false;
  bool _searchingLocations = false;
  String? _errorMessage;

  // API and calculation result variables
  Map<String, dynamic>? _weatherData;
  double? _irrigationRecommendation;
  List<String> _crops = [];
  Timer? _debounceTimer;

  // Constants and HTTP client
  static const String ibmApiKey = "kkhit3JKleMmY-eo3FnRwLmqJdfLI_srkkMsgeHyLMKV"; // API key for weather service
  final http.Client _httpClient = http.Client();

  /// Initializes the state.
  ///
  /// This method is called when the widget is first inserted into the widget tree.
  /// It checks for location permissions, loads initial data, and fetches crop types.
  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _checkPermissions();
    }
    _loadInitialData();
    _fetchCropTypes();
  }

  /// Loads initial data when the screen is created.
  ///
  /// If `widget.initialEvent` is provided, it populates the form for editing.
  /// Otherwise, it loads the last used API data from `UserInfoManager`.
  Future<void> _loadInitialData() async {
    if (widget.initialEvent != null) {
      final event = widget.initialEvent!;
      // Pre-fill data for editing an existing event
      setState(() {
        _selectedCrop = event['crop'];
        _plantingDate = event['plantingDate'] != null
            ? DateTime.fromMillisecondsSinceEpoch(event['plantingDate'])
            : null;
        _selectedAddress = event['location'];
        _errorMessage = event['recommendation']; // Show old recommendation
        if (_selectedAddress != null) {
          _addressController.text = _selectedAddress!;
        }
      });
    } else {
      // Load last saved data for a new entry
      final apiData = await UserInfoManager.loadApiData();
      setState(() {
        _selectedLocation = apiData['location'];
        _selectedAddress = apiData['address'];
        if (_selectedAddress != null) {
          _addressController.text = _selectedAddress!;
        }
        _selectedCrop = apiData['crop'];
        _plantingDate = apiData['plantingDate'];
      });
    }
  }

  /// Cleans up resources when the widget is removed from the widget tree.
  @override
  void dispose() {
    _addressController.dispose();
    _debounceTimer?.cancel();
    _httpClient.close();
    super.dispose();
  }

  /// Checks and requests location permissions if not already granted.
  ///
  /// This is only relevant for mobile platforms (not web).
  Future<void> _checkPermissions() async {
    try {
      var status = await Permission.location.status;
      if (kDebugMode) {
        print("Location permission status: $status");
      }
      if (!status.isGranted) {
        status = await Permission.location.request();
        if (kDebugMode) {
          print("Location permission after request: $status");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error checking permissions: $e");
      }
    }
  }

  /// Initiates a location search with a debounce mechanism.
  ///
  /// This prevents firing too many search requests while the user is typing.
  /// A search is only performed after the user stops typing for 500ms.
  /// @param query The search string entered by the user.
  Future<void> _searchWithDebounce(String query) {
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    if (query.length < 3) {
      setState(() {
        _searchResults = [];
      });
      return Future.value();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (_searchCache.containsKey(query)) {
        setState(() {
          _searchResults = _searchCache[query]!;
        });
      } else {
        _performSearch(query);
      }
    });
    return Future.value();
  }

  /// Performs the location search using the Nominatim (OpenStreetMap) API.
  ///
  /// Caches results to avoid re-fetching for the same query.
  /// @param query The search string to look for.
  Future<void> _performSearch(String query) async {
    if (query.length < 3) return;

    if (!_searchCache.containsKey(query)) {
      setState(() {
        _searchingLocations = true;
      });
    }

    try {
      final url = Uri.parse(
          'https://nominatim.openstreetmap.org/search?format=json&q=$query&limit=5');

      final response = await _httpClient.get(
        url,
        headers: {'Accept': 'application/json', 'User-Agent': 'MyFlutterApp/1.0'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final results = data.map((item) => {
              'name': item['display_name'],
              'lat': double.parse(item['lat']),
              'lon': double.parse(item['lon']),
            }).toList();

        _searchCache[query] = results;

        if (_addressController.text == query) {
          setState(() {
            _searchResults = results;
            _searchingLocations = false;
          });
        }
      } else {
        throw Exception('Failed to load locations: ${response.statusCode}');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error searching locations: $e");
      }
      if (_addressController.text == query) {
        setState(() {
          _searchingLocations = false;
          _searchResults = [];
        });
      }
    }
  }

  /// Updates the state when a user selects a location from the search results.
  ///
  /// @param location A map containing the name, latitude, and longitude of the selected location.
  void _selectLocation(Map<String, dynamic> location) {
    setState(() {
      _selectedLocation = LatLng(location['lat'], location['lon']);
      _selectedAddress = location['name'];
      _addressController.text = location['name'];
      _searchResults = [];
    });

    _moveToSelectedLocation();
  }

  /// Fetches available crop types from the weather API.
  ///
  /// If the API call fails or returns no crops, it falls back to a predefined list.
  Future<void> _fetchCropTypes() async {
    if (_loadingCrops) return;
    setState(() => _loadingCrops = true);
    try {
      const url = "https://api.weather.com/v3/wx/forecast/agriculture/croptype?apiKey=$ibmApiKey";

      final response = await _httpClient.get(Uri.parse(url)).timeout(
            const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List<String> fetchedCrops = [];
        if (data['cropTypes'] != null && data['cropTypes'] is List) {
          fetchedCrops = List<String>.from(data['cropTypes']);
        }
        setState(() {
          _crops = fetchedCrops.isNotEmpty
              ? fetchedCrops
              : [ // Fallback list
                  "Corn", "Wheat", "Soybeans", "Rice", "Cotton",
                  "Tomatoes", "Potatoes", "Lettuce", "Carrots"
                ];
          _loadingCrops = false;
        });
      } else {
        throw Exception("Failed to load crop types: ${response.statusCode}");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching crop types: $e");
      }
      setState(() {
        _crops = [ // Fallback list
          "Corn", "Wheat", "Soybeans", "Rice", "Cotton",
          "Tomatoes", "Potatoes", "Lettuce", "Carrots"
        ];
        _loadingCrops = false;
      });
    }
  }

  /// Fetches 15-day agricultural weather forecast data.
  ///
  /// Requires a selected location, crop, and planting date. If the API call fails,
  /// it resorts to using mock data for demonstration purposes.
  Future<void> _fetchWeatherData() async {
    if (_selectedLocation == null || _selectedCrop == null || _plantingDate == null) {
      setState(() => _errorMessage = "Please select location, crop, and planting date.");
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _weatherData = null;
      _irrigationRecommendation = null;
    });

    try {
      final encodedLat = _selectedLocation!.latitude.toString();
      final encodedLng = _selectedLocation!.longitude.toString();

      final url = Uri.parse("https://api.weather.com/v3/wx/forecast/hourly/agriculture/15day"
          "?geocode=$encodedLat,$encodedLng"
          "&format=json&units=e&apiKey=$ibmApiKey");

      if (kDebugMode) {
        print("Fetching weather data from: $url");
      }

      final response = await _httpClient.get(
        url,
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'MyFlutterApp/1.0'
        },
      ).timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        if (kDebugMode) {
          print("Weather API response received");
        }
        final data = jsonDecode(response.body);
        setState(() {
          _weatherData = data;
          _isLoading = false;
        });
        _calculateIrrigationNeeds();
      } else {
        if (kDebugMode) {
          print("Using mock weather data (API returned ${response.statusCode})");
        }
        _useMockWeatherData();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching weather data: $e");
        print("Using mock weather data instead");
      }
      _useMockWeatherData();
    }
  }

  void _useMockWeatherData() {
    final mockData = {
      "soilMoisture": [35.0],
      "evapotranspiration": [0.18],
      "temperature": [78.0],
      "temperatureMin": [58.0],
      "climateStressFactor": [1.2],
    };

    setState(() {
      _weatherData = mockData;
      _isLoading = false;
    });
    _calculateIrrigationNeeds();
  }

  /// Calculates the irrigation recommendation based on fetched or mock weather data.
  ///
  /// This method uses various agricultural metrics like evapotranspiration,
  /// crop coefficient, soil moisture, and growing degree days (GDD) to determine
  /// the amount of water needed.
  Future<void> _calculateIrrigationNeeds() async {
    if (_weatherData == null || _selectedCrop == null || _plantingDate == null) return;

    try {
      final daysSincePlanting = DateTime.now().difference(_plantingDate!).inDays;

      // Safely extract data with fallbacks
      double soilMoisture = 30.0;
      if (_weatherData!.containsKey("soilMoisture") &&
          _weatherData!["soilMoisture"] is List &&
          _weatherData!["soilMoisture"].isNotEmpty) {
        soilMoisture = (_weatherData!["soilMoisture"][0] as num).toDouble();
      }

      double evapotranspiration = 0.15;
      if (_weatherData!.containsKey("evapotranspiration") &&
          _weatherData!["evapotranspiration"] is List &&
          _weatherData!["evapotranspiration"].isNotEmpty) {
        evapotranspiration = (_weatherData!["evapotranspiration"][0] as num).toDouble();
      }

      double maxTemp = 75.0;
      if (_weatherData!.containsKey("temperature") &&
          _weatherData!["temperature"] is List &&
          _weatherData!["temperature"].isNotEmpty) {
        maxTemp = (_weatherData!["temperature"][0] as num).toDouble();
      }

      double minTemp = 55.0;
      if (_weatherData!.containsKey("temperatureMin") &&
          _weatherData!["temperatureMin"] is List &&
          _weatherData!["temperatureMin"].isNotEmpty) {
        minTemp = (_weatherData!["temperatureMin"][0] as num).toDouble();
      }

      // Calculate Growing Degree Days (GDD)
      const double baseTemp = 50.0;
      double gdd = ((maxTemp + minTemp) / 2) - baseTemp;
      gdd = gdd < 0 ? 0 : gdd;

      // Determine growth stage and maturity
      final String growthStage = _getGrowthStage(daysSincePlanting);
      double cropCoefficient = _getCropCoefficient(daysSincePlanting);

      const double totalGDDRequired = 2700.0; // Example for corn
      double maturityPercentage = (daysSincePlanting * gdd / totalGDDRequired) * 100;
      maturityPercentage = maturityPercentage > 100 ? 100 : maturityPercentage;

      // Calculate water needed in inches
      const double fieldCapacity = 100.0;
      double waterNeeded = evapotranspiration * cropCoefficient * (1 - (soilMoisture / fieldCapacity));

      // Apply climate stress factor
      double climateStressFactor = 1.0;
      if (_weatherData!.containsKey("climateStressFactor") &&
          _weatherData!["climateStressFactor"] is List &&
          _weatherData!["climateStressFactor"].isNotEmpty) {
        climateStressFactor = (_weatherData!["climateStressFactor"][0] as num).toDouble();
        waterNeeded *= climateStressFactor;
      }

      // Convert inches to gallons per acre
      final double gallonsPerAcre = waterNeeded * 27154;

      // Format the recommendation text
      final recommendationText = "Growth Stage: $growthStage (${maturityPercentage.toStringAsFixed(0)}% mature)\n"
          "Soil Moisture: ${soilMoisture.toStringAsFixed(1)}%\n"
          "Evapotranspiration: ${evapotranspiration.toStringAsFixed(2)} in/day\n"
          "Growing Degree Days: ${gdd.toStringAsFixed(1)}\n"
          "Climate Stress Factor: ${climateStressFactor.toStringAsFixed(2)}\n\n"
          "Recommended Irrigation: ${waterNeeded.toStringAsFixed(2)} inches\n"
          "(≈ ${gallonsPerAcre.toStringAsFixed(0)} gallons per acre)";

      setState(() {
        _irrigationRecommendation = waterNeeded;
        _errorMessage = recommendationText;
      });

    } catch (e) {
      if (kDebugMode) {
        print("Error calculating irrigation needs: $e");
      }
      setState(() {
        _errorMessage = "Error calculating irrigation needs: $e";
      });
    }

    // Save the latest recommendation details to shared preferences
    final prefs = await SharedPreferences.getInstance();
    if (_irrigationRecommendation != null) {
      prefs.setDouble('api_water_amount', _irrigationRecommendation!);
    }
    if (_errorMessage != null) {
      prefs.setString('api_recommendation', _errorMessage!);
    }
    prefs.setInt('api_timestamp', DateTime.now().millisecondsSinceEpoch);
  }

  /// Determines the crop coefficient (Kc) based on the number of days since planting.
  ///
  /// The Kc value represents the water use of a specific crop at different growth stages.
  /// @param daysSincePlanting The number of days that have passed since the crop was planted.
  /// @return A [double] representing the crop coefficient.
  double _getCropCoefficient(int daysSincePlanting) {
    if (daysSincePlanting < 30) {
      return 0.3; // Initial stage
    } else if (daysSincePlanting < 60) {
      return 0.7; // Development stage
    } else if (daysSincePlanting < 90) {
      return 1.15; // Mid-season stage
    } else {
      return 0.8; // Late-season stage
    }
  }

  /// Determines the growth stage of the crop.
  ///
  /// @param daysSincePlanting The number of days since the crop was planted.
  /// @return A [String] describing the current growth stage.
  String _getGrowthStage(int daysSincePlanting) {
    if (daysSincePlanting < 30) {
      return "Initial";
    } else if (daysSincePlanting < 60) {
      return "Development";
    } else if (daysSincePlanting < 90) {
      return "Mid-season";
    } else {
      return "Late-season";
    }
  }

  /// Displays a date picker to allow the user to select the planting date.
  ///
  /// @param context The build context for showing the dialog.
  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _plantingDate ?? DateTime.now().subtract(const Duration(days: 30)),
      firstDate: DateTime(2023, 1),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _plantingDate = picked;
      });
    }
  }

  /// Callback function that is called when the Google Map is successfully created.
  ///
  /// @param controller The [GoogleMapController] for the created map.
  void _onMapCreated(GoogleMapController controller) {
    if (kDebugMode) {
      print("Map created successfully");
    }
    setState(() {
      _mapController = controller;
      _isLoadingMap = false;
      _mapError = false;
    });
    if (_selectedLocation != null) {
      _moveToSelectedLocation();
    }
  }

  /// Animates the map camera to the currently selected location.
  void _moveToSelectedLocation() {
    if (_mapController != null && _selectedLocation != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(_selectedLocation!, 14),
      );
    }
  }

  /// Saves the current recommendation and inputs as a new irrigation event log.
  ///
  /// If the screen was opened for editing, it updates the existing event.
  /// Otherwise, it creates a new log entry.
  Future<void> _saveAndLogData() async {
    if (_irrigationRecommendation == null || _selectedCrop == null || _plantingDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot save. Please calculate a recommendation first.'), backgroundColor: Colors.red),
      );
      return;
    }

    final eventData = {
      'source': 'API',
      'crop': _selectedCrop,
      'cropStage': _getGrowthStage(DateTime.now().difference(_plantingDate!).inDays),
      'temperature': _weatherData?['temperature']?[0] ?? 0.0,
      'soilMoisture': _weatherData?['soilMoisture']?[0] ?? 0.0,
      'waterAmount': _irrigationRecommendation,
      'recommendation': _errorMessage,
      'location': _selectedAddress,
      'plantingDate': _plantingDate?.millisecondsSinceEpoch,
    };
    
    try {
      if (widget.initialEvent != null) {
        // Update existing event
        await UserInfoManager.updateIrrigationEvent(widget.initialEvent!['timestamp'], eventData);
      } else {
        // Log a new event
        await UserInfoManager.logIrrigationEvent(
          source: 'API',
          crop: eventData['crop'] as String?,
          cropStage: eventData['cropStage'] as String?,
          temperature: eventData['temperature'] as double?,
          soilMoisture: eventData['soilMoisture'] as double?,
          waterAmount: eventData['waterAmount'] as double?,
          recommendation: eventData['recommendation'] as String?,
          location: eventData['location'] as String?,
          plantingDate: eventData['plantingDate'] as int?,
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('API Recommendation Saved!'), backgroundColor: Colors.green),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
       if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving data: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }
  
  /// Converts latitude and longitude coordinates into a human-readable address.
  ///
  /// @param location The [LatLng] to be reverse geocoded.
  Future<void> _reverseGeocode(LatLng location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      ).timeout(const Duration(seconds: 10));

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        // Build a comprehensive address string
        List<String> addressParts = [];
        if (place.street != null && place.street!.isNotEmpty) addressParts.add(place.street!);
        if (place.locality != null && place.locality!.isNotEmpty) addressParts.add(place.locality!);
        if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty) addressParts.add(place.administrativeArea!);
        if (place.postalCode != null && place.postalCode!.isNotEmpty) addressParts.add(place.postalCode!);
        if (place.country != null && place.country!.isNotEmpty) addressParts.add(place.country!);

        String address = addressParts.isNotEmpty
            ? addressParts.join(", ")
            : "Location at (${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)})";

        setState(() {
          _selectedAddress = address;
          _addressController.text = address;
        });
      } else {
        // Fallback if no address is found
        setState(() {
          _selectedAddress = "Location at (${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)})";
          _addressController.text = _selectedAddress!;
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error in reverse geocoding: $e");
      }
      // Fallback on error
      setState(() {
        _selectedAddress = "Location at (${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)})";
        _addressController.text = _selectedAddress!;
      });
    }
  }


  /// Builds the widget tree for the screen.
  ///
  /// @param context The build context.
  /// @return The widget representing the screen.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialEvent != null ? "Edit API Log" : "Use API for Irrigation"),
        actions: [
          if (_mapError)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  _isLoadingMap = true;
                  _mapError = false;
                });
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Location Search Input
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: _addressController,
                  decoration: InputDecoration(
                    hintText: "Search for a location",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
                    suffixIcon: _addressController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _addressController.clear();
                                _searchResults.clear();
                              });
                            },
                          )
                        : null,
                  ),
                  onChanged: _searchWithDebounce,
                ),
                if (_searchResults.isNotEmpty)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.1),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final result = _searchResults[index];
                        return ListTile(
                          title: Text(
                            result['name'],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () => _selectLocation(result),
                        );
                      },
                    ),
                  ),
                if (_searchingLocations)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
          // Google Map Display
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                if (_mapError)
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red, size: 48),
                        const SizedBox(height: 16),
                        const Text(
                          "Failed to load Google Maps",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Please check your network connection and API key",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                else
                  GoogleMap(
                    onMapCreated: _onMapCreated,
                    initialCameraPosition: CameraPosition(
                      target: _selectedLocation ?? const LatLng(37.7749, -122.4194), // Default to SF
                      zoom: 10,
                    ),
                    onTap: (LatLng location) {
                      setState(() {
                        _selectedLocation = location;
                        _reverseGeocode(location);
                      });
                    },
                    markers: _selectedLocation != null
                        ? {
                            Marker(
                              markerId: const MarkerId("farm"),
                              position: _selectedLocation!,
                              infoWindow: InfoWindow(
                                title: _selectedAddress ?? "Selected Location",
                                snippet: "${_selectedLocation!.latitude.toStringAsFixed(4)}, ${_selectedLocation!.longitude.toStringAsFixed(4)}",
                              ),
                            )
                          }
                        : {},
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    mapToolbarEnabled: true,
                    compassEnabled: true,
                    zoomControlsEnabled: true,
                  ),
                if (_isLoadingMap && !_mapError)
                  Container(
                    color: const Color.fromARGB(179, 255, 255, 255),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
          // Controls and Recommendation Area
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Crop Selection Dropdown
                    _loadingCrops
                        ? const Center(child: CircularProgressIndicator())
                        : DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'Select Crop',
                              border: OutlineInputBorder(),
                            ),
                            value: _selectedCrop,
                            items: _crops.map((String crop) {
                              return DropdownMenuItem<String>(
                                value: crop,
                                child: Text(crop),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedCrop = newValue;
                              });
                            },
                          ),
                    const SizedBox(height: 16),
                    // Planting Date Selector
                    ElevatedButton.icon(
                      icon: const Icon(Icons.calendar_today),
                      label: Text(_plantingDate == null
                          ? "Select Planting Date"
                          : "Planted on: ${_plantingDate!.toString().split(' ')[0]}"),
                      onPressed: () => _selectDate(context),
                    ),
                    const SizedBox(height: 16),
                    // Selected Location Info Text
                    Text(
                      _selectedLocation == null
                          ? "Search for a location or tap on map to select farm location"
                          : "Selected location: ${_selectedAddress ?? 'Unknown address'}\n(${_selectedLocation!.latitude.toStringAsFixed(4)}, ${_selectedLocation!.longitude.toStringAsFixed(4)})",
                      style: TextStyle(
                        color: _selectedLocation == null ? Colors.red : Colors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // Get Recommendation Button
                    ElevatedButton.icon(
                      icon: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.cloud_download),
                      label: const Text("Get Irrigation Recommendation"),
                      onPressed: (_selectedLocation == null ||
                              _selectedCrop == null ||
                              _plantingDate == null ||
                              _isLoading)
                          ? null
                          : _fetchWeatherData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Save Recommendation Button
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: Text(widget.initialEvent != null ? 'Update Log' : 'Save and Log Recommendation'),
                      onPressed: (_isLoading || _errorMessage == null || _irrigationRecommendation == null) ? null : _saveAndLogData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Recommendation/Error Display Box
                    if (_errorMessage != null)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _irrigationRecommendation != null
                              ? Colors.green.shade50
                              : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: _irrigationRecommendation != null ? Colors.green : Colors.red,
                          ),
                        ),
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(
                            color: _irrigationRecommendation != null ? Colors.black87 : Colors.red,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
