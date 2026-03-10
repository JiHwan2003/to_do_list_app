import 'package:cryptography/cryptography.dart';

abstract class SecretKeyStore {
  Future<SecretKey> getSecretKey();
}
