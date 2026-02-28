import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class StartupTrackerView extends StatelessWidget {
  const StartupTrackerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ZA EYN: 12 STARTUPS MISSION', style: TextStyle(color: AppTheme.electricCyan, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
        const SizedBox(height: 24),
        _buildOverallProgress(),
        const SizedBox(height: 32),
        Expanded(
          child: ListView(
            children: [
              _buildStartupItem(1, 'AuditTrace AI', 'Live (Production)', AppTheme.cyberLime),
              _buildStartupItem(2, 'GramBasket Logistics', 'Iterating (Beta)', Colors.orangeAccent),
              _buildStartupItem(3, 'Sentiment Heatmap UI', 'In Progress', AppTheme.electricCyan),
              _buildStartupItem(4, 'Next Venture...', 'Queueing', Colors.white24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOverallProgress() {
    return GlassCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Mission Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('3 / 12', style: TextStyle(color: AppTheme.electricCyan, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 3 / 12,
            backgroundColor: Colors.white12,
            color: AppTheme.electricCyan,
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }

  Widget _buildStartupItem(int index, String name, String status, Color statusColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: GlassCard(
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppTheme.electricCyan.withAlpha(26), // ~0.1
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.electricCyan.withAlpha(77)), // ~0.3
              ),
              child: Text('$index', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(status, style: TextStyle(color: statusColor, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white24),
          ],
        ),
      ),
    );
  }
}
