import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class AILabView extends StatelessWidget {
  final Function(String)? onProjectSelected;
  const AILabView({super.key, this.onProjectSelected});

  Future<void> _launchUrl(String urlString) async {
    final uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('AI LAB', style: TextStyle(color: AppTheme.electricCyan, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
        const SizedBox(height: 24),
        Expanded(
          child: GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 3 : 2,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            children: [
              _buildProjectCard(
                index: 1,
                title: 'DateShield',
                tech: 'Flutter / Python Flask / OCR',
                desc: 'AI-powered safety tool to identify toxic behavior and red flags in dating apps.',
                icon: Icons.health_and_safety,
                onTap: () => _launchUrl('https://dateshield-frontend.vercel.app/'),
              ),
              _buildProjectCard(
                index: 2,
                title: 'MacOS Portfolio',
                tech: 'Next.js 16 / Supabase',
                desc: 'A modern, interactive portfolio website designed to mimic a desktop OS environment.',
                icon: Icons.desktop_mac,
                onTap: () => _launchUrl('https://portfolio-rho-liard-92.vercel.app/'),
              ),
              _buildProjectCard(
                index: 3,
                title: 'AuditTrace AI',
                tech: 'FastAPI / LangChain',
                desc: 'Orchestration layer for traceable LLM decision making and audit logs.',
                icon: Icons.history_edu,
                onTap: () => onProjectSelected?.call('auditflow'),
              ),
              _buildProjectCard(
                index: 4,
                title: 'CoalSafe IoT',
                tech: 'Kotlin / MQTT',
                desc: 'Real-time telemetry and safety monitoring for industrial mining.',
                icon: Icons.security,
                onTap: () => _launchUrl('https://github.com/ms032383/coalsafe'),
              ),
              _buildProjectCard(
                index: 5,
                title: 'MNIST Digit AI',
                tech: 'TensorFlow / Flask',
                desc: 'CNN model to recognize handwritten digits deployed as a web application.',
                icon: Icons.draw,
                onTap: () => _launchUrl('https://github.com/ms032383/Handwritten-Digit-Recognition-MNIST-Dataset'),
              ),
              _buildProjectCard(
                index: 6,
                title: 'Anime Calculator',
                tech: 'Flutter',
                desc: 'A vibrant, anime-inspired calculator with smooth bouncy animations.',
                icon: Icons.calculate,
                onTap: () => _launchUrl('https://vercel.com/ms032383s-projects/calculator/EgCGNMP1HeuWi99x1Fx1WtxtEfhL'),
              ),
              _buildProjectCard(
                index: 7,
                title: 'Todo List',
                tech: 'Web Application',
                desc: 'A fast, interactive todo list application.',
                icon: Icons.checklist,
                onTap: () => _launchUrl('https://todo-list-kappa-liard.vercel.app/'),
              ),
              _buildProjectCard(
                index: 8,
                title: 'GraphPath Visualizer',
                tech: 'Flutter / D3.js',
                desc: 'High-performance visualization for complex RAG graph structures.',
                icon: Icons.hub,
                onTap: () => _launchUrl('https://graph-pathfinder.vercel.app/'),
              ),
              _buildProjectCard(
                index: 9,
                title: 'ZA EYN Studio',
                tech: 'Unreal / Flutter',
                desc: 'The next-gen creative engine for interactive storytelling.',
                icon: Icons.movie_filter,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard({
    required int index,
    required String title,
    required String tech,
    required String desc,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: Text(
              'PROJECT ${index.toString().padLeft(2, '0')}',
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: AppTheme.electricCyan, size: 40),
                const SizedBox(height: 16),
                Text(title, style: AppTheme.darkTheme.textTheme.headlineMedium),
                Text(tech, style: const TextStyle(color: AppTheme.cyberLime, fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text(desc, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 24),
                if (onTap != null)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: const BeveledRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('START EXPLORATION', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
