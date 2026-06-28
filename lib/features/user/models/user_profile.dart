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
