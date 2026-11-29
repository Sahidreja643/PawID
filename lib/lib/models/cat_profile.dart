
class CatProfile {
  final String catId;
  final String catName;
  final String photoUrl;
  final DateTime dateOfBirth;
  final String gender;
  final String ownerName;
  final String username;
  final String profileUrl;

  const CatProfile({
    required this.catId,
    required this.catName,
    this.photoUrl = '',
    required this.dateOfBirth,
    required this.gender,
    required this.ownerName,
    required this.username,
    this.profileUrl = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'catId': catId,
      'catName': catName,
      'photoUrl': photoUrl,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'gender': gender,
      'ownerName': ownerName,
      'username': username,
      'profileUrl': profileUrl,
    };
  }

  factory CatProfile.fromMap(Map<String, dynamic> map) {
    return CatProfile(
      catId: map['catId'] as String? ?? '',
      catName: map['catName'] as String? ?? '',
      photoUrl: map['photoUrl'] as String? ?? '',
      dateOfBirth: DateTime.tryParse(
            map['dateOfBirth'] as String? ?? '',
          ) ??
          DateTime(2000, 1, 1),
      gender: map['gender'] as String? ?? '',
      ownerName: map['ownerName'] as String? ?? '',
      username: map['username'] as String? ?? '',
      profileUrl: map['profileUrl'] as String? ?? '',
    );
  }
}
