import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:enocku_medication_reminder/src/features/medications/presentation/medication_list_screen.dart';
import 'package:enocku_medication_reminder/src/features/medications/presentation/add_medication_screen.dart';
import 'package:enocku_medication_reminder/src/features/medications/presentation/edit_medication_screen.dart';
import 'package:enocku_medication_reminder/src/features/medications/presentation/medication_detail_screen.dart';

class EnockuMedicationReminderApp extends ConsumerWidget {
  const EnockuMedicationReminderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'medications',
          builder: (context, state) => const MedicationListScreen(),
        ),
        GoRoute(
          path: '/add',
          name: 'add-medication',
          builder: (context, state) => const AddMedicationScreen(),
        ),
        GoRoute(
          path: '/edit/:id',
          name: 'edit-medication',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return EditMedicationScreen(medicationId: id);
          },
        ),
        GoRoute(
          path: '/detail/:id',
          name: 'medication-detail',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return MedicationDetailScreen(medicationId: id);
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Enocku Medication Reminder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      routerConfig: router,
    );
  }
}
