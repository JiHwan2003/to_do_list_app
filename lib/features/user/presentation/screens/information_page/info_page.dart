import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/screens/information_page/image_picker_area.dart';
import 'package:to_do_application/features/user/presentation/widgets/info_container.dart';

class InfoPage extends ConsumerStatefulWidget {
  const InfoPage({
    super.key,
  });

  @override
  ConsumerState<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends ConsumerState<InfoPage> {
  @override
  Widget build(BuildContext context) {
    final authAction = ref.read(authCacheControllerProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F2F2),
        centerTitle: false,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () async {
              await authAction.logOut();
              context.go("/LoginPage");
            },
            icon: const Icon(Icons.logout_outlined),
          )
        ],
        title: const Text(
          'Information',
          style: TextStyle(
            fontFamily: "PlaypenSans",
            fontWeight: FontWeight.w700,
            fontSize: 28,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImagePickerArea(),
            const SizedBox(height: 16),
            InfoContainer(title: '이메일'),
            const SizedBox(height: 16),
            InfoContainer(title: '이름'),
            const SizedBox(height: 16),
            InfoContainer(title: '닉네임'),
            const SizedBox(height: 16),
            InfoContainer(title: '전화번호'),
          ],
        ),
      ),
    );
  }
}
