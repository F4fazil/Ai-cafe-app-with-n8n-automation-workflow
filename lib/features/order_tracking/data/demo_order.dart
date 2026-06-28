import 'package:demo_caffe/features/order_tracking/models/order_tracking.dart';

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
