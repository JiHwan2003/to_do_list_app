import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/presentation/auth_message_mapper.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/screens/login/login_button.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  bool isVisible = false;

  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    final authState = ref.watch(authCacheControllerProvider);

    String? getErrorText(AsyncValue state, bool isEmail) {
      return state.whenOrNull(
        error: (error, stackTrace) {
          if (error is AuthValidationFailure) {
            if (isEmail) {
              // 이메일 필드일 때는 이메일 에러만 반환
              return error.emailFailure != null
                  ? mapAuthValidationCodeToMessage(error.emailFailure!, "이메일")
                  : null;
            } else {
              // 비밀번호 필드일 때는 비밀번호 에러만 반환
              return error.passwordFailure != null
                  ? mapAuthValidationCodeToMessage(
                      error.passwordFailure!, "비밀번호")
                  : null;
            }
          }

          // 비즈니스 로직 에러 (로그인 실패 등)
          if (error is LogInFailure) {
            // 공통 에러 메시지는 보통 이메일 쪽에만 띄우거나, 별도의 SnackBar로 처리하는 것이 좋습니다.
            return isEmail ? "이메일 또는 비밀번호가 잘못되었습니다" : null;
          }

          return null;
        },
      );
    }

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: height * 0.4,
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'To Do List',
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: "PlaypenSans",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                          labelText: "ID",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                          ),
                          errorText: getErrorText(authState, true)),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        labelText: "Password",
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isVisible = !isVisible;
                            });
                          },
                          icon: Icon(
                            isVisible ? Icons.visibility : Icons.visibility_off,
                          ),
                        ),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        errorText: getErrorText(authState, false),
                      ),
                      obscureText: !isVisible,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: 'Forgot Password?',
                            style: const TextStyle(color: Colors.grey),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.push("/ForgotPasswordPage");
                              },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    LoginButton(
                      emailController: emailController,
                      passwordController: passwordController,
                    ),
                    const SizedBox(height: 15),
                    RichText(
                      text: TextSpan(
                        text: 'Don\'t have a account? ',
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Sign up',
                            style: const TextStyle(
                              color: Colors.blue,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.push("/CreateAccountPage");
                              },
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
