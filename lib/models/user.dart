class User {
  User({
    required this.id,
    required this.email,
    required this.fullName,
    String? profilePictureUrl,
  }) : profilePictureUrl =
           profilePictureUrl ??
           'https://thumbs.dreamstime.com/b/default-avatar-profile-icon-social-media-user-image-gray-blank-silhouette-vector-illustration-305504015.jpg?w=768';

  final String id;
  final String email;
  final String fullName;
  final String profilePictureUrl;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      profilePictureUrl: json['picture'] as String?,
    );
  }
}
