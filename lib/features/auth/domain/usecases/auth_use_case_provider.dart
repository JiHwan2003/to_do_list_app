import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:to_do_application/features/auth/domain/usecases/is_logged_in_use_case.dart';
import 'package:to_do_application/features/auth/domain/usecases/log_in_use_case.dart';
import 'package:to_do_application/features/auth/domain/usecases/log_out_use_case.dart';
import 'package:to_do_application/features/auth/domain/usecases/register_use_case.dart';
import 'package:to_do_application/features/auth/domain/usecases/reset_password_use_case.dart';

final logInUseCaseProvider = Provider<LogInUseCase>(
  (ref) {
    final authRepository = ref.read(authRepositoryProvider);
    return LogInUseCase(authRepository: authRepository);
  },
);

final registerUseCaseProvider = Provider<RegisterUseCase>(
  (ref) {
    final authRepository = ref.read(authRepositoryProvider);
    return RegisterUseCase(authRepository: authRepository);
  },
);

final resetPasswordUseCaseProvider = Provider<ResetPasswordUseCase>(
  (ref) {
    final authRepository = ref.read(authRepositoryProvider);
    return ResetPasswordUseCase(authRepository: authRepository);
  },
);

final isLoggedInUseCaseProvider = Provider<IsLoggedInUseCase>(
  (ref) {
    final authRepository = ref.read(authRepositoryProvider);
    return IsLoggedInUseCase(authRepository: authRepository);
  },
);

final logOutUseCaseProvider = Provider<LogOutUseCase>(
  (ref) {
    final authRepository = ref.read(authRepositoryProvider);
    return LogOutUseCase(authRepository: authRepository);
  },
);
