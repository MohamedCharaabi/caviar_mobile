import 'package:caviar/domain/entities/failure/failure.dart';
import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepo {
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  Future<Either<Failure, UserEntity>> saveUser(UserEntity user);
}
