class User {
  final String userID;

  final String email;
  final String name;
  final String nickname;
  final String birthDate;
  final String phoneNum;
  final String? profilePhoto;

  User({
    required this.userID,
    required this.email,
    required this.name,
    required this.nickname,
    required this.birthDate,
    required this.phoneNum,
    this.profilePhoto,
  });

  User copyWith({
    String? userID,
    String? email,
    String? name,
    String? nickname,
    String? birthDate,
    String? phoneNum,
    String? profilePhoto,
  }) {
    return User(
      userID: userID ?? this.userID,
      email: email ?? this.email,
      name: name ?? this.name,
      nickname: nickname ?? this.nickname,
      birthDate: birthDate ?? this.birthDate,
      phoneNum: phoneNum ?? this.phoneNum,
      profilePhoto: profilePhoto ?? this.profilePhoto,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'email': email,
      'name': name,
      'nickname': nickname,
      'birthDate': birthDate,
      'phoneNum': phoneNum,
      'profilePhoto': profilePhoto,
    };
  }

  factory User.fromJson(Map<String, dynamic> map) {
    return User(
      userID: map['userID'],
      email: map['email'],
      name: map['name'],
      nickname: map['nickname'],
      birthDate: map['birthDate'],
      phoneNum: map['phoneNum'],
      profilePhoto: map['profilePhoto'],
    );
  }
}
