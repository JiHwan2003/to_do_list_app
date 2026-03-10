import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/diary/presentation/controllers/diary_action_controller_provider.dart';
import 'package:to_do_application/features/diary/presentation/screens/add_diary_page/add_diary_content_area.dart';
import 'package:to_do_application/features/diary/presentation/screens/add_diary_page/add_diary_date_area.dart';
import 'package:to_do_application/features/diary/presentation/screens/add_diary_page/add_diary_title_area.dart';

class AddDiaryPage extends ConsumerStatefulWidget {
  const AddDiaryPage({
    super.key,
  });

  @override
  ConsumerState<AddDiaryPage> createState() => _AddDiaryPageState();
}

class _AddDiaryPageState extends ConsumerState<AddDiaryPage> {
  final DateTime now = DateTime.now();

  var titleController = TextEditingController();
  var contentController = TextEditingController();

  late ValueNotifier<DateTime> dateController;

  @override
  void initState() {
    super.initState();
    dateController = ValueNotifier<DateTime>(
      DateTime(now.year, now.month, now.day),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SizedBox(
        height: 50,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            ref.read(diaryActionControllerProvider.notifier).saveDiaryToIsar(
                  title: titleController.text,
                  date: dateController.value,
                  content: contentController.text,
                );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
          child: Text("일기 저장하기"),
        ),
      ),
      backgroundColor: const Color(0xFFF2F2F2),
      body: Material(
        color: const Color(0xFFF2F2F2),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    SizedBox(
                      height: 100,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "새 일기 작성",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.close),
                          )
                        ],
                      ),
                    ),
                    AddDiaryDateArea(dateController: dateController),
                    SizedBox(height: 16),
                    AddDiaryTitleArea(titleController: titleController),
                    SizedBox(height: 16),
                    AddDiaryContentArea(contentController: contentController),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
