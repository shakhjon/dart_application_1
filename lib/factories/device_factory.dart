// ignore: unused_import
import 'package:dart_application_1/adapters/weather_adapter.dart';
// ignore: unused_import
import 'package:dart_application_1/modules/transport.dart';

/// Factory Method: creates devices or sensors by type name.
abstract class DeviceFactory {
  Device create(String type);
}

class SimpleDeviceFactory implements DeviceFactory {
  @override
  Device create(String type) {
    switch (type) {
      case 'LightSensor':
        return Sensor('LightSensor');
      case 'TrafficCamera':
        return Sensor('TrafficCamera');
      case 'DoorSensor':
        return Sensor('DoorSensor');
      case 'SmartMeter':
        return Sensor('SmartMeter');
      case 'Weather':
      default:
        return Sensor('Generic');
    }
  }
}

abstract class Device {
  String get id;
}

class Sensor implements Device {
  @override
  final String id;
  Sensor(this.id);
}
