import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../core/app_theme.dart';

class MiniTerminalCard extends StatelessWidget {
  const MiniTerminalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.terminal, color: AppTheme.electricCyan, size: 16),
              const SizedBox(width: 8),
              Text('REASONING LOG', style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(color: AppTheme.electricCyan, letterSpacing: 1)),
            ],
          ),
          const Divider(color: Colors.white10),
          Expanded(
            child: ListView(
              children: const [
                _LogText('> System initialized: Monk Coder Core'),
                _LogText('> SIH 2024: National Top 10 Finalist'),
                _LogText('> GSoC 2026: API Dash contributor'),
                _LogText('> Build in Public: 12 Startups Active'),
                _LogText('> AI Architect: Mohan Singh Online'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LogText extends StatelessWidget {
  final String text;
  const _LogText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Courier',
          fontSize: 12,
          color: AppTheme.cyberLime,
        ),
      ),
    );
  }
}

class ContactsCard extends StatelessWidget {
  const ContactsCard({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('IDENTITY', style: AppTheme.darkTheme.textTheme.displaySmall?.copyWith(fontSize: 20)),
          const SizedBox(height: 8),
          const Text('Android Developer Intern @ GramBasket', style: TextStyle(color: AppTheme.electricCyan, fontSize: 12, fontWeight: FontWeight.bold)),
          const Spacer(),
          // Resume CTA
          SizedBox(
            height: 40,
            child: ElevatedButton.icon(
              onPressed: () => _launchUrl('https://drive.google.com/file/d/1aUJcJaCA0EJcxKeOI8UADzTx8sEhbZ-m/view?usp=sharing'),
              icon: const Icon(Icons.download, size: 16),
              label: const Text('DOWNLOAD CV'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.electricCyan,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ContactItem(Icons.link, 'LinkedIn', 'linkedin.com/in/mohansingh007', () => _launchUrl('https://www.linkedin.com/in/mohansingh007/')),
          const SizedBox(height: 12),
          _ContactItem(Icons.code, 'GitHub', 'github.com/ms032383', () => _launchUrl('https://github.com/ms032383')),
          const SizedBox(height: 12),
          _ContactItem(Icons.mail_outline, 'Business', 'ms032383@gmail.com', () => _launchUrl('mailto:ms032383@gmail.com')),
        ],
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _ContactItem(this.icon, this.label, this.value, [this.onTap]);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.cyberLime, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
                  Text(value, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.open_in_new, size: 14, color: AppTheme.electricCyan.withOpacity(0.8)),
          ],
        ),
      ),
    );
  }
}
