import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/core/presentation/widgets/custom_button.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/presentation/auth_message_mapper.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_action_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authAction = ref.read(authActionControllerProvider.notifier);
    final authState = ref.watch(authActionControllerProvider);

    //ref.listen은 부수적인 효과를 처리하기 위해 존재
    //부수적인 효과란? : UI위젯 리빌드 할 필요 X,외부 환경과 상호작용하는 모든 행위(예: 라우팅,스낵바,포커스 이동 등)
    ref.listen<AsyncValue<CommonState>>(authActionControllerProvider,
        (previous, next) {
      //필요한 상태(data가 있는 경우)만 필요하고 나머지는 null 처리해도 문제 없기에
      //whenOrNull 사용
      next.whenOrNull(
        data: (commonState) {
          if (commonState is ResetPasswordSuccessState) {
            context.go("/SendResetPasswordPage");
          }
        },
      );
    });

    final String? erorrText = authState.whenOrNull(
      error: (error, stackTrace) {
        if (error is AuthValidationFailure) {
          return mapAuthValidationCodeToMessage(error.emailFailure!, "이메일");
        }
        return null;
      },
    );

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            'Forgot Password',
            style: TextStyle(
              fontFamily: 'PlaypenSans',
              fontWeight: FontWeight.w700,
              fontSize: 26,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 32,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: 'Enter E-mail',
                      errorText: erorrText,
                    ),
                  ),
                ],
              ),
              CustomButton(
                onPressed: () {
                  authAction.resetPassword(email: emailController.text);
                },
                child: authState.when(
                  data: (commonState) {
                    return Text(
                      'Next',
                      style: TextStyle(
                        color: Color.fromARGB(255, 23, 17, 17),
                      ),
                    );
                  },
                  error: (error, stackTrace) {
                    return Text(
                      'Next',
                      style: TextStyle(
                        color: Color.fromARGB(255, 23, 17, 17),
                      ),
                    );
                  },
                  loading: () => CircularProgressIndicator(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
