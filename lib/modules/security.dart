import 'package:dart_application_1/factories/device_factory.dart';
import 'package:dart_application_1/modules/transport.dart';

class SecuritySubsystem implements BaseSubsystem {
  final Device device;
  SecuritySubsystem(this.device);

  @override
  String get status => 'Secure (sensor: ${device.id})';

  @override
  void perform() {
    print('[Security] scanning perimeter with ${device.id}');
  }
}
