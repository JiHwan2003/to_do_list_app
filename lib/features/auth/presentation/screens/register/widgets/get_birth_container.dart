import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GetBirthContainer extends StatelessWidget {
  final TextEditingController controller;

  const GetBirthContainer({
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
            "생년월일",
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
              hintText: "2000.01.01",
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
            validator: (String? value) {
              if (value == null || value.isEmpty) {
                return "전화번호를 입력하세요.";
              }

              switch (value) {}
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
    if (text.length <= 4) {
      newString = text;
    } else if (text.length <= 6) {
      newString = '${text.substring(0, 4)}.${text.substring(4)}';
    } else {
      newString =
          '${text.substring(0, 4)}.${text.substring(4, 6)}.${text.substring(6, text.length)}';
    }

    // 11자리가 넘지 않도록 제한 (선택사항)
    if (newString.length > 10) {
      return oldValue;
    }

    return TextEditingValue(
      text: newString,
      selection: TextSelection.collapsed(offset: newString.length),
    );
  }
}
