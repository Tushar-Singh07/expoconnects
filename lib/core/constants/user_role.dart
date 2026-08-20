enum UserRole {
  visitor,
  exhibitor,
  staff,
  admin;

  String get name => toString().split('.').last;
  
  static UserRole fromString(String role) {
    return UserRole.values.firstWhere(
      (e) => e.toString().split('.').last == role.toLowerCase(),
      orElse: () => UserRole.visitor,
    );
  }
}
