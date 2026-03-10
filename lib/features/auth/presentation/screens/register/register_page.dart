import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/presentation/auth_message_mapper.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/screens/register/register_button.dart';
import 'package:to_do_application/features/auth/presentation/screens/register/widgets/get_birth_container.dart';
import 'package:to_do_application/features/auth/presentation/screens/register/widgets/get_phone_num_container.dart';
import 'widgets/get_auth_container.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends ConsumerState<RegisterPage> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var nameController = TextEditingController();

  var nicknameController = TextEditingController();
  var phoneNumController = TextEditingController();
  var birthDateController = TextEditingController();

  final _fomrKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    nicknameController.dispose();
    phoneNumController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authCacheControllerProvider);

    String? getErrorText(AsyncValue state, bool isEmail) {
      return state.whenOrNull(
        error: (error, stackTrace) {
          if (error is AuthValidationFailure) {
            if (isEmail) {
              return error.emailFailure != null
                  ? mapAuthValidationCodeToMessage(error.emailFailure!, "이메일")
                  : null;
            } else {
              return error.passwordFailure != null
                  ? mapAuthValidationCodeToMessage(
                      error.passwordFailure!, "비밀번호")
                  : null;
            }
          } else if (error is RegisterFailure) {
            return isEmail ? "이미 가입한 이메일입니다." : null;
          }
          return null;
        },
      );
    }

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true, //키패드가 위젯들을 덮고 올라옴
        body: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.only(top: 32, left: 16, right: 16, bottom: 32),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.keyboard_arrow_left_rounded,
                            size: 30,
                          ),
                        ),
                        Text(
                          '회원가입',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Form(
                    key: _fomrKey,
                    child: Column(
                      children: [
                        GetAuthContainer(
                          title: '이메일(아이디)',
                          hintText: 'abcd@email.com',
                          controller: emailController,
                          errorText: getErrorText(authState, true),
                        ),
                        GetAuthContainer(
                          title: '비밀번호',
                          hintText: '',
                          controller: passwordController,
                        ),
                        GetAuthContainer(
                          title: '이름',
                          hintText: '홍길동',
                          controller: nameController,
                        ),
                        GetAuthContainer(
                          title: '닉네임',
                          hintText: '',
                          controller: nicknameController,
                        ),
                        GetPhoneNumContainer(controller: phoneNumController),
                        GetBirthContainer(controller: birthDateController),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),
                  RegisterButton(
                    formKey: _fomrKey,
                    emailController: emailController,
                    passwordController: passwordController,
                    nameController: nameController,
                    nicknameController: nicknameController,
                    phoneNumController: phoneNumController,
                    birthDateController: birthDateController,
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
