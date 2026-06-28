import 'package:flutter/material.dart';

class CurvedSqueezedContainer extends StatelessWidget {
  final Widget child;
  final double height;
  final double width;
  final Color backgroundColor;

  const CurvedSqueezedContainer({
    super.key,
    required this.child,
    this.height = 220,
    this.width = 160,
    this.backgroundColor = const Color(0xFFE8E8E8),
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CurvedSqueezeClipper(),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
        ),
        child: child,
      ),
    );
  }
}

// Different shape for Shakes section
class ShakeSqueezedContainer extends StatelessWidget {
  final Widget child;
  final double height;
  final double width;
  final Color backgroundColor;

  const ShakeSqueezedContainer({
    super.key,
    required this.child,
    this.height = 220,
    this.width = 160,
    this.backgroundColor = const Color(0xFFFFF0E6),
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ShakeSqueezeClipper(),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
        ),
        child: child,
      ),
    );
  }
}

class CurvedSqueezeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double squeeze = 20;
    double curveHeight = 25;

    Path path = Path();

    // Start from top-left with slight inward
    path.moveTo(squeeze, 0);

    // Top edge
    path.lineTo(size.width - squeeze, 0);

    // Right side going down and inward
    path.lineTo(size.width, curveHeight);
    path.lineTo(size.width - squeeze + 5, size.height - curveHeight);

    // Bottom curve (squeezed inward)
    path.quadraticBezierTo(
      size.width / 2,
      size.height + curveHeight,
      squeeze - 5,
      size.height - curveHeight,
    );

    // Left side going up
    path.lineTo(0, curveHeight);
    path.lineTo(squeeze, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// Different clipper for Shakes - more rounded/bubble shape
class ShakeSqueezeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double topRadius = 30;
    double bottomSqueeze = 25;

    Path path = Path();

    // Start from top-left with rounded corner
    path.moveTo(topRadius, 0);

    // Top edge
    path.lineTo(size.width - topRadius, 0);

    // Top-right rounded corner
    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      topRadius,
    );

    // Right side going down
    path.lineTo(size.width - 5, size.height - bottomSqueeze - 20);

    // Bottom-right curve inward
    path.quadraticBezierTo(
      size.width - bottomSqueeze,
      size.height - 10,
      size.width / 2,
      size.height,
    );

    // Bottom-left curve inward
    path.quadraticBezierTo(
      bottomSqueeze,
      size.height - 10,
      5,
      size.height - bottomSqueeze - 20,
    );

    // Left side going up
    path.lineTo(0, topRadius);

    // Top-left rounded corner
    path.quadraticBezierTo(
      0,
      0,
      topRadius,
      0,
    );

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
