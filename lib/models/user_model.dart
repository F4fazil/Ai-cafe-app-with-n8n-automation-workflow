class DeliveryAddress {
  final String id;
  final String label;
  final String streetAddress;
  final String city;
  final String postalCode;
  final double latitude;
  final double longitude;
  final bool isDefault;

  DeliveryAddress({
    required this.id,
    required this.label,
    required this.streetAddress,
    required this.city,
    required this.postalCode,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isDefault = false,
  });

  String get shortAddress => '$streetAddress, $city';
  String get fullAddress => '$streetAddress, $city $postalCode';
}

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? avatarUrl;
  final List<DeliveryAddress> addresses;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatarUrl,
    this.addresses = const [],
  });

  DeliveryAddress? get defaultAddress {
    try {
      return addresses.firstWhere((addr) => addr.isDefault);
    } catch (_) {
      return addresses.isNotEmpty ? addresses.first : null;
    }
  }
}

// Sample user for demo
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
