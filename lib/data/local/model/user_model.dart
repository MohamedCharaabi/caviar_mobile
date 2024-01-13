import 'package:caviar/domain/entities/user/user_entity.dart';
import 'package:isar/isar.dart';

part 'user_model.g.dart';

@collection
class UserModel {
  Id uid = Isar.autoIncrement;

  @Index(type: IndexType.value)
  int? id;

  @Index(type: IndexType.value)
  String? title;

  @Index(type: IndexType.value)
  bool? active;

  @Index(type: IndexType.value)
  int? phone;

  @Index(type: IndexType.value)
  String? updatedAt;

  @Index(type: IndexType.value)
  String? createdAt;
}

extension UserModelExtension on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      active: active!,
      id: id!,
      phone: phone!,
      fullname: title!,
      updatedAt: DateTime.parse(updatedAt!),
      createdAt: DateTime.parse(createdAt!),
    );
  }
}
