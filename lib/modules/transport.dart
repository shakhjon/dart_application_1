import 'package:dart_application_1/factories/device_factory.dart';

/// BaseSubsystem defines the expected interface for modules.
abstract class BaseSubsystem {
  String get status;
  void perform();
}

class TransportSubsystem implements BaseSubsystem {
  final Device device;
  TransportSubsystem(this.device);

  @override
  String get status => 'OK (device: ${device.id})';

  @override
  void perform() {
    print('[Transport] optimizing routes using ${device.id}');
  }
}
