import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_theme.dart';
import '../../core/providers.dart';
import '../../shared/widgets/glass_card.dart';

class InteractiveCharacter extends ConsumerStatefulWidget {
  final Offset mousePosition;
  final bool isPointing;
  final String currentPath;

  const InteractiveCharacter({
    super.key,
    required this.mousePosition,
    this.isPointing = false,
    this.currentPath = '/',
  });

  @override
  ConsumerState<InteractiveCharacter> createState() => _InteractiveCharacterState();
}

class _InteractiveCharacterState extends ConsumerState<InteractiveCharacter> with TickerProviderStateMixin {
  late AnimationController _breathingController;
  late AnimationController _handMoveController;
  math.Random _random = math.Random();
  
  bool _isPetting = false;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _handMoveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _startRandomMoods();
  }

  void _startRandomMoods() {
    Future.delayed(Duration(seconds: 8 + _random.nextInt(12)), () {
      if (mounted) {
        final currentMood = ref.read(agentMoodProvider);
        if (currentMood == NeuralAgentMood.idle && !_isPetting) {
          final moods = [NeuralAgentMood.loving, NeuralAgentMood.caring, NeuralAgentMood.pookie];
          ref.read(agentMoodProvider.notifier).state = moods[_random.nextInt(moods.length)];
          
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted && ref.read(agentMoodProvider) != NeuralAgentMood.thinking && ref.read(agentMoodProvider) != NeuralAgentMood.talking) {
              ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
            }
          });
        }
        _startRandomMoods();
      }
    });
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _handMoveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mood = ref.watch(agentMoodProvider);
    final size = MediaQuery.of(context).size;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final center = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
        final headArea = Rect.fromCenter(center: center.translate(0, -20), width: 140, height: 100);
        
        return FutureBuilder(
          future: Future.delayed(Duration.zero),
          builder: (context, snapshot) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              final RenderBox? box = context.findRenderObject() as RenderBox?;
              if (box != null) {
                final localPos = box.globalToLocal(widget.mousePosition);
                final currentlyPetting = headArea.contains(localPos);
                if (currentlyPetting != _isPetting) {
                  setState(() => _isPetting = currentlyPetting);
                  if (_isPetting) {
                    ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.pet;
                  } else if (ref.read(agentMoodProvider) == NeuralAgentMood.pet) {
                    ref.read(agentMoodProvider.notifier).state = NeuralAgentMood.idle;
                  }
                }
              }
            });

            final normalizedMouse = Offset(
              (widget.mousePosition.dx - center.dx) / (size.width / 2),
              (widget.mousePosition.dy - center.dy) / (size.height / 2),
            );

            return Stack(
              clipBehavior: Clip.none,
              children: [
                // Contextual hint or Thinking Bubble
                if (mood == NeuralAgentMood.idle && widget.currentPath == '/' && !_isPetting)
                  Positioned(
                    top: -36,
                    left: center.dx + 30,
                    child: GlassCard(
                      bevel: 4,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      color: Colors.black87,
                      child: const Text('Try Power-Ups!', style: TextStyle(color: AppTheme.cyberLime, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    ),
                  ),
                if (mood == NeuralAgentMood.thinking)
                  Positioned(
                    top: -40,
                    left: center.dx + 40,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 400),
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value,
                          alignment: Alignment.bottomLeft,
                          child: GlassCard(
                            bevel: 4,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            color: Colors.black87,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text('THINKING', style: TextStyle(color: AppTheme.cyberLime, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                                const SizedBox(width: 4),
                                _AnimatedDots(),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                AnimatedBuilder(
                  animation: Listenable.merge([_breathingController, _handMoveController]),
                  builder: (context, child) {
                    return CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                      painter: NeuralAgent2DPainter(
                        mouseOffset: normalizedMouse,
                        breathingValue: _breathingController.value,
                        handMoveValue: _handMoveController.value,
                        mood: mood,
                        themeColor: mood == NeuralAgentMood.thinking ? AppTheme.cyberLime : AppTheme.electricCyan,
                      ),
                    );
                  },
                ),
              ],
            );
          }
        );
      },
    );
  }
}

