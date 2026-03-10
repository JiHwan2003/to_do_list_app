import 'dart:convert';
import 'package:cryptography/cryptography.dart';
import 'package:to_do_application/data/encryption/encryption_service.dart';
import 'package:to_do_application/data/models/encrypted_data.dart';
import '../secret_key/secret_key_store.dart';

class EncryptionServiceImpl implements EncryptionService {
  final SecretKeyStore secretKeyStore;
  final AesGcm aesGcm;

  EncryptionServiceImpl(this.secretKeyStore, this.aesGcm);

  //암호화
  @override
  Future<EncryptedData> encrypt({required Map mapData}) async {
    try {
      final secretKey = await secretKeyStore.getSecretKey();

      final jsonString = jsonEncode(mapData);

      final secretBox = await aesGcm.encrypt(
        utf8.encode(jsonString),
        secretKey: secretKey,
      );

      return EncryptedData(
        cipherText: base64Encode(secretBox.cipherText),
        nonce: base64Encode(secretBox.nonce),
        mac: base64Encode(secretBox.mac.bytes),
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  //복호화
  @override
  Future<Map<String, dynamic>> decrypt(
      {required EncryptedData encryptedData}) async {
    final secretKey = await secretKeyStore.getSecretKey();

    final secretBox = SecretBox(
      base64Decode(encryptedData.cipherText),
      nonce: base64Decode(encryptedData.nonce),
      mac: Mac(base64Decode(encryptedData.mac)),
    );

    final decrypted = await aesGcm.decrypt(
      secretBox,
      secretKey: secretKey,
    );

    return jsonDecode(utf8.decode(decrypted)) as Map<String, dynamic>;
  }
}
