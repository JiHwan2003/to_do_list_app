import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service_impl.dart';

final uuidServiceProvier = Provider<UuidService>(
  (ref) => UuidServiceImpl(),
);
