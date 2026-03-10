import 'package:to_do_application/core/presentation/states/common_state.dart';

class LogInSuccessState extends CommonState {
  final String userID;

  LogInSuccessState({required this.userID});
}

class RegisterSuccessState extends CommonState {
  final String userID;

  RegisterSuccessState({required this.userID});
}

class ResetPasswordSuccessState extends CommonState {}

class IsLoggedInSuccessState extends CommonState {
  final String userID;

  IsLoggedInSuccessState({required this.userID});
}
