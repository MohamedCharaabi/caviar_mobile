import 'package:caviar/data/local/model/user_model.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

final locator = GetIt.instance;

Future<void> setupNetworkLocator({bool test = false}) async {
  if (!test) {
    await setUpIsar();
  } else {}
}

Future<Isar> setUpIsar() async {
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [UserModelSchema],
    directory: dir.path,
  );

  return isar;
}
