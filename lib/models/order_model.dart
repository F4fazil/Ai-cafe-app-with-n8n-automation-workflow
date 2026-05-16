enum OrderStatus {
  preparing,
  pickedUp,
  onTheWay,
  arriving,
  delivered,
}

class DriverLocation {
  final double latitude;
  final double longitude;
  final double heading;
  final DateTime timestamp;

  DriverLocation({
    required this.latitude,
    required this.longitude,
    this.heading = 0.0,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class OrderTracking {
  final String orderId;
  final String driverName;
  final String driverPhone;
  final String driverPhoto;
  final String vehicleNumber;
  final OrderStatus status;
  final int estimatedMinutes;
  final DriverLocation driverLocation;
  final double destinationLat;
  final double destinationLng;
  final String destinationAddress;
  final List<String> orderItems;
  final double totalAmount;

  OrderTracking({
    required this.orderId,
    required this.driverName,
    required this.driverPhone,
    this.driverPhoto = '',
    required this.vehicleNumber,
    required this.status,
    required this.estimatedMinutes,
    required this.driverLocation,
    required this.destinationLat,
    required this.destinationLng,
    required this.destinationAddress,
    required this.orderItems,
    required this.totalAmount,
  });

  String get statusText {
    switch (status) {
      case OrderStatus.preparing:
        return 'Preparing your order';
      case OrderStatus.pickedUp:
        return 'Order picked up';
      case OrderStatus.onTheWay:
        return 'On the way';
      case OrderStatus.arriving:
        return 'Almost there!';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  double get progress {
    switch (status) {
      case OrderStatus.preparing:
        return 0.2;
      case OrderStatus.pickedUp:
        return 0.4;
      case OrderStatus.onTheWay:
        return 0.6;
      case OrderStatus.arriving:
        return 0.85;
      case OrderStatus.delivered:
        return 1.0;
    }
  }
}

// Demo order for testing
final demoOrder = OrderTracking(
  orderId: 'ORD-2024-001',
  driverName: 'Michael Chen',
  driverPhone: '+1 555 123 4567',
  driverPhoto: '',
  vehicleNumber: 'ABC-1234',
  status: OrderStatus.onTheWay,
  estimatedMinutes: 10,
  driverLocation: DriverLocation(
    latitude: 37.7849,
    longitude: -122.4094,
    heading: 180,
  ),
  destinationLat: 37.7749,
  destinationLng: -122.4194,
  destinationAddress: '123 Coffee Street, San Francisco',
  orderItems: ['Cappuccino x2', 'Mocha x1', 'Vanilla Shake x1'],
  totalAmount: 24.99,
);
