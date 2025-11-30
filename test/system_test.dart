import 'package:dart_application_1/core/controller.dart';
import 'package:dart_application_1/factories/subsystem_factory.dart';
import 'package:test/test.dart';

void main() {
  test('controller registers and cycles subsystems', () {
    final controller = CityController.instance;
    final f = DefaultSubsystemFactory();

    controller.registerSubsystem(f.createLighting());
    controller.registerSubsystem(f.createTransport());

    // Should not throw
    controller.cycle();

    expect(controller.summary().isNotEmpty, true);
  });
}
