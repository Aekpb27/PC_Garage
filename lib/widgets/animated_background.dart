import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFFBFE),
                Color(0xFFFFF0F5),
                Color(0xFFFFE4F1),
                Color(0xFFF3E5F5),
                Color(0xFFE8DEF8),
              ],
              stops: [0.0, 0.25, 0.5, 0.75, 1.0],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: CirclesPainter(_controller.value),
              child: Container(),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class CirclesPainter extends CustomPainter {
  final double animationValue;

  CirclesPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFFFB3D9).withOpacity(0.1);

    final offset1 = Offset(
      size.width * 0.2 + (size.width * 0.3 * animationValue),
      size.height * 0.2,
    );
    canvas.drawCircle(offset1, 120, paint1);

    final paint2 = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFD4A5FF).withOpacity(0.08);

    final offset2 = Offset(
      size.width * 0.8 - (size.width * 0.2 * animationValue),
      size.height * 0.6,
    );
    canvas.drawCircle(offset2, 150, paint2);

    final paint3 = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFFFC4E8).withOpacity(0.12);

    final offset3 = Offset(
      size.width * 0.5,
      size.height * 0.8 + (size.height * 0.1 * animationValue),
    );
    canvas.drawCircle(offset3, 130, paint3);

    final paint4 = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFFFDAEB).withOpacity(0.15);

    final offset4 = Offset(
      size.width * 0.7 + (size.width * 0.15 * animationValue),
      size.height * 0.3,
    );
    canvas.drawCircle(offset4, 90, paint4);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
