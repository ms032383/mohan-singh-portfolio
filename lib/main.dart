import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_theme.dart';
import 'features/dashboard/dashboard_view.dart';
import 'features/terminal/reasoning_terminal.dart';
import 'features/projects/audit_trace_visualizer.dart';
import 'features/projects/ai_lab_view.dart';
import 'features/startup/startup_tracker_view.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PortfolioApp(),
    ),
  );
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mohan Singh | AI Architect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardView(),
        '/terminal': (context) => const ReasoningTerminal(),
        '/visualizer': (context) => const AuditTraceVisualizer(),
        '/ailab': (context) => const AILabView(),
        '/startups': (context) => const StartupTrackerView(),
      },
    );
  }
}
