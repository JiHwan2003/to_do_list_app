import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';

class LoginButton extends ConsumerWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginButton({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAction = ref.read(authCacheControllerProvider.notifier);
    final authState = ref.watch(authCacheControllerProvider);

    //ref.listen은 무조건 build() 안에서만 사용해야 한다
    //밑에 코드는 한 번 선언을 하고 다른 페이지로 넘어가기 전까지 감시하는 역할
    ref.listen<AsyncValue<CommonState>>(authCacheControllerProvider,
        (previous, next) {
      next.whenOrNull(
        data: (commonState) {
          if (commonState is LogInSuccessState) {
            context.go("/NavigationMenu");
          }
        },
      );
    });

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: authState.isLoading
            ? null
            : () async {
                await authAction.logIn(
                  email: emailController.text,
                  password: passwordController.text,
                );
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
          fixedSize: WidgetStateProperty.all(
            const Size(double.infinity, 50),
          ),
        ),
        child: authState.isLoading
            ? LoadingAnimationWidget.progressiveDots(
                color: Colors.white,
                size: 64,
              )
            : const Text(
                "Log In",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
      ),
    );
  }
}
