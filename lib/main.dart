import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:to_do_application/custom_router.dart';
import 'package:to_do_application/features/shared/providers/firebase_provider.dart';
import 'package:to_do_application/firebase_options.dart';
import 'package:to_do_application/infrastructure/firebase/firebase_storage_provider.dart';
import 'package:to_do_application/infrastructure/firebase/firestore_provider.dart';
import 'package:to_do_application/infrastructure/flutter_secure_storage/flutter_secure_storage_provider.dart';
import 'features/task/data/models/task_model.dart';
import 'infrastructure/isar/isar_provider.dart';
import 'features/user/data/models/user_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  const FlutterSecureStorage storage = FlutterSecureStorage();

  final appDir =
      await getApplicationCacheDirectory(); //앱이 데이터를 저장할 수 있는 폴더 주소를 가져옴
  final isar = await Isar.open(
    [
      //사용할 데이터 모델 등록
      TaskModelSchema,
      UserIsarModelSchema,
    ],
    directory: appDir.path, //데이터베이스 저장 위치 설정
  );

  runApp(
    ProviderScope(
      overrides: [
        isarProvider.overrideWithValue(isar),
        flutterSecureStorageProvider.overrideWithValue(storage),
        firebaseAuthProvider.overrideWithValue(FirebaseAuth.instance),
        firebaseStorageProvider.overrideWithValue(FirebaseStorage.instance),
        firestoreProvider.overrideWithValue(FirebaseFirestore.instance),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: CustomRouter.router(),
    );
  }
}
