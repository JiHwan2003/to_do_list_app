import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/data/secret_key/secret_key_store.dart';
import 'package:to_do_application/data/secret_key/secret_key_store_impl.dart';
import 'package:to_do_application/infrastructure/flutter_secure_storage/flutter_secure_storage_provider.dart';

final secretKeyStoreProvider = Provider<SecretKeyStore>(
  (ref) {
    final storage = ref.read(flutterSecureStorageProvider);
    final aesGcm = AesGcm.with256bits();
    return SecretKeyStoreImpl(storage, aesGcm);
  },
);
