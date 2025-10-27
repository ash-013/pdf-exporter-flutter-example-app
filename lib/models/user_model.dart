class UserModel {
  final String uid;
  final String email;
  final UserRole role;
  final bool isPremium;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    this.isPremium = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'role': role.toString(),
      'isPremium': isPremium,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      email: map['email'],
      role: UserRole.values.firstWhere((e) => e.toString() == map['role']),
      isPremium: map['isPremium'] ?? false,
    );
  }
}

enum UserRole { dataEntry, premiumUser, admin }
