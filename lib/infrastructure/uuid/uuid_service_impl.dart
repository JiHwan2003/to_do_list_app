import 'package:to_do_application/infrastructure/uuid/uuid_service.dart';
import 'package:uuid/uuid.dart';

class UuidServiceImpl implements UuidService {
  final uuid = Uuid();

  @override
  String generate() {
    return uuid.v4();
  }
}
