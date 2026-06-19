class AppUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final bool isAdmin;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.isAdmin = false,
  });

  AppUser copyWith({String? name, String? phone}) => AppUser(
        id: id,
        name: name ?? this.name,
        email: email,
        phone: phone ?? this.phone,
        isAdmin: isAdmin,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'isAdmin': isAdmin,
      };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        phone: json['phone'] as String? ?? '',
        isAdmin: json['isAdmin'] as bool? ?? false,
      );
}
