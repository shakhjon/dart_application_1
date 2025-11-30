import 'package:dart_application_1/factories/device_factory.dart';
import 'package:dart_application_1/modules/transport.dart';

class LightingSubsystem implements BaseSubsystem {
  final Device device;
  LightingSubsystem(this.device);

  @override
  String get status => 'Lights nominal (sensor: ${device.id})';

  @override
  void perform() {
    print('[Lighting] adjusting brightness using ${device.id}');
  }
}
