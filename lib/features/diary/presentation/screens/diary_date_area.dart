import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiaryDateArea extends ConsumerStatefulWidget {
  const DiaryDateArea({super.key});

  @override
  ConsumerState<DiaryDateArea> createState() => _DiaryStickyHeaderAreaState();
}

class _DiaryStickyHeaderAreaState extends ConsumerState<DiaryDateArea> {
  @override
  Widget build(BuildContext context) {
    final item = ['seoul', 'busan', 'ulsan', 'jeju'];

    String? selectedValue;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              children: [
                Flexible(
                  flex: 1,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2<String>(
                      isExpanded: true,
                      hint: Text(
                        "전체",
                        style: TextStyle(color: Colors.grey),
                      ),
                      items: item
                          .map((String item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(item),
                              ))
                          .toList(),
                      value: selectedValue,
                      onChanged: (String? value) {
                        setState(() {
                          selectedValue = value;
                        });
                      },
                      buttonStyleData: ButtonStyleData(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                      ),
                      dropdownStyleData: DropdownStyleData(
                          maxHeight: 250,
                          width: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white,
                          ),
                          offset: Offset(0, -5),
                          scrollbarTheme: ScrollbarThemeData(
                            radius: const Radius.circular(40),
                            thickness: WidgetStateProperty.all(6),
                            thumbVisibility: WidgetStateProperty.all(true),
                          )),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Flexible(
                  flex: 1,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      isExpanded: true,
                      hint: Text(
                        "전체",
                        style: TextStyle(color: Colors.grey),
                      ),
                      items: ['seoul', 'busan', 'ulsan', 'jeju']
                          .map((String item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(item),
                              ))
                          .toList(),
                      buttonStyleData: ButtonStyleData(),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Container(
              height: 50,
              width: double.infinity,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              //child: List.generate(, generator)
              // Row(
              //   children: [
              //     Flexible(
              //       flex: 1,
              //       child: GestureDetector(
              //         onTap: () {},
              //         child: Container(
              //           height: double.infinity,
              //           width: double.infinity,
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(8),
              //             color: Colors.grey.shade200,
              //           ),
              //           child: Center(child: Text("최신순")),
              //         ),
              //       ),
              //     ),
              //     Flexible(
              //       flex: 1,
              //       child: GestureDetector(
              //         onTap: () {},
              //         child: Container(
              //           height: double.infinity,
              //           width: double.infinity,
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(8),
              //             color: Colors.grey.shade200,
              //           ),
              //           child: Center(child: Text("오래된순")),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            )
          ],
        ),
      ),
    );
  }
}
