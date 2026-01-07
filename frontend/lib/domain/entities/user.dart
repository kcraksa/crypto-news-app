class User {
  final int id;
  final String username;
  final String email;
  final String? name;
  final String? avatar;

  User({
    required this.id,
    required this.username,
    required this.email,
    this.name,
    this.avatar,
  });
}
