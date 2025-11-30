import 'package:dart_application_1/factories/device_factory.dart';
import 'package:dart_application_1/modules/transport.dart';

class EnergySubsystem implements BaseSubsystem {
  final Device device;
  EnergySubsystem(this.device);

  @override
  String get status => 'Energy OK (meter: ${device.id})';

  @override
  void perform() {
    print('[Energy] balancing load using ${device.id}');
  }
}
