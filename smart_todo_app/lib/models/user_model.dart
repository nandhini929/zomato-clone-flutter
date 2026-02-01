// User related models
class AppUser {
  String uid;
  String name;
  String email;
  String? profileUrl;

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.profileUrl,
  });

  // Convert to map for Firebase (optional for now)
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'profileUrl': profileUrl,
    };
  }
}