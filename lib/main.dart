import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Import generated options
import 'weather_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Use the generated options for platform-specific initialization
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({Key? key}) : super(key: key);

  @override
  _WeatherHomePageState createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _cityController = TextEditingController();
  WeatherForecast? _weatherForecast;
  bool _isLoading = false;
  String? _errorMessage;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadLastCity();
  }

  Future<void> _loadLastCity() async {
    try {
      final snapshot =
          await _firestore.collection('searches').orderBy('timestamp', descending: true).limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        final lastCity = snapshot.docs.first.data()['city'];
        if (lastCity != null) {
          _cityController.text = lastCity;
          _fetchWeather();
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error loading last city: $e';
      });
    }
  }

  Future<void> _fetchWeather() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final cityName = _cityController.text;
    if (cityName.isEmpty) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Please enter a city name';
      });
      return;
    }

    final apiKey = '5aa6c40803fbb300fe98c6728bdafce7';
    final url =
        'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=imperial&cnt=8&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _weatherForecast = WeatherForecast.fromJson(data);
          _isLoading = false;
        });
        await _saveSearch(cityName);
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Error fetching weather: ${response.reasonPhrase}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Error fetching weather: $e';
      });
    }
  }

  Future<void> _saveSearch(String city) async {
    try {
      await _firestore.collection('searches').add({
        'city': city,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      // Handle error saving search
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Forecast'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Enter City',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _fetchWeather,
              child: const Text('Get Weather'),
            ),
            if (_isLoading)
              const CircularProgressIndicator()
            else if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              )
            else if (_weatherForecast != null)
              Expanded(
                child: ListView.builder(
                  itemCount: _weatherForecast!.list.length,
                  itemBuilder: (context, index) {
                    final forecast = _weatherForecast!.list[index];
                    return Card(
                      child: ListTile(
                        leading: Image.network(
                          'https://openweathermap.org/img/wn/${forecast.weather[0].icon}.png',
                        ),
                        title: Text(forecast.dtTxt),
                        subtitle: Text(
                            '${forecast.main.temp.toStringAsFixed(1)}°F, ${forecast.weather[0].description}'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
