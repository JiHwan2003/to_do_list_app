import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_cache_controller_provider.dart';
import 'package:to_do_application/features/task/presentation/providers/task_ui_state_provider.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/widget/add_task_category_area.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/widget/add_task_date_area.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/widget/add_task_info_area.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/widget/add_task_sequence_area.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/widget/add_task_title_area.dart';

import '../../../../domain/entities/task.dart';

class AddTaskPage extends ConsumerStatefulWidget {
  final int index;
  final Color color;

  const AddTaskPage({super.key, required this.index, required this.color});

  @override
  ConsumerState<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends ConsumerState<AddTaskPage> {
  final DateTime now = DateTime.now();

  final _formKey = GlobalKey<FormState>();

  var titleController = TextEditingController();

  late ValueNotifier<DateTime> startDateController;
  late ValueNotifier<DateTime> endDateController;

  var infoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    startDateController =
        ValueNotifier<DateTime>(DateTime(now.year, now.month, now.day));
    endDateController =
        ValueNotifier<DateTime>(DateTime(now.year, now.month, now.day));
  }

  @override
  void dispose() {
    titleController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    infoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    final taskState = ref.watch(taskCacheControllerProvider);

    ref.listen<AsyncValue<List<Task>>>(
      taskCacheControllerProvider,
      (previous, next) {
        next.whenData((taskList) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Task가 추가되었습니다."),
              ),
            );
          });
        });
      },
    );

    return Center(
      child: Hero(
        tag: widget.index,
        //transitionOnUserGestures: true,
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Container(
              height: height * 0.7,
              width: width * 0.8,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AddTaskTitleArea(
                            title: "제목",
                            formKey: _formKey,
                            controller: titleController,
                          ),
                          SizedBox(height: 8),
                          AddTaskSequenceArea(
                            index: widget.index,
                            color: widget.color,
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AddTaskDateArea(
                                  title: "시작 날짜",
                                  height: height,
                                  controller: startDateController,
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: AddTaskDateArea(
                                  title: "끝나는 날짜",
                                  height: height,
                                  controller: endDateController,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          AddTaskInfoArea(
                            height: height,
                            controller: infoController,
                          ),
                          SizedBox(height: 8),
                          AddTaskCategoryArea(),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: keyboardHeight > 0 ? keyboardHeight / 2 : 0,
                            // /2 를 해주는 이유는 팝업창(Container) 자체가 이미 중앙에 떠 있기 때문입니다.
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ButtonStyle(),
                      onPressed: () async {
                        if (!taskState.isLoading) {
                          if (_formKey.currentState!.validate()) {
                            ref.read(taskUIProvider.notifier).insertNewTask(
                                  titleController.text,
                                  widget.index,
                                  startDateController.value,
                                  endDateController.value,
                                  infoController.text,
                                );
                          }
                        }
                      },
                      child: taskState.isLoading
                          ? CircularProgressIndicator()
                          : Text("추가하기"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
