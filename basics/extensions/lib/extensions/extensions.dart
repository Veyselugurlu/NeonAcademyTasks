import 'dart:math';

extension StringExtensions on String {
  bool get isPalindrome {
    String cleaned = toLowerCase().replaceAll(RegExp(r'\W'), '');
    return cleaned == cleaned.split('').reversed.join('');
  }

  bool get isAlphabetOnly {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }
}

extension IntExtensions on int {
  bool get isAsal {
    if (this < 2) return false;
    int limit = sqrt(this).toInt();

    for (int i = 2; i <= limit; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}

extension DateTimeExtensions on DateTime {
  int daysBetween(DateTime other) {
    return other.difference(this).inDays.abs();
  }
}

extension BoolExtensions on bool {
  bool and(bool other) => this && other;
  bool or(bool other) => this || other;
  bool not() => !this;
}

extension SetExtensions<T> on Set<T> {
  Set<T> get unique => {...this};

  Set<T> unionWith(Set<T> other) {
    return this.union(other);
  }

  Set<T> differenceWith(Set<T> other) {
    return this.difference(other);
  }
}

extension familyMapExtensions on Map<String, List<String>> {
  void addFamilyMember(String surname, String memberName) {
    if (this.containsKey(surname)) {
      this[surname]!.add(memberName);
    } else {
      this[surname] = [memberName];
    }
  }

  List<String> getFamilyMembers(String surname) {
    return this[surname] ?? [];
  }
}
