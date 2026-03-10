import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetAuthContainer extends ConsumerStatefulWidget {
  final TextEditingController controller;

  final String title;

  final String hintText;

  final String? errorText;

  const GetAuthContainer({
    super.key,
    required this.controller,
    required this.title,
    required this.hintText,
    this.errorText,
  });

  @override
  ConsumerState<GetAuthContainer> createState() => _GetAuthContainerState();
}

class _GetAuthContainerState extends ConsumerState<GetAuthContainer> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 14),
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: widget.controller,
            obscureText: widget.title == '비밀번호' || widget.title == '비밀번호 확인'
                ? !isVisible
                : false,
            decoration: InputDecoration(
              errorText: widget.errorText,
              hintText: widget.hintText,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              suffixIcon: widget.title == '비밀번호' || widget.title == '비밀번호 확인'
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          isVisible = !isVisible;
                        });
                      },
                      icon: Icon(
                          isVisible ? Icons.visibility : Icons.visibility_off),
                    )
                  : null,
            ),
            validator: (String? value) {
              if (value == null || value.isEmpty) {
                return "${widget.title}를 입력하세요.";
              }

              switch (widget.title) {
                case '이메일(아이디)':
                  const pattern = r'^[\w\.-]+@[\w\.-]+\.\w{2,}$';
                  if (!RegExp(pattern).hasMatch(value)) {
                    return '올바른 이메일 형식이 아닙니다.';
                  }
                  return null;

                case "비밀번호":
                  if (value.length < 8 || value.length > 16) {
                    return "비밀번호는 최소 8자리, 최대 16자리여야 합니다.";
                  }
                  final hasLetter = RegExp(r'[A-Za-z]').hasMatch(value);
                  final hasNumber = RegExp(r'\d').hasMatch(value);
                  if (!hasLetter || !hasNumber) {
                    return '비밀번호에는 영문자와 숫자가 모두 포함되어야 합니다.';
                  }

                default:
                  return null;
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
