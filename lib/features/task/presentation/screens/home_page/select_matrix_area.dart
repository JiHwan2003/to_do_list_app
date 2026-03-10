import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/home_task_provider.dart';

class SelectMatrixArea extends ConsumerWidget {
  const SelectMatrixArea({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quadrantState = ref.watch(homeQuadrantProvider);

    final Map<int, Color> quadrantColors = {
      1: const Color(0xFFF28B82),
      2: const Color(0xFF81C995),
      3: const Color(0xFFFDD663),
      4: const Color(0xFFAECBFA),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
        width: double.infinity,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            4,
            (index) {
              final value = index + 1;
              final isSelected = quadrantState == value;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref.read(homeQuadrantProvider.notifier).state = value;
                  },
                  child: AnimatedContainer(
                    duration: Duration.zero,
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isSelected
                          ? quadrantColors[value]
                          : Colors.transparent,
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 4,
                              )
                            ]
                          : [],
                    ),
                    child: Center(
                      child: Text("$value"),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