class _AnimatedDots extends StatefulWidget {
  @override
  _AnimatedDotsState createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<_AnimatedDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        int dotCount = (_controller.value * 3.99).floor();
        return Text('.' * dotCount, style: const TextStyle(color: AppTheme.cyberLime, fontSize: 10, fontWeight: FontWeight.bold));
      },
    );
  }
}

class NeuralAgent2DPainter extends CustomPainter {
  final Offset mouseOffset;
  final double breathingValue;
  final double handMoveValue;
  final NeuralAgentMood mood;
  final Color themeColor;

  NeuralAgent2DPainter({
    required this.mouseOffset,
    required this.breathingValue,
    required this.handMoveValue,
    required this.mood,
    required this.themeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + (breathingValue * 12 - 6));
    
    final bodyPaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final outlinePaint = Paint()
      ..color = const Color(0xFF2D3436)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;
    final screenPaint = Paint()..color = const Color(0xFF1E272E)..style = PaintingStyle.fill;

    // 1. Body
    final bodyPath = Path();
    bodyPath.moveTo(center.dx - 45, center.dy + 60);
    bodyPath.lineTo(center.dx + 45, center.dy + 60);
    bodyPath.quadraticBezierTo(center.dx + 55, center.dy + 150, center.dx, center.dy + 160);
    bodyPath.quadraticBezierTo(center.dx - 55, center.dy + 150, center.dx - 45, center.dy + 60);
    canvas.drawPath(bodyPath, bodyPaint);
    canvas.drawPath(bodyPath, outlinePaint);

    // 2. Arms
    final handOffset = math.sin(handMoveValue * math.pi * 2) * 5;
    final leftArmPath = Path()
      ..moveTo(center.dx - 65, center.dy + 75)
      ..quadraticBezierTo(center.dx - 100 - handOffset, center.dy + 110, center.dx - 85 - handOffset, center.dy + 160 + handOffset);
    final rightArmPath = Path()
      ..moveTo(center.dx + 65, center.dy + 75)
      ..quadraticBezierTo(center.dx + 100 + handOffset, center.dy + 110, center.dx + 85 + handOffset, center.dy + 160 + handOffset);
    
    final armPaint = Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 28..strokeCap = StrokeCap.round;
    canvas.drawPath(leftArmPath, armPaint);
    canvas.drawPath(rightArmPath, armPaint);
    canvas.drawPath(leftArmPath, outlinePaint..strokeWidth = 3.5);
    canvas.drawPath(rightArmPath, outlinePaint..strokeWidth = 3.5);

    // 3. Head
    final headRect = Rect.fromCenter(center: center.translate(0, -20), width: 160, height: 110);
    canvas.drawRRect(RRect.fromRectAndRadius(headRect, const Radius.circular(45)), bodyPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(headRect, const Radius.circular(45)), outlinePaint);

    // 4. Face Screen
    final faceRect = Rect.fromCenter(center: center.translate(0, -22), width: 125, height: 75);
    canvas.drawRRect(RRect.fromRectAndRadius(faceRect, const Radius.circular(30)), screenPaint);

    // 5. Body Accent Line
    final beltPath = Path()
      ..moveTo(center.dx - 48, center.dy + 105)
      ..lineTo(center.dx + 48, center.dy + 105)
      ..lineTo(center.dx + 35, center.dy + 115)
      ..lineTo(center.dx - 35, center.dy + 115)
      ..close();
    canvas.drawPath(beltPath, Paint()..color = themeColor.withOpacity(0.8)..style = PaintingStyle.fill);

    // 6. Face Features
    _paintFaceFeatures(canvas, center.translate(0, -22), faceRect);
  }

