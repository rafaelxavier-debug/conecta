import 'package:aride/domain/entities/auth_session.dart';

abstract class UserRepository {
	Future<AuthSession> registerUser(Map<String, dynamic> userData);
	Future<void> registerDeviceToken(String token);
}
