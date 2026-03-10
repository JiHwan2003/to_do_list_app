import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:to_do_application/data/secret_key/secret_key_store.dart';

class SecretKeyStoreImpl implements SecretKeyStore {
  FlutterSecureStorage flutterSecureStorage;
  AesGcm aesGcm;

  SecretKeyStoreImpl(this.flutterSecureStorage, this.aesGcm);

  @override
  Future<SecretKey> getSecretKey() async {
    try {
      final storedKey = await flutterSecureStorage.read(key: 'SecretKey');

      if (storedKey == null) {
        //새로운 키 생성
        final newSecretKey = await aesGcm.newSecretKey();

        //바이트로 변환
        final newSecretKeyBytes = await newSecretKey.extractBytes();

        //base64로 인코딩 후 저장
        final encodedKey = base64Encode(newSecretKeyBytes);
        await flutterSecureStorage.write(key: 'SecretKey', value: encodedKey);

        return newSecretKey;
      }
      final decodedBytes = base64Decode(storedKey);

      return SecretKey(decodedBytes);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