  void _paintFaceFeatures(Canvas canvas, Offset faceCenter, Rect faceRect) {
    final eyePaint = Paint()..color = themeColor..style = PaintingStyle.fill;
    
    final lookX = mouseOffset.dx.clamp(-0.8, 0.8) * 18;
    final lookY = mouseOffset.dy.clamp(-0.8, 0.8) * 12;
    
    final eyeOffset = Offset(lookX, lookY);
    final leftEyePos = faceCenter.translate(-35 + eyeOffset.dx, -5 + eyeOffset.dy);
    final rightEyePos = faceCenter.translate(35 + eyeOffset.dx, -5 + eyeOffset.dy);

    // Mouth
    final mouthBaseSize = (mood == NeuralAgentMood.talking || mood == NeuralAgentMood.typing) 
        ? 15 + math.sin(DateTime.now().millisecondsSinceEpoch / 100) * 10 
        : 20.0;
    
    final mouthPos = faceCenter.translate(lookX * 0.3, 20 + lookY * 0.2);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: mouthPos, width: mouthBaseSize, height: (mood == NeuralAgentMood.talking || mood == NeuralAgentMood.typing) ? mouthBaseSize / 2 : 10), const Radius.circular(10)),
      Paint()..color = themeColor.withOpacity(0.9)..style = PaintingStyle.fill,
    );

    switch (mood) {
      case NeuralAgentMood.thinking:
        final time = DateTime.now().millisecondsSinceEpoch / 250;
        for (int i = 0; i < 3; i++) {
            final yOffset = math.sin(time + i * 1.5) * 10;
            canvas.drawCircle(faceCenter.translate(-40 + i * 40, -5 + yOffset), 12, eyePaint);
        }
        break;
      case NeuralAgentMood.typing:
        // Horizontal dots moving rapidly
        final time = DateTime.now().millisecondsSinceEpoch / 150;
        for (int i = 0; i < 4; i++) {
            final xOffset = math.sin(time + i) * 30;
            canvas.drawCircle(faceCenter.translate(xOffset, -5), 6, eyePaint);
        }
        break;
      case NeuralAgentMood.pet:
        canvas.drawArc(Rect.fromCenter(center: leftEyePos, width: 30, height: 30), 0, math.pi, false, eyePaint..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round);
        canvas.drawArc(Rect.fromCenter(center: rightEyePos, width: 30, height: 30), 0, math.pi, false, eyePaint);
        final blushPaint = Paint()..color = Colors.pinkAccent.withOpacity(0.4);
        canvas.drawCircle(leftEyePos.translate(-15, 15), 8, blushPaint);
        canvas.drawCircle(rightEyePos.translate(15, 15), 8, blushPaint);
        break;
      case NeuralAgentMood.talking:
        canvas.drawCircle(leftEyePos, 14, eyePaint);
        canvas.drawCircle(rightEyePos, 14, eyePaint);
        break;
      case NeuralAgentMood.loving:
        _drawHeart(canvas, leftEyePos, 16, eyePaint);
        _drawHeart(canvas, rightEyePos, 16, eyePaint);
        break;
      case NeuralAgentMood.caring:
        canvas.drawArc(Rect.fromCenter(center: leftEyePos, width: 28, height: 28), math.pi, math.pi, false, eyePaint..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round);
        canvas.drawArc(Rect.fromCenter(center: rightEyePos, width: 28, height: 28), math.pi, math.pi, false, eyePaint);
        break;
      case NeuralAgentMood.pookie:
        canvas.drawCircle(leftEyePos, 16, eyePaint);
        canvas.drawCircle(rightEyePos, 16, eyePaint);
        canvas.drawCircle(leftEyePos.translate(6, -6), 6, Paint()..color = Colors.white);
        canvas.drawCircle(rightEyePos.translate(6, -6), 6, Paint()..color = Colors.white);
        break;
      default:
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: leftEyePos, width: 26, height: 22), const Radius.circular(12)), eyePaint);
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: rightEyePos, width: 26, height: 22), const Radius.circular(12)), eyePaint);
        break;
    }
  }

  void _drawHeart(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy + size / 4);
    path.cubicTo(center.dx + size, center.dy - size, center.dx + size * 2, center.dy + size / 2, center.dx, center.dy + size * 1.5);
    path.cubicTo(center.dx - size * 2, center.dy + size / 2, center.dx - size, center.dy - size, center.dx, center.dy + size / 4);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant NeuralAgent2DPainter oldDelegate) => true;
}
