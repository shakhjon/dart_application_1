import 'dart:io';

import 'package:dart_application_1/builders/report_builder.dart';
import 'package:dart_application_1/core/controller.dart';
import 'package:dart_application_1/factories/subsystem_factory.dart';

// Simple console entry point
void main(List<String> args) async {
  print('SmartCity System (Dart)');

  final controller = CityController.instance; // Singleton + Facade

  // Build factories (Abstract Factory)
  final factory = DefaultSubsystemFactory();

  controller.registerSubsystem(factory.createLighting());
  controller.registerSubsystem(factory.createTransport());
  controller.registerSubsystem(factory.createSecurity());
  controller.registerSubsystem(factory.createEnergy());

  while (true) {
    print('\nCommands: status | run | report | exit');
    stdout.write('> ');
    final line = stdin.readLineSync()?.trim() ?? '';
    if (line == 'exit') break;
    if (line == 'status') {
      controller.status();
    } else if (line == 'run') {
      controller.cycle();
    } else if (line == 'report') {
      final builder = ReportBuilder();
      final report =
          builder
              .title('Daily SmartCity Report')
              .addSection(controller.summary())
              .build();
      print(report);
    } else {
      print('Unknown command');
    }
  }

  print('Shutting down...');
}
