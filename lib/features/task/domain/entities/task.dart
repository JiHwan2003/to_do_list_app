class Task {
  final String taskID;

  final String title;
  final bool status;

  final int priority;

  final DateTime startDate;
  final DateTime endDate;
  final String? detailTask;

  Task({
    required this.taskID,
    required this.title,
    required this.status,
    required this.priority,
    required this.startDate,
    required this.endDate,
    this.detailTask,
  }) {
    if (title.trim().isEmpty) {
      throw FormatException('Title cannot be empty');
    }
  }

  //진행도 바꿔주는 역할
  Task toggleStatus() {
    return Task(
      taskID: taskID,
      title: title,
      status: !status,
      priority: priority,
      startDate: startDate,
      endDate: endDate,
      detailTask: detailTask,
    );
  }

  //객체를 복사하는 역할
  Task copyWith({
    required String taskID,
    required String title,
    bool? status,
    required int priority,
    required DateTime startDate,
    required DateTime endDate,
    bool? allDay,
    String? detailTask,
  }) {
    return Task(
      taskID: taskID,
      title: title,
      status: status ?? this.status,
      priority: priority,
      startDate: startDate,
      endDate: endDate,
      detailTask: detailTask ?? this.detailTask,
    );
  }
}
