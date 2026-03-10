import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GetPhoneNumContainer extends StatelessWidget {
  final TextEditingController controller;

  const GetPhoneNumContainer({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 14),
          Text(
            "전화번호",
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              PhoneNumberFormatter(),
            ],
            decoration: InputDecoration(
              hintText: "010-1234-5678",
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
            validator: (String? value) {
              if (value == null || value.isEmpty) {
                return "전화번호를 입력하세요.";
              }
              return null;
            },
          )
        ],
      ),
    );
  }
}

/*------------------------------------------------*/

class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;

    // 숫자가 아닌 문자는 모두 제거
    text = text.replaceAll(RegExp(r'\D'), '');

    var newString = '';

    // 글자 수에 따라 하이픈 위치 조절
    if (text.length <= 3) {
      newString = text;
    } else if (text.length <= 7) {
      newString = '${text.substring(0, 3)}-${text.substring(3)}';
    } else {
      newString =
          '${text.substring(0, 3)}-${text.substring(3, 7)}-${text.substring(7, text.length)}';
    }

    // 11자리가 넘지 않도록 제한 (선택사항)
    if (newString.length > 13) {
      return oldValue;
    }

    return TextEditingValue(
      text: newString,
      selection: TextSelection.collapsed(offset: newString.length),
    );
  }
}
