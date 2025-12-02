class WeatherForecast {
  final City city;
  final List<Forecast> list;

  WeatherForecast({required this.city, required this.list});

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    return WeatherForecast(
      city: City.fromJson(json['city']),
      list: (json['list'] as List)
          .map((item) => Forecast.fromJson(item))
          .toList(),
    );
  }
}

class City {
  final String name;
  final String country;

  City({required this.name, required this.country});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: json['name'],
      country: json['country'],
    );
  }
}

class Forecast {
  final int dt;
  final String dtTxt;
  final Main main;
  final List<Weather> weather;
  final Wind wind;

  Forecast(
      {required this.dt,
      required this.dtTxt,
      required this.main,
      required this.weather,
      required this.wind});

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      dt: json['dt'],
      dtTxt: json['dt_txt'],
      main: Main.fromJson(json['main']),
      weather:
          (json['weather'] as List).map((i) => Weather.fromJson(i)).toList(),
      wind: Wind.fromJson(json['wind']),
    );
  }
}

class Main {
  final double temp;
  final double feelsLike;
  final int humidity;

  Main({required this.temp, required this.feelsLike, required this.humidity});

  factory Main.fromJson(Map<String, dynamic> json) {
    return Main(
      temp: json['temp'].toDouble(),
      feelsLike: json['feels_like'].toDouble(),
      humidity: json['humidity'],
    );
  }
}

class Weather {
  final String main;
  final String description;
  final String icon;

  Weather({required this.main, required this.description, required this.icon});

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}

class Wind {
  final double speed;

  Wind({required this.speed});

  factory Wind.fromJson(Map<String, dynamic> json) {
    return Wind(
      speed: json['speed'].toDouble(),
    );
  }
}
