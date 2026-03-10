import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/data/encryption/encryption_service.dart';
import 'package:to_do_application/data/encryption/encryption_service_impl.dart';
import 'package:to_do_application/data/secret_key/secret_key_store_provider.dart';

final encryptionServiceProvider = Provider<EncryptionService>((ref) {
  final secretKey = ref.read(secretKeyStoreProvider);
  final aesGcm = AesGcm.with256bits();
  return EncryptionServiceImpl(secretKey, aesGcm);
});
