import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/screens/home_page/home_header_area.dart';
import 'package:to_do_application/features/task/presentation/screens/home_page/select_matrix_area.dart';

import 'home_task_area.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            HomeHeaderArea(),
            SizedBox(height: 16),
            SelectMatrixArea(),
            SizedBox(height: 16),
            HomeTaskArea()
          ],
        ),
      ),
    );
  }
}
