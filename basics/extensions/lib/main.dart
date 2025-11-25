import 'package:extensions/extensions/extensions.dart';

void main() {
  print("madam".isPalindrome);
  print("hello".isPalindrome);
  print("----------------------");

  print(7.isAsal);
  print(10.isAsal);
  print("----------------------");

  DateTime d1 = DateTime(2025, 11, 1);
  DateTime d2 = DateTime(2025, 11, 15);

  print(d1.daysBetween(d2));

  print("----------------------");

  bool a = true;
  bool b = false;

  print(a.and(b));
  print(a.or(b));
  print(a.not());
  print("----------------------");

  Set<int> set1 = {1, 2, 3, 4};
  Set<int> set2 = {3, 4, 5, 6};

  print(set1.unique);
  print(set1.unionWith(set2));
  print(set1.differenceWith(set2));
  print("----------------------");

  Map<String, List<String>> families = {};
  families.addFamilyMember("Smith", "John");
  families.addFamilyMember("Smith", "Jane");
  families.addFamilyMember("Doe", "Alice");

  print(families.getFamilyMembers("Smith"));
  print(families.getFamilyMembers("Doe"));
  print(families.getFamilyMembers("empty"));
  print("----------------------");
}
