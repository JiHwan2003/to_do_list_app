import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';

abstract class TaskState extends CommonState {
  final Map<String, List<Task>> taskList;
  final String message;

  TaskState({
    this.taskList = const {},
    this.message = '',
  });
}

class TaskInitialState extends TaskState {
  TaskInitialState() : super();
}

class AddTaskSuccessState extends TaskState {
  AddTaskSuccessState({required super.taskList});
}

class DeleteTaskSuccessState extends TaskState {
  DeleteTaskSuccessState(String message) : super(message: message);
}

class GetTaskSuccessState extends TaskState {
  GetTaskSuccessState({required super.taskList});
}

class IsDoneToggleSuccessState extends TaskState {
  IsDoneToggleSuccessState({required super.taskList});
}

class ClearTaskDataSuccessState extends TaskState {
  ClearTaskDataSuccessState(String message) : super(message: message);
}
