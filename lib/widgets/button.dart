import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TrapezoidButton extends StatefulWidget {
  void Function()? onTap;
  final String text;
  TrapezoidButton({super.key, required this.onTap, required this.text});

  @override
  State<TrapezoidButton> createState() => _TrapezoidButtonState();
}

class _TrapezoidButtonState extends State<TrapezoidButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.translationValues(0, _isPressed ? 4 : 0, 0),
        child: CustomPaint(
          painter: TrapezoidButtonPainter(isPressed: _isPressed),
          child: SizedBox(
            width: 220,
            height: 60,
            child: Center(
              child: Text(
                widget.text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TrapezoidButtonPainter extends CustomPainter {
  final bool isPressed;

  TrapezoidButtonPainter({required this.isPressed});

  @override
  void paint(Canvas canvas, Size size) {
    const double topInset = 0;
    const double bottomInset = 20;
    const double radius =
        10.0; // ⬅️ Change this value to increase/decrease ALL corner radii

    final shadowOffset = isPressed ? 2.0 : 8.0;

    // --- SHADOW PATH ---
    final shadowPath = Path()
      ..moveTo(topInset + radius, shadowOffset)
      ..lineTo(size.width - topInset - radius, shadowOffset)
      ..quadraticBezierTo(
        // ⬅️ TOP-RIGHT corner radius (shadow)
        size.width - topInset,
        shadowOffset,
        size.width - topInset,
        shadowOffset + radius,
      )
      ..lineTo(size.width - bottomInset, size.height + shadowOffset - radius)
      ..quadraticBezierTo(
        // ⬅️ BOTTOM-RIGHT corner radius (shadow)
        size.width - bottomInset,
        size.height + shadowOffset,
        size.width - bottomInset - radius,
        size.height + shadowOffset,
      )
      ..lineTo(bottomInset + radius, size.height + shadowOffset)
      ..quadraticBezierTo(
        // ⬅️ BOTTOM-LEFT corner radius (shadow)
        bottomInset,
        size.height + shadowOffset,
        bottomInset,
        size.height + shadowOffset - radius,
      )
      ..lineTo(topInset, shadowOffset + radius)
      ..quadraticBezierTo(
        // ⬅️ TOP-LEFT corner radius (shadow)
        topInset,
        shadowOffset,
        topInset + radius,
        shadowOffset,
      )
      ..close();

    canvas.drawPath(
      shadowPath,
      Paint()
        ..color = Colors.black
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );

    // --- MAIN BUTTON PATH ---
    final path = Path()
      ..moveTo(topInset + radius, 0)
      ..lineTo(size.width - topInset - radius, 0)
      ..quadraticBezierTo(
        // ⬅️ TOP-RIGHT corner radius
        size.width - topInset,
        0,
        size.width - topInset,
        radius,
      )
      ..lineTo(size.width - bottomInset, size.height - radius)
      ..quadraticBezierTo(
        // ⬅️ BOTTOM-RIGHT corner radius
        size.width - bottomInset,
        size.height,
        size.width - bottomInset - radius,
        size.height,
      )
      ..lineTo(bottomInset + radius, size.height)
      ..quadraticBezierTo(
        // ⬅️ BOTTOM-LEFT corner radius
        bottomInset,
        size.height,
        bottomInset,
        size.height - radius,
      )
      ..lineTo(topInset, radius)
      ..quadraticBezierTo(
        // ⬅️ TOP-LEFT corner radius
        topInset,
        0,
        topInset + radius,
        0,
      )
      ..close();

    canvas.drawPath(path, Paint()..color = const Color(0xFF0A0A0A));
  }

  @override
  bool shouldRepaint(TrapezoidButtonPainter oldDelegate) =>
      oldDelegate.isPressed != isPressed;
}
