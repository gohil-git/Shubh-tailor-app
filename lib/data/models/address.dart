class Address {
  final String fullName;
  final String phone;
  final String line1;
  final String city;
  final String state;
  final String pincode;

  const Address({
    required this.fullName,
    required this.phone,
    required this.line1,
    required this.city,
    required this.state,
    required this.pincode,
  });

  String get formatted => '$line1, $city, $state - $pincode';

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'phone': phone,
        'line1': line1,
        'city': city,
        'state': state,
        'pincode': pincode,
      };

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        fullName: json['fullName'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        line1: json['line1'] as String? ?? '',
        city: json['city'] as String? ?? '',
        state: json['state'] as String? ?? '',
        pincode: json['pincode'] as String? ?? '',
      );
}
