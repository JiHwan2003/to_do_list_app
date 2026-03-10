import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rive/rive.dart';
import 'package:to_do_application/features/auth/presentation/controllers/auth_cache_controller_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeAndNavigate();
    });
  }

  Future<void> _initializeAndNavigate() async {
    await Future.wait([
      Future.delayed(Duration(seconds: 2)),
      ref.read(authCacheControllerProvider.notifier).isLoggedIn(),
    ]);

    // 3. 상태에 따라 네비게이션 실행 (listen 불필요)
    // 네비게이션 실행 전에 mounted를 확인하는 것이 안전합니다.
    if (!mounted) return;

    final authState = ref.read(authCacheControllerProvider);

    authState.when(
      data: (commonState) {
        if (commonState is IsLoggedInSuccessState) {
          ref
              .read(userCacheControllerProvider.notifier)
              .getUserToIsar(userID: commonState.userID);
          ref
              .read(taskCacheControllerProvider.notifier)
              .fetchCurrentMonthRoot();

          context.go("/main");
        } else {
          // 로그아웃 상태 등 Success가 아닌 Data 상태 처리
          context.go("/LoginPage");
        }
      },
      error: (error, stackTrace) => context.go("/LoginPage"),
      loading: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          height: 400,
          child: RiveAnimation.asset(
            "assets/animations/2063-4080-flutter-puzzle-hack-project.riv",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
