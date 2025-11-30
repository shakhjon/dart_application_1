import 'package:dart_application_1/proxy/subsystem_proxy.dart';

/// CityController : Singleton + Facade
/// - Singleton: only one CityController instance is used globally.
/// - Facade: centralizes operations across many subsystems (lighting, transport, security, energy).
class CityController {
  CityController._internal();

  static final CityController _instance = CityController._internal();

  static CityController get instance => _instance;

  final List<SubsystemProxy> _subsystems = [];

  void registerSubsystem(SubsystemProxy proxy) {
    _subsystems.add(proxy);
  }

  void cycle() {
    print('--- System cycle start ---');
    for (final s in _subsystems) {
      s.perform();
    }
    print('--- System cycle end ---');
  }

  void status() {
    print('Subsystem statuses:');
    for (final s in _subsystems) {
      print('- ${s.name}: ${s.status}');
    }
  }

  String summary() {
    final buf = StringBuffer();
    for (final s in _subsystems) {
      buf.writeln('${s.name}: ${s.status}');
    }
    return buf.toString();
  }
}
