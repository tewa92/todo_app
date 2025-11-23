class User {
  final String email;
  User({required this.email});

  Map<String, dynamic> toMap() => {'email': email};

  factory User.fromMap(Map<String, dynamic> m) =>
      User(email: m['email'] as String);
}
