import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class FloatingSidebar extends StatelessWidget {
  final String currentPath;
  final Function(String) onNavigate;
  final Function(bool)? onHover;

  const FloatingSidebar({
    super.key,
    required this.currentPath,
    required this.onNavigate,
    this.onHover,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHover?.call(true),
      onExit: (_) => onHover?.call(false),
      child: GlassCard(
        width: 64,
        bevel: 16,
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSidebarIcon(context, Icons.home, 'Home', '/', currentPath == '/'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.biotech, 'AI Lab', '/ailab', currentPath == '/ailab'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.psychology, 'Power-Ups', '/skills', currentPath == '/skills'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.terminal, 'Terminal', '/terminal', currentPath == '/terminal'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.work_history, 'Experience', '/experience', currentPath == '/experience'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.card_membership, 'Certificates', '/certificates', currentPath == '/certificates'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.rocket_launch, 'Startups', '/startups', currentPath == '/startups'),
            const SizedBox(height: 16),
            _buildSidebarIcon(context, Icons.article, 'Blog', '/blog', currentPath == '/blog'),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebarIcon(BuildContext context, IconData icon, String label, String route, bool isActive) {
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: () => onNavigate(route),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.electricCyan.withAlpha(51) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive ? [
              BoxShadow(
                color: AppTheme.electricCyan.withAlpha(51),
                blurRadius: 8,
                spreadRadius: 1,
              )
            ] : null,
          ),
          child: Icon(
            icon,
            color: isActive ? AppTheme.electricCyan : Colors.white70,
            size: 24,
          ),
        ),
      ),
    );
  }
}
