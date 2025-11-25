import 'package:others/object_box/data/models/coral_fragment.dart';
import 'package:others/objectbox.g.dart';
import 'package:path_provider/path_provider.dart';

class ObjectBoxStore {
  late final Store store;
  late final Box<CoralFragment> fragmentBox;

  ObjectBoxStore._create(this.store) {
    fragmentBox = Box<CoralFragment>(store);
  }

  static Future<ObjectBoxStore> create() async {
    // 1. Güvenli dizini al
    final docsDir = await getApplicationDocumentsDirectory();

    // 2. openStore'a kesin yolu ver
    final store = await openStore(directory: '${docsDir.path}/obx-aqualis');

    return ObjectBoxStore._create(store);
  }
}
