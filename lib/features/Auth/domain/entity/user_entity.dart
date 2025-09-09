class UserEntity {
  final String uid;
  final String email;
  final String name;
  final bool isVerified;

  UserEntity({
    required this.isVerified,
    required this.uid,
    required this.email,
    required this.name,
  });
}
