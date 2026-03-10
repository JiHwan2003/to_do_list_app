import 'package:to_do_application/core/presentation/states/common_state.dart';

abstract class DiaryState extends CommonState {}

class DiaryInitialState extends DiaryState {}

class SaveDiarySuccessState extends DiaryState {}
