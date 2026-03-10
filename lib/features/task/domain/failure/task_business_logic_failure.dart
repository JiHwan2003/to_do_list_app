import 'package:to_do_application/core/failure/failure.dart';

abstract class TaskBusinessLogicFailure extends Failure {
  final String? titleFailure;

  TaskBusinessLogicFailure({this.titleFailure});
}

class AddTaskFailure extends TaskBusinessLogicFailure {
  AddTaskFailure({super.titleFailure});
}
