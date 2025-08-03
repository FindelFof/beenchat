import 'package:beenchat/core/utils/result.dart';
import 'package:beenchat/core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  
  LoginUseCase(this.repository);
  
  Future<Result<User>> call(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      return const Error(ValidationFailure('Email et mot de passe requis'));
    }
    
    if (!_isValidEmail(email)) {
      return const Error(ValidationFailure('Format d\'email invalide'));
    }
    
    return await repository.login(email, password);
  }
  
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
} 