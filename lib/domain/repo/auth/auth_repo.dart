import 'dart:ffi';

import 'package:caviar/domain/entities/failure/failure.dart';
import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> login(String email, String password);
  Future<Either<Failure, UserEntity>> register(String email, String password);
  Future<Either<Failure, Bool>> logout();
}
