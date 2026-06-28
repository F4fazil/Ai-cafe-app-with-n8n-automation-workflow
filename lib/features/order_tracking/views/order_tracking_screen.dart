import 'dart:async';
import 'dart:math' as math;
import 'package:demo_caffe/core/config/cafe_config.dart';
import 'package:demo_caffe/features/order_tracking/data/demo_order.dart';
import 'package:demo_caffe/features/order_tracking/models/order_tracking.dart';
import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatefulWidget {
  final OrderTracking? order;

  const OrderTrackingScreen({super.key, this.order});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen>
    with TickerProviderStateMixin {
  late OrderTracking _order;
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _carController;
  late AnimationController _waveController;
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _carAnimation;

  int _currentMinutes = 10;
  Timer? _countdownTimer;

  // Simulated driver positions for demo
  final List<Offset> _routePoints = [
    const Offset(0.75, 0.25),
    const Offset(0.65, 0.35),
    const Offset(0.55, 0.45),
    const Offset(0.45, 0.55),
    const Offset(0.35, 0.65),
    const Offset(0.30, 0.72),
  ];
  int _currentRouteIndex = 0;

  @override
  void initState() {
    super.initState();
    _order = widget.order ?? demoOrder;
    _currentMinutes = _order.estimatedMinutes;

    // Pulse animation for the arrival badge
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Slide animation for the arrival message
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.elasticOut),
        );

    // Car movement animation
    _carController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _carAnimation = Tween<double>(begin: 0, end: 1).animate(_carController);

    // Wave animation
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _slideController.forward();

    // Start countdown timer
    _startCountdown();

    // Simulate driver movement
    _simulateDriverMovement();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (_currentMinutes > 1) {
        setState(() {
          _currentMinutes--;
        });
      }
    });
  }

  void _simulateDriverMovement() {
    Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentRouteIndex < _routePoints.length - 1 && mounted) {
        setState(() {
          _currentRouteIndex++;
        });
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _slideController.dispose();
    _carController.dispose();
    _waveController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          // Map area
          _buildMapArea(),

          // Top gradient overlay
          _buildTopOverlay(),

          // Bottom sheet with order info
          _buildBottomSheet(),

          // Back button
          _buildBackButton(),
        ],
      ),
    );
  }

  Widget _buildMapArea() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.55,
      child: Stack(
        children: [
          // Map background with custom styling
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE8F5E9),
                  Color(0xFFC8E6C9),
                  Color(0xFFA5D6A7),
                ],
              ),
            ),
            child: CustomPaint(
              painter: MapPainter(
                driverPosition: _routePoints[_currentRouteIndex],
                destinationPosition: const Offset(0.30, 0.72),
                routePoints: _routePoints,
                currentIndex: _currentRouteIndex,
              ),
              size: Size.infinite,
            ),
          ),

          // Animated route line
          AnimatedBuilder(
            animation: _carAnimation,
            builder: (context, child) {
              return CustomPaint(
                painter: AnimatedRoutePainter(
                  progress: _carAnimation.value,
                  routePoints: _routePoints,
                  currentIndex: _currentRouteIndex,
                ),
                size: Size.infinite,
              );
            },
          ),

          // Driver marker with pulse
          AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
            left:
                MediaQuery.of(context).size.width *
                    _routePoints[_currentRouteIndex].dx -
                25,
            top:
                MediaQuery.of(context).size.height *
                    0.55 *
                    _routePoints[_currentRouteIndex].dy -
                25,
            child: _buildDriverMarker(),
          ),

          // Destination marker
          Positioned(
            left: MediaQuery.of(context).size.width * 0.30 - 20,
            top: MediaQuery.of(context).size.height * 0.55 * 0.72 - 40,
            child: _buildDestinationMarker(),
          ),

          // Cafe marker (start)
          Positioned(
            left: MediaQuery.of(context).size.width * 0.75 - 15,
            top: MediaQuery.of(context).size.height * 0.55 * 0.25 - 15,
            child: _buildCafeMarker(),
          ),
        ],
      ),
    );
  }

  Widget _buildDriverMarker() {
    return ScaleTransition(
      scale: _pulseAnimation,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: CafeConfig.primaryColor.withValues(alpha: 0.4),
              blurRadius: 15,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [CafeConfig.primaryColor, const Color(0xFF1E3932)],
            ),
          ),
          child: const Icon(
            Icons.delivery_dining,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  Widget _buildDestinationMarker() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 8,
              ),
            ],
          ),
          child: const Text(
            'Home',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3932),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.red.shade400,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.red.withValues(alpha: 0.4),
                blurRadius: 10,
              ),
            ],
          ),
          child: const Icon(Icons.home, color: Colors.white, size: 22),
        ),
      ],
    );
  }

  Widget _buildCafeMarker() {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: const Color(0xFF00704A),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: const Icon(Icons.storefront, color: Colors.white, size: 16),
    );
  }

  Widget _buildTopOverlay() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.3), Colors.transparent],
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back, color: Color(0xFF1E3932)),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.4,
      maxChildSize: 0.75,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 20,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                // Handle
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                const SizedBox(height: 20),

                // Animated arrival message
                _buildArrivalMessage(),

                const SizedBox(height: 24),

                // Progress indicator
                _buildProgressIndicator(),

                const SizedBox(height: 24),

                // Driver info
                _buildDriverInfo(),

                const SizedBox(height: 20),

                // Order details
                _buildOrderDetails(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildArrivalMessage() {
    return SlideTransition(
      position: _slideAnimation,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ScaleTransition(
          scale: _pulseAnimation,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [CafeConfig.primaryColor, const Color(0xFF1E3932)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: CafeConfig.primaryColor.withValues(alpha: 0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated delivery icon
                AnimatedBuilder(
                  animation: _waveController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(
                        0,
                        math.sin(_waveController.value * 2 * math.pi) * 3,
                      ),
                      child: const Icon(
                        Icons.delivery_dining,
                        color: Colors.white,
                        size: 32,
                      ),
                    );
                  },
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Arriving in',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        TweenAnimationBuilder<int>(
                          tween: IntTween(
                            begin: _currentMinutes + 1,
                            end: _currentMinutes,
                          ),
                          duration: const Duration(milliseconds: 500),
                          builder: (context, value, child) {
                            return Text(
                              '$value',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          },
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 6, left: 4),
                          child: Text(
                            'min',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                // Live indicator
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.greenAccent.withValues(alpha: 0.5),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'LIVE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProgressStep(Icons.check_circle, 'Confirmed', true),
              _buildProgressLine(true),
              _buildProgressStep(Icons.restaurant, 'Preparing', true),
              _buildProgressLine(true),
              _buildProgressStep(Icons.delivery_dining, 'On the way', true),
              _buildProgressLine(false),
              _buildProgressStep(Icons.home, 'Delivered', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStep(IconData icon, String label, bool completed) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: completed ? CafeConfig.primaryColor : Colors.grey.shade300,
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: completed ? const Color(0xFF1E3932) : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressLine(bool completed) {
    return Expanded(
      child: Container(
        height: 3,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: completed ? CafeConfig.primaryColor : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildDriverInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            // Driver avatar
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    CafeConfig.primaryColor.withValues(alpha: 0.2),
                    CafeConfig.primaryColor.withValues(alpha: 0.1),
                  ],
                ),
                border: Border.all(color: CafeConfig.primaryColor, width: 2),
              ),
              child: Icon(
                Icons.person,
                color: CafeConfig.primaryColor,
                size: 30,
              ),
            ),
            const SizedBox(width: 14),
            // Driver details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _order.driverName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3932),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber.shade600, size: 16),
                      const Text(
                        ' 4.9',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        ' • ${_order.vehicleNumber}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Action buttons
            Row(
              children: [
                _buildActionButton(Icons.phone, CafeConfig.primaryColor),
                const SizedBox(width: 10),
                _buildActionButton(
                  Icons.chat_bubble_outline,
                  Colors.grey.shade700,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
        ],
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  Widget _buildOrderDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Details',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3932),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ...(_order.orderItems.map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.coffee,
                          color: CafeConfig.primaryColor,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Text(item, style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                )),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '\$${_order.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: CafeConfig.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for the map background
class MapPainter extends CustomPainter {
  final Offset driverPosition;
  final Offset destinationPosition;
  final List<Offset> routePoints;
  final int currentIndex;

  MapPainter({
    required this.driverPosition,
    required this.destinationPosition,
    required this.routePoints,
    required this.currentIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw grid lines for map effect
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..strokeWidth = 1;

    // Horizontal lines
    for (int i = 0; i < 20; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 20),
        Offset(size.width, size.height * i / 20),
        gridPaint,
      );
    }

    // Vertical lines
    for (int i = 0; i < 15; i++) {
      canvas.drawLine(
        Offset(size.width * i / 15, 0),
        Offset(size.width * i / 15, size.height),
        gridPaint,
      );
    }

    // Draw some "roads"
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    // Main road
    canvas.drawLine(
      Offset(size.width * 0.1, size.height * 0.3),
      Offset(size.width * 0.9, size.height * 0.3),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.1),
      Offset(size.width * 0.5, size.height * 0.9),
      roadPaint,
    );

    // Draw the route
    final routePaint = Paint()
      ..color = const Color(0xFF00704A).withValues(alpha: 0.3)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(
      size.width * routePoints.first.dx,
      size.height * routePoints.first.dy,
    );

    for (var point in routePoints) {
      path.lineTo(size.width * point.dx, size.height * point.dy);
    }

    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Animated route painter
class AnimatedRoutePainter extends CustomPainter {
  final double progress;
  final List<Offset> routePoints;
  final int currentIndex;

  AnimatedRoutePainter({
    required this.progress,
    required this.routePoints,
    required this.currentIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw completed route
    final completedPaint = Paint()
      ..color = const Color(0xFF00704A)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (currentIndex > 0) {
      final completedPath = Path();
      completedPath.moveTo(
        size.width * routePoints.first.dx,
        size.height * routePoints.first.dy,
      );

      for (int i = 1; i <= currentIndex; i++) {
        completedPath.lineTo(
          size.width * routePoints[i].dx,
          size.height * routePoints[i].dy,
        );
      }

      canvas.drawPath(completedPath, completedPaint);
    }

    // Draw animated dots on remaining route
    final dotPaint = Paint()
      ..color = const Color(0xFF00704A).withValues(alpha: 0.6);

    for (int i = currentIndex; i < routePoints.length - 1; i++) {
      final start = routePoints[i];
      final end = routePoints[i + 1];

      for (double t = 0; t < 1; t += 0.2) {
        final animatedT = (t + progress) % 1;
        final x = size.width * (start.dx + (end.dx - start.dx) * animatedT);
        final y = size.height * (start.dy + (end.dy - start.dy) * animatedT);
        canvas.drawCircle(Offset(x, y), 3, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
