import 'package:demo_caffe/features/user/models/user_profile.dart';

final demoUser = UserProfile(
  id: 'user_001',
  name: 'John Doe',
  email: 'john.doe@email.com',
  phone: '+1 234 567 8900',
  addresses: [
    DeliveryAddress(
      id: 'addr_001',
      label: 'Home',
      streetAddress: '123 Coffee Street',
      city: 'San Francisco',
      postalCode: 'CA 94102',
      latitude: 37.7749,
      longitude: -122.4194,
      isDefault: true,
    ),
    DeliveryAddress(
      id: 'addr_002',
      label: 'Office',
      streetAddress: '456 Business Ave',
      city: 'San Francisco',
      postalCode: 'CA 94105',
      latitude: 37.7849,
      longitude: -122.4094,
      isDefault: false,
    ),
  ],
);
