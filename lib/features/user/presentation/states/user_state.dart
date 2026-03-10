import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/user/domain/entities/user.dart';

class UserSaveSuccessState extends CommonState {
  final String message;

  UserSaveSuccessState({required this.message});
}

class UserGetSuccessState extends CommonState {
  final User user;

  UserGetSuccessState({required this.user});
}

class ClearUserDataSuccessState extends CommonState {
  final String message;

  ClearUserDataSuccessState({required this.message});
}
