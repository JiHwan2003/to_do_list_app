import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

class InfoContainer extends ConsumerWidget {
  final String title;

  const InfoContainer({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userCacheControllerProvider);

    String getInfo(String type) {
      return userState.when(
        data: (commonState) {
          if (commonState is UserGetSuccessState) {
            switch (type) {
              case "이메일":
                return commonState.user.email;

              case "이름":
                return commonState.user.name;

              case "닉네임":
                return commonState.user.nickname;

              case "전화번호":
                return commonState.user.phoneNum;

              default:
                return "타입 다시 입력";
            }
          }
          return "뭐지?";
        },
        error: (error, stackTrace) => "에러 발생: $error",
        loading: () => "로딩 중",
      );
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Text(
                  getInfo(title),
                  style: const TextStyle(fontSize: 14),
                ),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.edit,
                      size: 18,
                    ))
              ],
            )
          ],
        ),
        const Divider(),
      ],
    );
  }
}
