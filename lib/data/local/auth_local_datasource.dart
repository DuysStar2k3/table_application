import '../models/user_model.dart';

class AuthLocalDataSource {
  Future<UserModel?> call(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'demo@demo.com' && password == '123456') {
      return UserModel(id: '1', name: 'Phở Quỳnh', email: 'demo@demo.com');
    }
    return null;
  }
}
