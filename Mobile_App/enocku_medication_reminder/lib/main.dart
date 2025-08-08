import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:enocku_medication_reminder/src/app.dart';

void main() {
  runApp(
    const ProviderScope(
      child: EnockuMedicationReminderApp(),
    ),
  );
}
