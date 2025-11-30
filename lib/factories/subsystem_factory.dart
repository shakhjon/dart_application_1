import 'package:dart_application_1/factories/device_factory.dart';
import 'package:dart_application_1/modules/transport.dart';
import 'package:dart_application_1/modules/lighting.dart';
import 'package:dart_application_1/modules/security.dart';
import 'package:dart_application_1/modules/energy.dart';
import 'package:dart_application_1/proxy/subsystem_proxy.dart';

/// Abstract Factory: Subsystem factory that creates families of related subsystem proxies.
abstract class SubsystemFactory {
  SubsystemProxy createLighting();
  SubsystemProxy createTransport();
  SubsystemProxy createSecurity();
  SubsystemProxy createEnergy();
}

/// Concrete factory.
class DefaultSubsystemFactory implements SubsystemFactory {
  final DeviceFactory _deviceFactory = SimpleDeviceFactory(); // Factory Method

  @override
  SubsystemProxy createLighting() {
    final lighting = LightingSubsystem(_deviceFactory.create('LightSensor'));
    return SubsystemProxy(lighting, 'Lighting');
  }

  @override
  SubsystemProxy createTransport() {
    final transport = TransportSubsystem(
      _deviceFactory.create('TrafficCamera'),
    );
    return SubsystemProxy(transport, 'Transport');
  }

  @override
  SubsystemProxy createSecurity() {
    final security = SecuritySubsystem(_deviceFactory.create('DoorSensor'));
    return SubsystemProxy(security, 'Security');
  }

  @override
  SubsystemProxy createEnergy() {
    final energy = EnergySubsystem(_deviceFactory.create('SmartMeter'));
    return SubsystemProxy(energy, 'Energy');
  }
}
