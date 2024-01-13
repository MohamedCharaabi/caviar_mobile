import 'package:caviar/domain/entities/failure/failure.dart';
import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:caviar/domain/repo/user/user_repo.dart';
import 'package:dartz/dartz.dart';

class GetCurrentUserUseCase {
  GetCurrentUserUseCase(this._userRepository);
  final UserRepo _userRepository;

  Future<Either<Failure, UserEntity?>> call() {
    return _userRepository.getCurrentUser();
  }
}
