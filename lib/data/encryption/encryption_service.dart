import 'package:to_do_application/data/models/encrypted_data.dart';

abstract class EncryptionService {
  Future<EncryptedData> encrypt({required Map mapData});

  Future<Map<String, dynamic>> decrypt({required EncryptedData encryptedData});
}
