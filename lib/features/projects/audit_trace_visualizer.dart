import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../shared/widgets/glass_card.dart';

class AuditTraceVisualizer extends StatefulWidget {
  final VoidCallback? onBack;
  const AuditTraceVisualizer({super.key, this.onBack});

  @override
  State<AuditTraceVisualizer> createState() => _AuditTraceVisualizerState();
}

class _AuditTraceVisualizerState extends State<AuditTraceVisualizer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOutQuart);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('GLASS BOX TRACEABILITY', style: TextStyle(color: AppTheme.electricCyan, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white54),
              onPressed: () => widget.onBack?.call(),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Expanded(
          child: Center(
            child: GlassCard(
              height: 500,
              width: double.infinity,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return CustomPaint(
                    painter: TraceabilityPainter(progress: _animation.value),
                    child: Container(),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TraceabilityPainter extends CustomPainter {
  final double progress;

  TraceabilityPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.electricCyan.withAlpha(128) // ~0.5
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final glowPaint = Paint()
      ..color = AppTheme.electricCyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    final nodePaint = Paint()
      ..color = AppTheme.cyberLime
      ..style = PaintingStyle.fill;

    // Define points
    final start = Offset(50, size.height / 2);
    final end = Offset(size.width - 50, size.height / 2);
    final control1 = Offset(size.width / 4, (size.height / 2) - 100 * progress);
    final control2 = Offset(3 * size.width / 4, (size.height / 2) + 100 * progress);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(control1.dx, control1.dy, control2.dx, control2.dy, end.dx, end.dy);

    // Draw paths
    canvas.drawPath(path, paint);
    canvas.drawPath(path, glowPaint);

    // Draw Nodes
    _drawNode(canvas, start, 'Raw Data', nodePaint);
    _drawNode(canvas, end, 'AI Output', nodePaint);
    _drawNode(canvas, control1, 'RAG Node', Paint()..color = AppTheme.electricCyan);
    _drawNode(canvas, control2, 'Orchestrator', Paint()..color = AppTheme.electricCyan);
  }

  void _drawNode(Canvas canvas, Offset offset, String label, Paint paint) {
    canvas.drawCircle(offset, 8, paint);
    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(offset.dx - textPainter.width / 2, offset.dy + 12));
  }

  @override
  bool shouldRepaint(covariant TraceabilityPainter oldDelegate) => oldDelegate.progress != progress;
}
