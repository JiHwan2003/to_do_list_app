import '../../domain/entities/user.dart';

class UserFirestoreModel {
  final String userID;

  final String email;
  final String name;
  final String nickname;
  final String birthDate;
  final String phoneNum;
  final String? profilePhoto;

  UserFirestoreModel({
    required this.userID,
    required this.email,
    required this.name,
    required this.nickname,
    required this.birthDate,
    required this.phoneNum,
    this.profilePhoto,
  });

  User toUser() {
    return User(
      userID: userID,
      email: email,
      name: name,
      nickname: nickname,
      birthDate: birthDate,
      phoneNum: phoneNum,
    );
  }

  static UserFirestoreModel fromUser({required User user}) {
    return UserFirestoreModel(
      userID: user.userID,
      email: user.email,
      name: user.name,
      nickname: user.nickname,
      birthDate: user.birthDate,
      phoneNum: user.phoneNum,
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
    };
  }

  factory UserFirestoreModel.fromJson({required Map<String, dynamic> json}) {
    return UserFirestoreModel(
      userID: json['userID'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      nickname: json['nickname'] as String,
      birthDate: json['birthDate'] as String,
      phoneNum: json['phoneNum'] as String,
    );
  }
}
