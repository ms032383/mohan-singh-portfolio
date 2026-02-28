import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class ExperienceView extends StatelessWidget {
  const ExperienceView({super.key});

  static const _timeline = [
    _ExperienceItem(
      year: '2025',
      title: 'AI Intern',
      company: 'GramBasket',
      tech: ['Flutter', 'Python', 'LLMs'],
      status: 'Present',
    ),
    _ExperienceItem(
      year: '2024',
      title: 'Tech Consultant',
      company: 'Independent',
      tech: ['Flutter', 'FastAPI', 'IoT'],
      status: 'Freelance',
    ),
    _ExperienceItem(
      year: '2024',
      title: 'SIH Finalist',
      company: 'National Hackathon',
      tech: ['ML', 'Dart'],
      status: 'Top 10',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(
          child: Text(
            'WORK EXPERIENCE',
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
          child: ListView.builder(
            itemCount: _timeline.length,
            itemBuilder: (context, index) {
              final item = _timeline[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppTheme.electricCyan,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.electricCyan.withValues(alpha: 0.5),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                        if (index < _timeline.length - 1)
                          Container(
                            width: 2,
                            height: 80,
                            color: AppTheme.electricCyan.withValues(alpha: 0.3),
                          ),
                      ],
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: GlassCard(
                        bevel: 12,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item.year,
                                  style: TextStyle(
                                    color: AppTheme.electricCyan.withValues(alpha: 0.9),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.cyberLime.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    item.status,
                                    style: const TextStyle(
                                      color: AppTheme.cyberLime,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              item.company,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: item.tech.map((t) => Chip(
                                backgroundColor: AppTheme.electricCyan.withValues(alpha: 0.15),
                                side: BorderSide(color: AppTheme.electricCyan.withValues(alpha: 0.4)),
                                label: Text(t, style: const TextStyle(color: AppTheme.electricCyan, fontSize: 11)),
                                padding: EdgeInsets.zero,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                visualDensity: VisualDensity.compact,
                              )).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ExperienceItem {
  final String year;
  final String title;
  final String company;
  final List<String> tech;
  final String status;

  const _ExperienceItem({
    required this.year,
    required this.title,
    required this.company,
    required this.tech,
    required this.status,
  });
}
