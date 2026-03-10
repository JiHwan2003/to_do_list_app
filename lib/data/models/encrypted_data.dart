class EncryptedData {
  final String cipherText;
  final String nonce;
  final String mac;

  EncryptedData({
    required this.cipherText,
    required this.nonce,
    required this.mac,
  });
}
