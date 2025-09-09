class Contact {
  final int? id;
  final String name;
  final String email;
  final String phone;

  Contact({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  Contact copyWith({int? id, String? name, String? email, String? phone}) =>
      Contact(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
      );

  factory Contact.fromMap(Map<String, dynamic> m) => Contact(
    id: m['id'] as int?,
    name: m['name'] as String,
    email: m['email'] as String,
    phone: m['phone'] as String,
  );

  Map<String, dynamic> toMap() => {
    if (id != null) 'id': id,
    'name': name,
    'email': email,
    'phone': phone,
  };
}
