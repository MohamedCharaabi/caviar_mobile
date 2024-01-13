import 'package:caviar/data/local/model/user_model.dart';
import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:isar/isar.dart';

class UserLocalDataSource {
  UserLocalDataSource({required this.isar});

  final Isar isar;

  Future<UserEntity?> getCurrentUser() async {
    final allSavedUsers = await isar.userModels.where().findAll();
    if (allSavedUsers.isEmpty) {
      return null;
    }
    final currentUser = allSavedUsers.first;

    return currentUser.toEntity();
  }
}
