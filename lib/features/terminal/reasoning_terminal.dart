import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_theme.dart';
import '../../core/providers.dart';
import '../../shared/widgets/glass_card.dart';

class ReasoningTerminal extends ConsumerStatefulWidget {
  const ReasoningTerminal({super.key});

  @override
  ConsumerState<ReasoningTerminal> createState() => _ReasoningTerminalState();
}

class _ReasoningTerminalState extends ConsumerState<ReasoningTerminal> {
  final List<Widget> _logs = [
    const Text('> Initializing ReAct Agent...', style: TextStyle(color: Colors.white, fontFamily: 'Courier', fontSize: 13)),
    const Text('> [SYSTEM]: Interactive Shell V2.0 Online.', style: TextStyle(color: AppTheme.cyberLime, fontFamily: 'Courier', fontSize: 13)),
  ];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Listen for external commands (from HUD buttons)
    Future.microtask(() {
      ref.listenManual(terminalCommandProvider, (previous, next) {
        if (next != null) {
          _inputController.text = next;
          _handleCommand(next);
          ref.read(terminalCommandProvider.notifier).state = null;
        }
      });
    });
  }

  void _handleCommand(String input) {
    if (input.isEmpty) return;
    
    setState(() {
      _logs.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Text('>> $input', style: const TextStyle(color: AppTheme.electricCyan, fontWeight: FontWeight.bold, fontFamily: 'Courier')),
        ),
      );
    });

    _inputController.clear();
    _scrollToBottom();
    
    // Trigger Character Thinking
    ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.thinking;

    // Simulate Agent Reasoning/Talking
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      
      final cmd = input.toLowerCase();
      
      if (cmd.contains('project')) {
        ref.read(navigationRequestProvider.notifier).state = const NavigationRequest(route: '/ailab');
        _addLog('> [INFO]: Opening AI Lab...', color: Colors.blueAccent);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          _addFormattedBlock('PROJECTS', [
            '• AuditFlow: IoT Traceability Visualizer',
            '• GramBasket: Agri-Commerce Platform',
            '• NeuralNode: 2D Agent Simulation',
          ]);
          ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.talking;
        });
      } else if (cmd.contains('skill') || cmd.contains('mobile') || cmd.contains('website') ||
          cmd.contains('webapp') || cmd.contains('ai model') || cmd.contains('ml') ||
          cmd.contains('deep learning')) {
        PowerUpCategory? cat;
        if (cmd.contains('mobile')) {
          cat = PowerUpCategory.mobile;
        } else if (cmd.contains('website')) {
          cat = PowerUpCategory.website;
        } else if (cmd.contains('webapp')) {
          cat = PowerUpCategory.webapp;
        } else if (cmd.contains('ai model')) {
          cat = PowerUpCategory.aiModel;
        } else if (cmd.contains('ml') && !cmd.contains('email')) {
          cat = PowerUpCategory.ml;
        } else if (cmd.contains('deep')) {
          cat = PowerUpCategory.deepLearning;
        }
        ref.read(navigationRequestProvider.notifier).state = NavigationRequest(route: '/skills', powerUpCategory: cat);
        _addLog('> [INFO]: Opening Power-Ups...', color: Colors.orangeAccent);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          _addFormattedBlock('CORE SKILLS', [
            '• Flutter / Dart (Expert)',
            '• Python / LLMs (ReAct, RAG)',
            '• Three.js / WebGL',
            '• IoT Architecture',
          ]);
          ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.talking;
        });
      } else if (cmd.contains('education')) {
        _addLog('> [INFO]: Fetching Academic Credentials...', color: Colors.purpleAccent);
         Future.delayed(const Duration(seconds: 1), () {
            _addFormattedBlock('EDUCATION', [
              '• B.Tech in Computer Science',
              '• Certified AI Architect',
            ]);
            ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.talking;
         });
      } else if (cmd.contains('work') || cmd.contains('experience')) {
        ref.read(navigationRequestProvider.notifier).state = const NavigationRequest(route: '/experience');
        _addLog('> [INFO]: Loading Career History...', color: Colors.greenAccent);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          _addFormattedBlock('EXPERIENCE', [
            '• AI Intern @ GramBasket (Present)',
            '• Independent Tech Consultant',
          ]);
          ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.talking;
        });
      } else if (cmd.contains('achievement') || cmd.contains('certificate')) {
        ref.read(navigationRequestProvider.notifier).state = const NavigationRequest(route: '/certificates');
        _addLog('> [INFO]: Listing Accolades...', color: Colors.yellowAccent);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          _addFormattedBlock('ACHIEVEMENTS', [
            '• Global Hackathon Finalist',
            '• 10+ Production Deployments',
            '• Top 1% in Dart Proficiency',
          ]);
          ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.talking;
        });
      } else {
        _addLog('> [SYSTEM]: Command not recognized. Try "projects", "skills", or "work".', color: Colors.redAccent);
        ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
      }
      
      _scrollToBottom();
    });
  }

  void _addLog(String text, {Color color = Colors.white}) {
    if (!mounted) return;
    setState(() {
      _logs.add(Text(text, style: TextStyle(color: color, fontFamily: 'Courier', fontSize: 13)));
    });
    _scrollToBottom();
  }

  void _addFormattedBlock(String title, List<String> items) {
    if (!mounted) return;
    setState(() {
      _logs.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('--- $title ---', style: const TextStyle(color: AppTheme.cyberLime, fontWeight: FontWeight.bold, fontSize: 12)),
              ...items.map((item) => Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(item, style: const TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'Courier')),
              )),
              const Text('-----------------', style: TextStyle(color: Colors.white24, fontSize: 10)),
            ],
          ),
        ),
      );
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('NEURAL SHELL', style: TextStyle(color: AppTheme.electricCyan, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
        const SizedBox(height: 24),
        Expanded(
          child: GlassCard(
            color: Colors.black54,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _circle(Colors.red),
                    const SizedBox(width: 8),
                    _circle(Colors.orange),
                    const SizedBox(width: 8),
                    _circle(Colors.green),
                    const Spacer(),
                    const Text('interactive_agent_sh_v2', style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
                const Divider(color: Colors.white12, height: 32),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: _logs.length,
                    itemBuilder: (context, index) {
                      return _logs[index];
                    },
                  ),
                ),
                const Divider(color: Colors.white12, height: 1),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      const Text('>> ', style: TextStyle(color: AppTheme.electricCyan, fontWeight: FontWeight.bold)),
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          focusNode: _focusNode,
                          onChanged: (val) {
                            if (val.isNotEmpty) {
                              ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.typing;
                            } else {
                               ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
                            }
                          },
                          onSubmitted: _handleCommand,
                          style: const TextStyle(color: Colors.white, fontFamily: 'Courier', fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: 'Type "projects", "skills", "pet me"...',
                            hintStyle: TextStyle(color: Colors.white24, fontSize: 13),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _circle(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
