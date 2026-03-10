import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';

class RegisterButton extends ConsumerWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;
  final TextEditingController nicknameController;
  final TextEditingController phoneNumController;
  final TextEditingController birthDateController;

  const RegisterButton({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
    required this.nicknameController,
    required this.phoneNumController,
    required this.birthDateController,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAction = ref.read(authCacheControllerProvider.notifier);
    final authState = ref.watch(authCacheControllerProvider);

    ref.listen<AsyncValue<CommonState>>(authCacheControllerProvider,
        (previous, next) {
      next.whenOrNull(
        data: (commonState) {
          if (commonState is RegisterSuccessState) {
            context.go("/WelcomePage");
          }
        },
      );
    });

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            authState.isLoading
                ? null
                : await authAction.register(
                    email: emailController.text,
                    password: passwordController.text,
                    name: nameController.text,
                    nickname: nicknameController.text,
                    phoneNum: phoneNumController.text,
                    birthDate: birthDateController.text,
                  );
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
                "Sign In",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
      ),
    );
  }
}
