import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_theme.dart';
import '../../core/providers.dart';
import '../../shared/widgets/glass_card.dart';
import '../projects/ai_lab_view.dart';
import '../terminal/reasoning_terminal.dart';
import '../startup/startup_tracker_view.dart';
import '../projects/audit_trace_visualizer.dart';
import '../profile/skill_tree_view.dart';
import '../profile/experience_view.dart';
import '../profile/certificates_view.dart';
import '../blog/views/blog_view.dart';
import 'floating_sidebar.dart';
import 'interactive_character.dart';
import 'widgets/dashboard_widgets.dart';
import 'widgets/holographic_display.dart';

class DashboardView extends ConsumerStatefulWidget {
  const DashboardView({super.key});

  @override
  ConsumerState<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends ConsumerState<DashboardView> {
  Offset _mousePosition = Offset.zero;
  bool _isPointing = false;
  String _currentPath = '/';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(currentPathProvider.notifier).state = _currentPath;
    });
  }

  void _onNavigate(String route) {
    if (_currentPath == '/skills' && route != '/skills') {
      ref.read(selectedPowerUpProvider.notifier).state = null;
      ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
    }
    setState(() => _currentPath = route);
    ref.read(currentPathProvider.notifier).state = route;
  }

  Widget _buildMainContent() {
    switch (_currentPath) {
      case '/ailab':
        return AILabView(
          onProjectSelected: (projectId) {
            if (projectId == 'auditflow') {
              setState(() {
                _currentPath = '/visualizer';
              });
            }
          },
        );
      case '/visualizer':
        return AuditTraceVisualizer(
          onBack: () {
            setState(() {
              _currentPath = '/ailab';
            });
          },
        );
      case '/skills':
        return SkillTreeView(onNavigate: _onNavigate);
      case '/experience':
        return const ExperienceView();
      case '/certificates':
        return const CertificatesView();
      case '/terminal':
        return const ReasoningTerminal();
      case '/startups':
        return const StartupTrackerView();
      case '/blog':
        return const BlogView();
      default:
        return Column(
          children: [
            // AGENT HUD in Main Content
            GlassCard(
              bevel: 8,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ZA EYN // AGENT_HUD',
                      style: AppTheme.darkTheme.textTheme.displaySmall?.copyWith(
                          color: AppTheme.electricCyan,
                          fontSize: 10,
                          letterSpacing: 4)),
                  const SizedBox(height: 12),
                  Text('MOHAN SINGH',
                      style: AppTheme.darkTheme.textTheme.displayMedium
                          ?.copyWith(fontSize: 24, letterSpacing: 2)),
                  const Text('AI ARCHITECT',
                      style: TextStyle(
                          color: AppTheme.cyberLime,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: _buildHUDStat('FLUTTER', 0.9, AppTheme.electricCyan)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildHUDStat('PYTHON', 0.85, Colors.orangeAccent)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildHUDStat('GEN_AI', 0.8, AppTheme.cyberLime)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Holographic Core in Main Content
            const Expanded(
              child: HolographicDisplay(),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<NavigationRequest?>(navigationRequestProvider, (prev, next) {
      if (next != null && mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _onNavigate(next.route);
          if (next.powerUpCategory != null) {
            ref.read(selectedPowerUpProvider.notifier).state = next.powerUpCategory;
            ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.thinking;
          }
          ref.read(navigationRequestProvider.notifier).state = null;
        });
      }
    });

    return Scaffold(
      body: MouseRegion(
        onHover: (event) {
          setState(() {
            _mousePosition = event.localPosition;
          });
        },
        child: Stack(
          children: [
            // Fixed Background Art
            Positioned.fill(
              child: Image.asset(
                'assets/images/anime_fixed_background.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: AppTheme.darkBase),
              ),
            ),
            
            // Main Content Layout
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Stack(
                children: [

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1st CONTAINER: Left Navbar
                      FloatingSidebar(
                        currentPath: _currentPath == '/visualizer' ? '/ailab' : _currentPath,
                        onNavigate: _onNavigate,
                        onHover: (hovering) {
                          setState(() {
                            _isPointing = hovering;
                          });
                        },
                      ),
                      
                      const SizedBox(width: 32),

                      // 2nd CONTAINER: Main Content
                      Expanded(
                        flex: 3,
                        child: GlassCard(
                          padding: const EdgeInsets.all(32),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 450),
                              switchInCurve: Curves.easeOutCubic,
                              switchOutCurve: Curves.easeInCubic,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0.02, 0),
                                      end: Offset.zero,
                                    ).animate(CurvedAnimation(
                                      parent: animation,
                                      curve: Curves.easeOutCubic,
                                    )),
                                    child: child,
                                  ),
                                );
                              },
                              child: Container(
                                key: ValueKey(_currentPath),
                                alignment: Alignment.topLeft,
                                child: _buildMainContent(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 32),

                      // RIGHT COLUMN (CONTAINERS 3 & 4)
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            // 3rd CONTAINER: Interactive Agent HUD
                            Expanded(
                              flex: 3,
                              child: GlassCard(
                                padding: EdgeInsets.zero,
                                child: Stack(
                                  children: [
                                    Builder(
                                      builder: (context) {
                                        final powerUpSelected = ref.watch(selectedPowerUpProvider) != null;
                                        final pointingAtGraph = _currentPath == '/skills' && powerUpSelected;
                                        return InteractiveCharacter(
                                          mousePosition: _mousePosition,
                                          isPointing: _isPointing || pointingAtGraph,
                                          currentPath: _currentPath,
                                        );
                                      },
                                    ),
                                    
                                    // Header Label
                                    Positioned(
                                      top: 16,
                                      left: 16,
                                      child: Row(
                                        children: [
                                          const Icon(Icons.psychology_outlined,
                                              color: AppTheme.electricCyan, size: 16),
                                          const SizedBox(width: 8),
                                          Text('NEURAL AGENT V2',
                                              style: AppTheme.darkTheme.textTheme.bodySmall
                                                  ?.copyWith(
                                                      color: AppTheme.electricCyan,
                                                      letterSpacing: 1,
                                                      fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ),

                                    // HUD Quick Action Buttons
                                    Positioned(
                                      bottom: 20,
                                      left: 0,
                                      right: 0,
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 16),
                                          child: Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            alignment: WrapAlignment.center,
                                            children: [
                                                  _buildHUDButton('PROJECTS', '/ailab'),
                                              _buildHUDButton('SKILLS', '/skills'),
                                                  _buildHUDButton('EXPERIENCE', '/experience'),
                                                  _buildHUDButton('CERTIFICATES', '/certificates'),
                                                  _buildHUDButton('BLOG', '/blog'),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            // 4th CONTAINER: Contacts
                            const Expanded(
                              flex: 2,
                              child: ContactsCard(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHUDButton(String label, String route) {
    return InkWell(
      onTap: () {
        ref.read(terminalCommandProvider.notifier).state = 'show ${label.toLowerCase()}';
        _onNavigate(route);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppTheme.electricCyan.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppTheme.electricCyan.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: AppTheme.electricCyan,
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildHUDStat(String label, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1)),
            Text('${(value * 100).toInt()}%', style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: value,
            backgroundColor: Colors.white12,
            color: color,
            minHeight: 2,
          ),
        ),
      ],
    );
  }
}
