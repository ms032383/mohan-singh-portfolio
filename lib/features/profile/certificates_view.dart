import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class CertificatesView extends StatelessWidget {
  const CertificatesView({super.key});

  static const _certificates = [
    _CertItem('SIH 2024', 'National Top 10 Finalist', Icons.emoji_events),
    _CertItem('GSoC 2025', 'API Dash Contributor', Icons.code),
    _CertItem('AI Architect', 'GenAI / LLM Specialist', Icons.psychology),
    _CertItem('10+ Deployments', 'Production Experience', Icons.rocket_launch),
    _CertItem('Dart Top 1%', 'Proficiency Badge', Icons.star),
    _CertItem('IoT Architecture', 'MQTT / Real-time Systems', Icons.devices),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(
          child: Text(
            'CERTIFICATES & ACHIEVEMENTS',
            style: TextStyle(
              color: AppTheme.electricCyan,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 900 ? 3 : 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.2,
            children: _certificates.map((c) => _buildCertCard(c)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildCertCard(_CertItem cert) {
    return GlassCard(
      bevel: 12,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.electricCyan.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.electricCyan.withValues(alpha: 0.5)),
            ),
            child: Icon(cert.icon, color: AppTheme.electricCyan, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            cert.title,
            style: const TextStyle(
              color: AppTheme.electricCyan,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            cert.subtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CertItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const _CertItem(this.title, this.subtitle, this.icon);
}
