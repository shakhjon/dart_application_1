import 'package:dart_application_1/factories/device_factory.dart';

class ExternalWeatherService {
  // Simulated external service method
  String fetch() => 'Sunny, 25°C';
}

class WeatherAdapter implements Device {
  final ExternalWeatherService _svc = ExternalWeatherService();

  @override
  String get id => 'WeatherAdapter:${_svc.fetch()}';
}
