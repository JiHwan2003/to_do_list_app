import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/home_task_provider.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

import 'my_circular_progress.dart';

class HomeHeaderArea extends ConsumerWidget {
  const HomeHeaderArea({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userCacheControllerProvider);

    final userName = userState.when(
      data: (commonState) =>
          commonState is UserGetSuccessState ? commonState.user.name : "뭐지?",
      error: (error, stack) => "에러 발생: $error",
      loading: () => "로딩 중",
    );

    final homeQuadrantState = ref.watch(homeQuadrantProvider);
    final homePriorityTask = ref.watch(homePriorityTaskProvider);
    final homeStatus = ref.watch(homeStatusProvider);

    final double progress =
        homeStatus == 0 ? 0 : homeStatus / homePriorityTask.length;

    Color selectColor(int num) {
      switch (num) {
        case 1:
          return Color(0xFFF28b82);

        case 2:
          return Color(0xFF81C995);

        case 3:
          return Color(0xFFFDD663);

        case 4:
          return Color(0xFFAECBFA);

        default:
          return Colors.white;
      }
    }

    return Container(
      width: double.infinity,
      height: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        color: selectColor(homeQuadrantState),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: Colors.transparent,
                title: Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(
                        '/Users/kimjihwan/Desktop/to_do_application/assets/images/루피.png',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, right: 16, bottom: 32),
              child: Container(
                width: double.infinity,
                height: 130,
                padding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(52),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "완료 현황",
                          style: TextStyle(fontSize: 18),
                        ),
                        SizedBox(height: 8),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "$homeStatus",
                                style: TextStyle(
                                  fontSize: 32,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: " / ${homePriorityTask.length}",
                                style: TextStyle(
                                  fontSize: 32,
                                  color: Colors.grey[300],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    MyCircularProgress(
                      percent: progress,
                      color: Colors.blue,
                      label: 'indicator',
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
