class UserEntity {
  UserEntity({
    required this.active,
    required this.id,
    required this.phone,
    required this.fullname,
    required this.updatedAt,
    required this.createdAt,
  });

  final int id;
  final bool active;
  final int phone;
  final String fullname;
  final DateTime updatedAt;
  final DateTime createdAt;
}
