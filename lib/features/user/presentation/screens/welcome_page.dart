import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rive/rive.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    ref.listen<AsyncValue<CommonState>>(userCacheControllerProvider,
        (prev, next) {
      if (next.value is UserGetSuccessState) {
        context.go("/NavigationMenu");
      }
    });

    final userLoading = ref.watch(userCacheControllerProvider).isLoading;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        width: width,
        height: height,
        child: Padding(
          padding: const EdgeInsets.only(
            top: 8.0,
            left: 8.0,
            right: 8.0,
            bottom: 32.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //Expanded를 사용해서 Column을 버튼을 제외하고 자리를 다 차지한 상태에서
              //center를 사용해서 가운데 배치함
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 300,
                      height: 300,
                      child: RiveAnimation.asset(
                        'assets/animations/checkmark_icon.riv',
                      ),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(text: "Sign up is finished."),
                          TextSpan(
                              text:
                                  "\nDo check your task and finish your task"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: userLoading
                      ? null
                      : () async {
                          // 2. 버튼 클릭 시점에 '최신' Auth 상태에서 ID 추출
                          final authState =
                              ref.read(authCacheControllerProvider);
                          final String? userID = authState.whenOrNull(
                            data: (state) => state is RegisterSuccessState
                                ? state.userID
                                : null,
                          );

                          if (userID != null) {
                            await ref
                                .read(userCacheControllerProvider.notifier)
                                .getUserToIsar(userID: userID);


                          }
                        },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      const Color.fromRGBO(95, 51, 225, 1),
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  child: userLoading
                      ? LoadingAnimationWidget.progressiveDots(
                          color: Colors.white,
                          size: 64,
                        )
                      : const Text(
                          'Next',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
