import 'package:objectbox/objectbox.dart';

@Entity()
class CoralFragment {
  @Id()
  int id = 0;

  @Index()
  String title;

  @Index()
  String species;

  @Property(type: PropertyType.date)
  DateTime creationDate;

  String keyDetails;
  bool isAncient;

  CoralFragment({
    required this.title,
    required this.species,
    required this.creationDate,
    this.keyDetails = '',
    this.isAncient = false,
  });

  CoralFragment.fromId({
    this.id = 0,
    required this.title,
    required this.species,
    required this.creationDate,
    this.keyDetails = '',
    this.isAncient = false,
  });
}
