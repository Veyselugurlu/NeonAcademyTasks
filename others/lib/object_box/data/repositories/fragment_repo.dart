import 'package:others/object_box/data/object_box_state.dart';
import 'package:others/objectbox.g.dart';
import '../models/coral_fragment.dart';

class FragmentRepository {
  final ObjectBoxStore _objectBoxStore;
  late final Box<CoralFragment> _box;

  FragmentRepository(this._objectBoxStore) {
    _box = _objectBoxStore.fragmentBox;
  }

  int saveFragment(CoralFragment fragment) {
    return _box.put(fragment);
  }

  List<CoralFragment> getAllFragments() {
    return _box.getAll();
  }

  bool deleteFragment(int id) {
    return _box.remove(id);
  }

  List<CoralFragment> searchFragments(String term) {
    if (term.isEmpty) return getAllFragments();

    final query =
        _box
            .query(
              CoralFragment_.title
                  .contains(term, caseSensitive: false)
                  .or(
                    CoralFragment_.species.contains(term, caseSensitive: false),
                  )
                  .or(
                    CoralFragment_.keyDetails.contains(
                      term,
                      caseSensitive: false,
                    ),
                  ),
            )
            .order(CoralFragment_.creationDate, flags: Order.descending)
            .build();

    final results = query.find();
    query.close();
    return results;
  }
}
