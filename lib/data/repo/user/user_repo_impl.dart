import 'package:caviar/data/local/data_sources/user/user_local_data_source.dart';
import 'package:caviar/domain/entities/failure/failure.dart';
import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:caviar/domain/repo/user/user_repo.dart';
import 'package:dartz/dartz.dart';

class UserRepoImpl implements UserRepo {
  UserRepoImpl({required this.userLocalDataSource});

  final UserLocalDataSource userLocalDataSource;

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final user = await userLocalDataSource.getCurrentUser();

      return Right(user);
    } catch (e) {
      return Left(UnknowFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> saveUser(UserEntity user) {
    // TODO: implement saveUser
    throw UnimplementedError();
  }
}
