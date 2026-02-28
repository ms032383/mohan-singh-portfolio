import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_theme.dart';
import '../../core/power_up_data.dart';
import '../../core/providers.dart';
import '../../shared/widgets/glass_card.dart';

class SkillTreeView extends ConsumerStatefulWidget {
  final void Function(String route)? onNavigate;

  const SkillTreeView({super.key, this.onNavigate});

  @override
  ConsumerState<SkillTreeView> createState() => _SkillTreeViewState();
}

class _SkillTreeViewState extends ConsumerState<SkillTreeView>
    with TickerProviderStateMixin {
  late AnimationController _connectionController;
  late AnimationController _borderPulseController;

  @override
  void initState() {
    super.initState();
    _connectionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _borderPulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _connectionController.dispose();
    _borderPulseController.dispose();
    super.dispose();
  }

  void _onCategoryTap(PowerUpCategory category) {
    final current = ref.read(selectedPowerUpProvider);
    final isSame = current == category;
    ref.read(selectedPowerUpProvider.notifier).state = isSame ? null : category;
    if (!isSame) {
      ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.thinking;
      HapticFeedback.mediumImpact();
      _connectionController.forward(from: 0);
    } else {
      ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = ref.watch(selectedPowerUpProvider);
    final data = selected != null ? powerUpDataMap[selected] : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(
          child: Text(
            'TECHNICAL POWER-UPS',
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left: Related Projects
              if (data != null) ...[
                Expanded(
                  flex: 1,
                  child: _RelatedProjectsPanel(
                    projects: data.relatedProjects,
                    onProjectTap: widget.onNavigate,
                  ),
                ),
                const SizedBox(width: 24),
              ],
              // Center: Tech Graph
              Expanded(
                flex: 2,
                child: Center(
                  child: data != null
                      ? _TechGraphView(
                          techStack: data.techStack,
                          categoryLabel: data.label,
                          relatedProjects: data.relatedProjects,
                          connectionProgress: _connectionController,
                          borderPulse: _borderPulseController,
                        )
                      : _buildEmptyState(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Bottom Dock: Category Buttons
        _BottomDock(
          selectedCategory: selected,
          onCategoryTap: _onCategoryTap,
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return GlassCard(
      bevel: 16,
      padding: const EdgeInsets.all(48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.hub_outlined,
            size: 64,
            color: AppTheme.electricCyan.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Select a category to explore tech stack',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 14,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _RelatedProjectsPanel extends StatelessWidget {
  final List<String> projects;
  final void Function(String route)? onProjectTap;

  const _RelatedProjectsPanel({
    required this.projects,
    this.onProjectTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RELATED PROJECTS',
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: projects.length,
            itemBuilder: (context, index) {
              final project = projects[index];
              final route = projectToRouteMap[project] ?? '/ailab';
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onProjectTap != null
                        ? () {
                            HapticFeedback.selectionClick();
                            onProjectTap!(route);
                          }
                        : null,
                    borderRadius: BorderRadius.circular(12),
                    child: GlassCard(
                      bevel: 8,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppTheme.electricCyan.withAlpha(26),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTheme.electricCyan.withAlpha(77),
                              ),
                            ),
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: AppTheme.electricCyan,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              project,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 10,
                            color: AppTheme.electricCyan.withOpacity(0.6),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TechGraphView extends StatelessWidget {
  final List<String> techStack;
  final String categoryLabel;
  final List<String> relatedProjects;
  final AnimationController connectionProgress;
  final AnimationController borderPulse;

  const _TechGraphView({
    required this.techStack,
    required this.categoryLabel,
    required this.relatedProjects,
    required this.connectionProgress,
    required this.borderPulse,
  });

  List<Offset> _computeNodePositions(Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.28;
    final count = techStack.length;
    final positions = <Offset>[];
    for (var i = 0; i < count; i++) {
      final angle = (i / count) * 2 * math.pi - math.pi / 2;
      positions.add(Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      ));
    }
    return positions;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final center = Offset(size.width / 2, size.height / 2);
        final positions = _computeNodePositions(size);

        return SizedBox(
          width: size.width,
          height: size.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Connections (behind nodes)
              AnimatedBuilder(
                animation: connectionProgress,
                builder: (context, child) {
                  return CustomPaint(
                    size: size,
                    painter: TechNodePainter(
                      center: center,
                      nodePositions: positions,
                      progress: Curves.easeOutCubic.transform(
                        connectionProgress.value,
                      ),
                      color: AppTheme.electricCyan,
                    ),
                  );
                },
              ),
              // Center node (category)
              Positioned(
                left: center.dx - 70,
                top: center.dy - 24,
                child: Tooltip(
                  message: 'Category: $categoryLabel',
                  child: _AnimatedNodeCard(
                    label: categoryLabel,
                    borderPulse: borderPulse,
                    isCenter: true,
                  ),
                ),
              ),
              // Tech stack nodes
              for (var i = 0; i < techStack.length; i++)
                Positioned(
                  left: positions[i].dx - 50,
                  top: positions[i].dy - 20,
                  child: Tooltip(
                    message: 'Used in: ${relatedProjects.join(', ')}',
                    child: _AnimatedNodeCard(
                      label: techStack[i],
                      borderPulse: borderPulse,
                      isCenter: false,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _AnimatedNodeCard extends StatelessWidget {
  final String label;
  final AnimationController borderPulse;
  final bool isCenter;

  const _AnimatedNodeCard({
    required this.label,
    required this.borderPulse,
    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: borderPulse,
      builder: (context, child) {
        final glow = 0.3 + 0.2 * math.sin(borderPulse.value * math.pi * 2);
        return Container(
          width: isCenter ? 140 : 100,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.darkBase.withOpacity(0.85),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.electricCyan.withOpacity(0.5 + glow * 0.4),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.electricCyan.withOpacity(0.15),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: isCenter ? FontWeight.bold : FontWeight.w600,
                fontSize: isCenter ? 12 : 11,
                letterSpacing: 0.5,
              ),
            ),
          ),
        );
      },
    );
  }
}

class TechNodePainter extends CustomPainter {
  final Offset center;
  final List<Offset> nodePositions;
  final double progress;
  final Color color;

  TechNodePainter({
    required this.center,
    required this.nodePositions,
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final glowPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    for (final end in nodePositions) {
      final mid = Offset(
        (center.dx + end.dx) / 2,
        (center.dy + end.dy) / 2,
      );
      var perpDx = -(end.dy - center.dy);
      var perpDy = end.dx - center.dx;
      final len = math.sqrt(perpDx * perpDx + perpDy * perpDy);
      if (len > 0) {
        perpDx /= len;
        perpDy /= len;
      }
      final bulge = 30.0;
      final control1 = Offset(
        mid.dx + perpDx * bulge,
        mid.dy + perpDy * bulge,
      );
      final control2 = Offset(
        mid.dx - perpDx * bulge,
        mid.dy - perpDy * bulge,
      );

      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..cubicTo(control1.dx, control1.dy, control2.dx, control2.dy, end.dx, end.dy);

      final metrics = path.computeMetrics();
      for (final metric in metrics) {
        final segmentLength = metric.length * progress;
        if (segmentLength > 0) {
          final segmentPath = metric.extractPath(0.0, segmentLength);
          canvas.drawPath(segmentPath, strokePaint);
          canvas.drawPath(segmentPath, glowPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant TechNodePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.center != center ||
      oldDelegate.nodePositions != nodePositions;
}

class _BottomDock extends StatelessWidget {
  final PowerUpCategory? selectedCategory;
  final void Function(PowerUpCategory) onCategoryTap;

  const _BottomDock({
    required this.selectedCategory,
    required this.onCategoryTap,
  });

  static const _categories = [
    (PowerUpCategory.mobile, 'Mobile App', Icons.smartphone),
    (PowerUpCategory.website, 'Website', Icons.language),
    (PowerUpCategory.webapp, 'Webapp', Icons.web),
    (PowerUpCategory.aiModel, 'AI Model', Icons.psychology),
    (PowerUpCategory.ml, 'ML', Icons.trending_up),
    (PowerUpCategory.deepLearning, 'Deep Learning', Icons.memory),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: _categories.map((e) {
          final (cat, label, icon) = e;
          final isSelected = selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: _HoverScale(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onCategoryTap(cat),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.electricCyan.withAlpha(51)
                        : Colors.white.withAlpha(13),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.electricCyan
                          : Colors.white.withOpacity(0.2),
                      width: isSelected ? 2 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppTheme.electricCyan.withAlpha(51),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon,
                        size: 18,
                        color: isSelected ? AppTheme.electricCyan : Colors.white70,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        label,
                        style: TextStyle(
                          color: isSelected ? AppTheme.electricCyan : Colors.white70,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
        }).toList(),
      ),
    );
  }
}

class _HoverScale extends StatefulWidget {
  final Widget child;

  const _HoverScale({required this.child});

  @override
  State<_HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<_HoverScale> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover ? 1.05 : 1,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
